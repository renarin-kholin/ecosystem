/**
 * Entry point for the Ecosystem Simulation.
 */
public class EcosystemApp {

    public static void main(String[] args) {
        Ecosystem forest = new Ecosystem("Tropical Forest");

        Animal rabbit = new Herbivore("Rabbit", "grass");
        Animal wolf   = new Carnivore("Wolf",   "deer");
        Animal bear   = new Omnivore("Bear");

        forest.addAnimal(rabbit);
        forest.addAnimal(wolf);
        forest.addAnimal(bear);

        forest.simulate();
        forest.report();
    }
}
