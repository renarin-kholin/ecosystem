import java.util.ArrayList;

/**
 * EcosystemApp — entry point for the Ecosystem Simulation.
 *
 * <p>Creates a forest ecosystem, populates it with four animals,
 * runs three simulation rounds, and prints a final report.</p>
 */
public class EcosystemApp {

    public static void main(String[] args) {

        System.out.println("+==============================+");
        System.out.println("|   ECOSYSTEM SIMULATION OOP   |");
        System.out.println("+==============================+\n");

        Ecosystem forest = new Ecosystem("Tropical Forest");

        Animal rabbit = new Herbivore("Rabbit", "grass");
        Animal deer   = new Herbivore("Deer",   "leaves");
        Animal wolf   = new Carnivore("Wolf",   "deer");
        Animal bear   = new Omnivore("Bear");

        System.out.println("Populating ecosystem...");
        forest.addAnimal(rabbit);
        forest.addAnimal(deer);
        forest.addAnimal(wolf);
        forest.addAnimal(bear);

        int totalRounds = 3;
        for (int round = 1; round <= totalRounds; round++) {
            System.out.println("\n[Round " + round + " of " + totalRounds + "]");
            forest.simulate();
        }

        forest.report();

        // Method overloading demo
        System.out.println("\n--- Overloading Demo ---");
        System.out.println(rabbit.status());
        System.out.println(wolf.status(true));
        System.out.println(bear.status(false));

        // Fixed array + string manipulation demo
        System.out.println("\n--- Array & String Demo ---");
        Animal[] array = { rabbit, deer, wolf, bear };
        for (Animal a : array) {
            String n = a.getName();
            System.out.println("  " + n + " -> " + n.length() + " chars");
        }
    }
}
