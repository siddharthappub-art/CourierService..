package EX13;

public class Courier {

    private int id;
    private String sender;
    private double weight;
    private String destination;
    private double charge;

    public Courier(int id, String sender, double weight,
            String destination, double charge) {

        this.id = id;
        this.sender = sender;
        this.weight = weight;
        this.destination = destination;
        this.charge = charge;
    }

    public int getId() {
        return id;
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
}