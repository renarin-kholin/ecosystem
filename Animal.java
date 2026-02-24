/**
 * Abstract base class representing a generic animal in the ecosystem.
 * Demonstrates data abstraction and encapsulation.
 */
public abstract class Animal {

    private String name;
    private int energy;
    private int age;

    public Animal(String name, int energy) {
        this.name = name;
        this.energy = energy;
        this.age = 0;
    }

    // Getters & Setters
    public String getName()        { return name; }
    public int    getEnergy()      { return energy; }
    public void   setEnergy(int e) { energy = e; }
    public int    getAge()         { return age; }
    public void   growOlder()      { age++; }
    public boolean isAlive()       { return energy > 0; }

    // Abstract methods — subclasses must implement
    public abstract void eat();
    public abstract String getType();

    public void breathe() {
        if (energy > 0) energy -= 5;
        System.out.println("  " + name + " breathes.  Energy -> " + energy);
    }

    public void describe() {
        System.out.printf("  %-10s | %-10s | Age: %2d | Energy: %3d%n",
                          getType(), name, age, energy);
    }

    // Overloaded status methods
    public String status() {
        return name + " is " + (isAlive() ? "alive" : "dead");
    }

    public String status(boolean verbose) {
        if (!verbose) return status();
        return String.format("%s [%s] - Age: %d, Energy: %d, Alive: %b",
                             name, getType(), age, energy, isAlive());
    }
}
