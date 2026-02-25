/**
 * Carnivore represents a meat-eating animal.
 *
 * <p>Starts with higher energy (60) than a herbivore and gains 25 per meal,
 * reflecting the caloric density of a meat-based diet.</p>
 */
public class Carnivore extends Animal {

    /** The prey this carnivore hunts. */
    private String prey;

    /**
     * @param name display name of the animal
     * @param prey name of the animal it hunts
     */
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
