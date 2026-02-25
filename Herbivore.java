/**
 * Herbivore represents a plant-eating animal.
 *
 * <p>Inherits common attributes from {@link Animal} and provides a
 * concrete implementation of {@link #eat()} that gains 15 energy per meal.</p>
 */
public class Herbivore extends Animal {

    /** The plant this herbivore prefers to eat. */
    private String favoritePlant;

    /**
     * @param name          display name of the animal
     * @param favoritePlant preferred food source
     */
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
