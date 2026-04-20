package model;

import java.util.*;

public class Event {
    private String name;
    private String date;
    private String venue;
    private List<String> guests = new ArrayList<>();
    private String status;
    private String eventType;
    private double budget;
    private int expectedGuests;

    // Original constructor
    public Event(String n, String d, String v){
        this.name = n; 
        this.date = d; 
        this.venue = v;
        this.status = "Planning"; // Default status
        this.eventType = "General"; // Default type
        this.budget = 0.0;
        this.expectedGuests = 0;
    }

    // Enhanced constructor
    public Event(String name, String date, String venue, String eventType, double budget, int expectedGuests){
        this.name = name;
        this.date = date;
        this.venue = venue;
        this.eventType = eventType;
        this.budget = budget;
        this.expectedGuests = expectedGuests;
        this.status = "Planning";
    }

    // Original methods
    public void addGuest(String g){ guests.add(g); }
    public List<String> getGuests(){ return guests; }
    public String getSummary(){
        return "Event: " + name + " on " + date + " at " + venue + " Guests: " + guests.size();
    }

    // Original getters
    public String getName(){ return name; }
    public String getDate(){ return date; }
    public String getVenue(){ return venue; }
    
    // Enhanced getters
    public String getStatus(){ return status != null ? status : "Planning"; }
    public String getEventType(){ return eventType != null ? eventType : "General"; }
    public double getBudget(){ return budget; }
    public int getExpectedGuests(){ return expectedGuests > 0 ? expectedGuests : guests.size(); }
    public int getActualGuests(){ return guests.size(); }

    // Enhanced setters
    public void setName(String name){ this.name = name; }
    public void setDate(String date){ this.date = date; }
    public void setVenue(String venue){ this.venue = venue; }
    public void setStatus(String status){ this.status = status; }
    public void setEventType(String eventType){ this.eventType = eventType; }
    public void setBudget(double budget){ this.budget = budget; }
    public void setExpectedGuests(int expectedGuests){ this.expectedGuests = expectedGuests; }
}
