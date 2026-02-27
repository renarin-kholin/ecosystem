import java.util.ArrayList;

/**
 * Manages a collection of animals and runs simulation rounds.
 */
public class Ecosystem {

    private String location;
    private ArrayList<Animal> animals;

    public Ecosystem(String location) {
        this.location = location;
        this.animals  = new ArrayList<>();
    }

    public void printBanner() {
        String banner = "*** " + location.toUpperCase() + " ECOSYSTEM ***";
        System.out.println("=".repeat(banner.length() + 4));
        System.out.println("  " + banner);
        System.out.println("=".repeat(banner.length() + 4));
    }

    public void addAnimal(Animal a) {
        animals.add(a);
        System.out.println("  + " + a.getName() + " (" + a.getType() +
                           ") joined the ecosystem.");
    }

    public void simulate() {
        System.out.println("\n--- Simulating: " + location + " ---");
        for (Animal a : animals) {
            if (a.isAlive()) {
                a.eat();
                a.breathe();
                a.growOlder();
            } else {
                System.out.println("  " + a.getName() + " has perished.");
            }
        }
    }

    public void report() {
        String header = "ECOSYSTEM REPORT - " + location.toUpperCase();
        String line   = "=".repeat(header.length() + 4);
        System.out.println("\n" + line);
        System.out.println("  " + header.trim());
        System.out.println(line);
        System.out.printf("  %-10s | %-10s | %-6s | %s%n",
                          "Type", "Name", "Age", "Energy");
        System.out.println("  " + "-".repeat(40));
        for (Animal a : animals) {
            a.describe();
        }
        System.out.println(line);
    }
}
