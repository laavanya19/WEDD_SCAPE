package model;

import java.util.Date;

public class Payment {
    private String vendor;
    private double amount;
    private String status; // Paid / Pending
    private Date paymentDate;
    private String invoiceNumber;
    private String eventName;

    // Original constructor
    public Payment(String v, double a, String s){
        this.vendor = v; 
        this.amount = a; 
        this.status = s;
        this.paymentDate = new Date();
        this.invoiceNumber = "INV-" + System.currentTimeMillis();
    }

    // Enhanced constructor
    public Payment(String vendor, double amount, String status, String eventName, String invoiceNumber){
        this.vendor = vendor;
        this.amount = amount;
        this.status = status;
        this.eventName = eventName;
        this.invoiceNumber = invoiceNumber;
        this.paymentDate = new Date();
    }

    // Original getters
    public String getVendor(){ return vendor; }
    public double getAmount(){ return amount; }
    public String getStatus(){ return status; }
    
    // Enhanced getters
    public Date getPaymentDate(){ return paymentDate; }
    public String getInvoiceNumber(){ return invoiceNumber; }
    public String getEventName(){ return eventName; }

    // Enhanced setters
    public void setVendor(String vendor){ this.vendor = vendor; }
    public void setAmount(double amount){ this.amount = amount; }
    public void setStatus(String status){ this.status = status; }
    public void setPaymentDate(Date paymentDate){ this.paymentDate = paymentDate; }
    public void setInvoiceNumber(String invoiceNumber){ this.invoiceNumber = invoiceNumber; }
    public void setEventName(String eventName){ this.eventName = eventName; }
}
