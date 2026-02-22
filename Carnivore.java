/**
 * Carnivore — an animal that hunts prey.
 * Extends Animal with higher starting energy and larger energy gain per meal.
 */
public class Carnivore extends Animal {

    private String prey;

    public Carnivore(String name, String prey) {
        super(name, 60);
        this.prey = prey;
    }

    @Override
    public void eat() {
        setEnergy(getEnergy() + 25);
        System.out.println("  " + getName() + " hunts " +
                           prey + ".  Energy -> " + getEnergy());
    }

    @Override
    public String getType() { return "Carnivore"; }
}
