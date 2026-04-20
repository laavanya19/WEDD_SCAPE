package util;
import java.util.*;
import model.*;

public class FakeDB {
    public static List<User> users = new ArrayList<>();
    public static List<Vendor> vendors = new ArrayList<>();
    public static List<Event> events = new ArrayList<>();
    public static List<Payment> payments = new ArrayList<>();

    static {
        users.add(new User("admin","123","admin"));
        users.add(new User("rahul","123","user"));
        users.add(new User("caterer","123","vendor"));

        vendors.add(new Vendor("TastyCater","Caterer",50000));
        vendors.add(new Vendor("DreamPhoto","Photographer",30000));
    }
}
