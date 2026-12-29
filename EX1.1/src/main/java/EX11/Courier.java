package EX11;

public class Courier {

    private String sender;
    private double weight;
    private String destination;
    private double charge;
    private double gst;
    private double total;

    public void setDetails(String sender, double weight,
            String destination, double charge, double gst) {

        this.sender = sender;
        this.weight = weight;
        this.destination = destination;
        this.charge = charge;
        this.gst = gst;

        this.total = charge + (charge * gst / 100);
    }

    public String getSender() {
        return sender;
    }

    public double getWeight() {
        return weight;
    }

    public String getDestination() {
        return destination;
    }

    public double getCharge() {
        return charge;
    }

    public double getGST() {
        return charge * gst / 100;
    }

    public double getTotal() {
        return total;
    }
}