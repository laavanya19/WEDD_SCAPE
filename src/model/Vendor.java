package model;

import java.util.Date;

public class Vendor {
    private String name;
    private String type; // Caterer, Photographer
    private double price;
    private String email;
    private String phone;
    private String city;
    private boolean available;
    private double avgRating;
    private String[] services;
    private Date joinedAt;

    // Original constructor
    public Vendor(String n, String t, double p){
        this.name = n; 
        this.type = t; 
        this.price = p;
        this.available = true;
        this.avgRating = 4.5; // Default rating
        this.joinedAt = new Date();
        this.services = new String[]{t}; // Default service is the type
    }

    // Enhanced constructor
    public Vendor(String name, String type, double price, String email, String phone, String city, String[] services){
        this.name = name;
        this.type = type;
        this.price = price;
        this.email = email;
        this.phone = phone;
        this.city = city;
        this.services = services;
        this.available = true;
        this.avgRating = 4.5;
        this.joinedAt = new Date();
    }

    // Original getters
    public String getName(){ return name; }
    public String getType(){ return type; }
    public double getPrice(){ return price; }
    
    // Enhanced getters
    public String getEmail(){ return email; }
    public String getPhone(){ return phone; }
    public String getCity(){ return city; }
    public boolean isAvailable(){ return available; }
    public double getAvgRating(){ return avgRating; }
    public String[] getServices(){ return services != null ? services : new String[]{type}; }
    public Date getJoinedAt(){ return joinedAt; }
    public String getInitials(){ 
        if(name != null && name.length() > 0) {
            String[] parts = name.split(" ");
            if(parts.length > 1) {
                return (parts[0].charAt(0) + "" + parts[1].charAt(0)).toUpperCase();
            } else {
                return name.substring(0, Math.min(2, name.length())).toUpperCase();
            }
        }
        return "VN";
    }

    // Enhanced setters
    public void setEmail(String email){ this.email = email; }
    public void setPhone(String phone){ this.phone = phone; }
    public void setCity(String city){ this.city = city; }
    public void setAvailable(boolean available){ this.available = available; }
    public void setAvgRating(double avgRating){ this.avgRating = avgRating; }
    public void setServices(String[] services){ this.services = services; }
    public void setJoinedAt(Date joinedAt){ this.joinedAt = joinedAt; }
}
