/**
 * Herbivore — an animal that eats plants.
 * Extends Animal and provides a concrete eat() implementation.
 */
public class Herbivore extends Animal {

    private String favoritePlant;

    public Herbivore(String name, String favoritePlant) {
        super(name, 40);
        this.favoritePlant = favoritePlant;
    }

    @Override
    public void eat() {
        setEnergy(getEnergy() + 15);
        System.out.println("  " + getName() + " munches " +
                           favoritePlant + ".  Energy -> " + getEnergy());
    }

    @Override
    public String getType() { return "Herbivore"; }
}
