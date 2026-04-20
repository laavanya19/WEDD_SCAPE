package servlet;

import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
import util.DBConnection;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    // Display the login form
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        // Check if user is already logged in
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            redirectToDashboard(user, res);
            return;
        }
        
        // Forward to login JSP
        req.getRequestDispatcher("login.jsp").forward(req, res);
    }

    // Handle login form submission
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String rememberMe = req.getParameter("remember");
        
        // Validate input
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            req.setAttribute("errorMessage", "Username and password are required");
            req.getRequestDispatcher("login.jsp").forward(req, res);
            return;
        }
        
        try (Connection conn = DBConnection.getConnection()) {
            // Enhanced query to get additional user info if available
            String query = "SELECT id, username, password, role, " +
                          "display_name, email, city, created_at FROM users " +
                          "WHERE username = ? AND password = ?";
            
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setString(1, username.trim());
            ps.setString(2, password);
            
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                // Create enhanced User object
                User user = new User(
                    rs.getInt("id"), 
                    rs.getString("username"), 
                    rs.getString("password"), 
                    rs.getString("role")
                );
                
                // Set enhanced fields if they exist in database
                try {
                    String displayName = rs.getString("display_name");
                    if (displayName != null) user.setDisplayName(displayName);
                    
                    String email = rs.getString("email");
                    if (email != null) user.setEmail(email);
                    
                    String city = rs.getString("city");
                    if (city != null) user.setCity(city);
                    
                    Date createdAt = rs.getDate("created_at");
                    if (createdAt != null) user.setCreatedAt(createdAt);
                } catch (SQLException e) {
                    // Ignore if columns don't exist - fallback gracefully
                }
                
                // Create session
                HttpSession session = req.getSession();
                session.setAttribute("user", user);
                session.setAttribute("username", user.getUsername());
                session.setAttribute("role", user.getRole());
                
                // Set session timeout (30 minutes)
                session.setMaxInactiveInterval(30 * 60);
                
                // Handle "Remember Me" functionality
                if ("on".equals(rememberMe)) {
                    Cookie userCookie = new Cookie("rememberedUser", username);
                    userCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days
                    userCookie.setPath("/");
                    res.addCookie(userCookie);
                }
                
                // Redirect based on role
                redirectToDashboard(user, res);
                
            } else {
                // Login failed
                req.setAttribute("errorMessage", "Invalid username or password. Please try again.");
                req.setAttribute("username", username); // Keep username for user convenience
                req.getRequestDispatcher("login.jsp").forward(req, res);
            }
            
        } catch (SQLException ex) {
            ex.printStackTrace();
            req.setAttribute("errorMessage", "Database connection error. Please try again later.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        } catch (Exception ex) {
            ex.printStackTrace();
            req.setAttribute("errorMessage", "An unexpected error occurred. Please try again.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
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
