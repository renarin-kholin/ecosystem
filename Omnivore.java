/**
 * Omnivore represents an animal that eats both plants and meat.
 *
 * <p>Balanced starting energy (50) and mid-range gain (20) per meal.</p>
 */
public class Omnivore extends Animal {

    /** @param name display name of the animal */
    public Omnivore(String name) {
        super(name, 50);
    }

    @Override
    public void eat() {
        setEnergy(getEnergy() + 20);
        System.out.println("  " + getName() +
                           " eats plants & meat.  Energy -> " + getEnergy());
    }

    @Override
    public String getType() { return "Omnivore"; }
}
