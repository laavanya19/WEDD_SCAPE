package model;

import java.util.Date;

public class User {
    private int id;
    private String username;
    private String password;
    private String role;
    private String displayName;
    private String email;
    private String city;
    private Date createdAt;

    public User() {}

    public User(int id, String username, String password, String role){
        this.id = id; 
        this.username = username; 
        this.password = password; 
        this.role = role;
        this.displayName = username; // Default to username
        this.createdAt = new Date();
    }

    // Enhanced constructor
    public User(int id, String username, String password, String role, String displayName, String email, String city){
        this.id = id; 
        this.username = username; 
        this.password = password; 
        this.role = role;
        this.displayName = displayName;
        this.email = email;
        this.city = city;
        this.createdAt = new Date();
    }

    // Original getters
    public int getId(){ return id; }
    public String getUsername(){ return username; }
    public String getPassword(){ return password; }
    public String getRole(){ return role; }
    
    // Enhanced getters
    public String getDisplayName(){ return displayName != null ? displayName : username; }
    public String getEmail(){ return email; }
    public String getCity(){ return city; }
    public Date getCreatedAt(){ return createdAt; }

    // Original setters
    public void setId(int id){ this.id = id; }
    public void setUsername(String username){ this.username = username; }
    public void setPassword(String password){ this.password = password; }
    public void setRole(String role){ this.role = role; }
    
    // Enhanced setters
    public void setDisplayName(String displayName){ this.displayName = displayName; }
    public void setEmail(String email){ this.email = email; }
    public void setCity(String city){ this.city = city; }
    public void setCreatedAt(Date createdAt){ this.createdAt = createdAt; }
}
