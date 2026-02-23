/**
 * Omnivore — an animal that eats both plants and meat.
 * Balanced starting energy and mid-range energy gain.
 */
public class Omnivore extends Animal {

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
