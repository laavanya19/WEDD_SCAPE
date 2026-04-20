package servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import java.util.Date;
import java.util.regex.Pattern;
import util.DBConnection;
import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    
    // Email validation pattern
    private static final Pattern EMAIL_PATTERN = 
        Pattern.compile("^[A-Za-z0-9+_.-]+@(.+)$");
    
    // Display the registration form
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            redirectToDashboard(user, res);
            return;
        }
        
        req.getRequestDispatcher("register.jsp").forward(req, res);
    }

    // Handle registration form submission
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String role = req.getParameter("role");
        String email = req.getParameter("email");
        String displayName = req.getParameter("displayName");
        String city = req.getParameter("city");
        
        // Validate input
        String validationError = validateInput(username, password, confirmPassword, role, email);
        if (validationError != null) {
            req.setAttribute("errorMessage", validationError);
            preserveFormData(req, username, email, displayName, city, role);
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }
        
        try (Connection conn = DBConnection.getConnection()) {
            // Check if username already exists
            if (usernameExists(conn, username)) {
                req.setAttribute("errorMessage", "Username already exists. Please choose a different username.");
                preserveFormData(req, username, email, displayName, city, role);
                req.getRequestDispatcher("register.jsp").forward(req, res);
                return;
            }
            
            // Check if email already exists (if provided)
            if (email != null && !email.trim().isEmpty() && emailExists(conn, email)) {
                req.setAttribute("errorMessage", "Email already registered. Please use a different email or try logging in.");
                preserveFormData(req, username, email, displayName, city, role);
                req.getRequestDispatcher("register.jsp").forward(req, res);
                return;
            }
            
            // Insert new user
            boolean success = insertUser(conn, username, password, role, email, displayName, city);
            
            if (success) {
                // Registration successful - create session and redirect
                User newUser = new User(0, username, password, role);
                if (displayName != null && !displayName.trim().isEmpty()) {
                    newUser.setDisplayName(displayName.trim());
                }
                if (email != null && !email.trim().isEmpty()) {
                    newUser.setEmail(email.trim());
                }
                if (city != null && !city.trim().isEmpty()) {
                    newUser.setCity(city.trim());
                }
                
                HttpSession session = req.getSession();
                session.setAttribute("user", newUser);
                session.setAttribute("username", username);
                session.setAttribute("role", role);
                session.setMaxInactiveInterval(30 * 60); // 30 minutes
                
                // Set success message for display
                session.setAttribute("successMessage", "Registration successful! Welcome to EventFlow.");
                
                // Redirect to appropriate dashboard
                redirectToDashboard(newUser, res);
                
            } else {
                req.setAttribute("errorMessage", "Registration failed. Please try again.");
                preserveFormData(req, username, email, displayName, city, role);
                req.getRequestDispatcher("register.jsp").forward(req, res);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("errorMessage", "Database error occurred. Please try again later.");
            preserveFormData(req, username, email, displayName, city, role);
            req.getRequestDispatcher("register.jsp").forward(req, res);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("errorMessage", "An unexpected error occurred. Please try again.");
            preserveFormData(req, username, email, displayName, city, role);
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
    
    // Validate input data
    private String validateInput(String username, String password, String confirmPassword, String role, String email) {
        if (username == null || username.trim().isEmpty()) {
            return "Username is required.";
        }
        
        if (username.trim().length() < 3) {
            return "Username must be at least 3 characters long.";
        }
        
        if (password == null || password.isEmpty()) {
            return "Password is required.";
        }
        
        if (password.length() < 6) {
            return "Password must be at least 6 characters long.";
        }
        
        if (confirmPassword != null && !password.equals(confirmPassword)) {
            return "Passwords do not match.";
        }
        
        if (role == null || (!role.equals("user") && !role.equals("vendor"))) {
            return "Please select a valid account type.";
        }
        
        if (email != null && !email.trim().isEmpty() && !EMAIL_PATTERN.matcher(email.trim()).matches()) {
            return "Please enter a valid email address.";
        }
        
        return null; // No validation errors
    }
    
    // Check if username already exists
    private boolean usernameExists(Connection conn, String username) throws SQLException {
        String query = "SELECT COUNT(*) FROM users WHERE LOWER(username) = LOWER(?)";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, username.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }
    
    // Check if email already exists
    private boolean emailExists(Connection conn, String email) throws SQLException {
        String query = "SELECT COUNT(*) FROM users WHERE LOWER(email) = LOWER(?)";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, email.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }
    
    // Insert new user into database
    private boolean insertUser(Connection conn, String username, String password, String role, 
                              String email, String displayName, String city) throws SQLException {
        
        // Try enhanced insert first (with additional fields)
        String enhancedQuery = "INSERT INTO users (username, password, role, email, display_name, city, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(enhancedQuery)) {
            ps.setString(1, username.trim());
            ps.setString(2, password);
            ps.setString(3, role);
            ps.setString(4, email != null && !email.trim().isEmpty() ? email.trim() : null);
            ps.setString(5, displayName != null && !displayName.trim().isEmpty() ? displayName.trim() : null);
            ps.setString(6, city != null && !city.trim().isEmpty() ? city.trim() : null);
            ps.setTimestamp(7, new java.sql.Timestamp(new Date().getTime()));
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            // Fallback to basic insert if enhanced columns don't exist
            String basicQuery = "INSERT INTO users (username, password, role) VALUES (?, ?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(basicQuery)) {
                ps.setString(1, username.trim());
                ps.setString(2, password);
                ps.setString(3, role);
                
                return ps.executeUpdate() > 0;
            }
        }
    }
    
    // Preserve form data for redisplay after validation errors
    private void preserveFormData(HttpServletRequest req, String username, String email, 
                                 String displayName, String city, String role) {
        req.setAttribute("username", username);
        req.setAttribute("email", email);
        req.setAttribute("displayName", displayName);
        req.setAttribute("city", city);
        req.setAttribute("selectedRole", role);
    }
    
    // Helper method to redirect based on user role
    private void redirectToDashboard(User user, HttpServletResponse res) throws IOException {
        switch (user.getRole().toLowerCase()) {
            case "admin":
                res.sendRedirect("dashboard-admin.jsp");
                break;
            case "vendor":
                res.sendRedirect("dashboard-vendor.jsp");
                break;
            case "user":
            default:
                res.sendRedirect("dashboard-user.jsp");
                break;
        }
    }
}
