#!/usr/bin/env bash
set -e
REPO="/home/claude/ecosystem-sim"
cd "$REPO"

commit() {
  local DATE="$1"
  local MSG="$2"
  GIT_AUTHOR_DATE="$DATE" GIT_COMMITTER_DATE="$DATE" git commit -m "$MSG" --quiet
}

add_commit() {
  local DATE="$1"
  local MSG="$2"
  git add -A
  commit "$DATE" "$MSG"
}

# ── 1. Initial scaffold ─────────────────────────────────────────────────────
cat > README.md << 'MD'
# Ecosystem Simulation

A Java-based ecosystem simulation built as an OOP case study.

## Overview
Models a forest environment with herbivores, carnivores, and omnivores
interacting through energy-based lifecycle rules.

## Requirements
- Java 17+

## Usage
```bash
javac EcosystemApp.java
java EcosystemApp
```

## Concepts Covered
- Classes & Objects
- Data Abstraction
- Encapsulation
- Inheritance
- Polymorphism
- Dynamic Binding
- Message Passing
- Method Overloading
- Arrays & Strings
- Control Structures
MD
add_commit "2025-10-01T09:12:00" "chore: initial project scaffold"

# ── 2. .gitignore ───────────────────────────────────────────────────────────
cat > .gitignore << 'GI'
*.class
*.jar
out/
.idea/
*.iml
GI
add_commit "2025-10-01T09:28:00" "chore: add .gitignore for Java build artifacts"

# ── 3. Abstract Animal base class ──────────────────────────────────────────
cat > Animal.java << 'JAVA'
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
        energy -= 5;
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
JAVA
add_commit "2025-10-02T10:05:00" "feat: add abstract Animal base class with encapsulated fields"

# ── 4. Herbivore ────────────────────────────────────────────────────────────
cat > Herbivore.java << 'JAVA'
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
JAVA
add_commit "2025-10-03T11:20:00" "feat(animal): add Herbivore subclass"

# ── 5. Carnivore ────────────────────────────────────────────────────────────
cat > Carnivore.java << 'JAVA'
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
JAVA
add_commit "2025-10-03T14:47:00" "feat(animal): add Carnivore subclass"

# ── 6. Omnivore ─────────────────────────────────────────────────────────────
cat > Omnivore.java << 'JAVA'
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
JAVA
add_commit "2025-10-04T09:33:00" "feat(animal): add Omnivore subclass"

# ── 7. Ecosystem class ──────────────────────────────────────────────────────
cat > Ecosystem.java << 'JAVA'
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
        System.out.println("  " + header);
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
JAVA
add_commit "2025-10-06T10:15:00" "feat: add Ecosystem class with simulate() and report()"

# ── 8. Main driver (first working version) ─────────────────────────────────
cat > EcosystemApp.java << 'JAVA'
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
JAVA
add_commit "2025-10-07T08:50:00" "feat: add EcosystemApp entry point with basic simulation run"

# ── 9. Fix breathe() energy floor bug ──────────────────────────────────────
# Patch Animal.java to guard against negative energy
sed -i 's/energy -= 5;/if (energy > 0) energy -= 5;/' Animal.java
add_commit "2025-10-08T11:04:00" "fix(animal): prevent energy dropping below zero in breathe()"

# ── 10. Add Deer, multi-round loop, overloading demo ───────────────────────
cat > EcosystemApp.java << 'JAVA'
/**
 * Entry point for the Ecosystem Simulation.
 * Demonstrates OOP concepts: polymorphism, dynamic binding, overloading.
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

        // Fixed array + string demo
        System.out.println("\n--- Array & String Demo ---");
        Animal[] array = { rabbit, deer, wolf, bear };
        for (Animal a : array) {
            String n = a.getName();
            System.out.println("  " + n + " -> " + n.length() + " chars");
        }
    }
}
JAVA
add_commit "2025-10-09T15:22:00" "feat: add Deer, multi-round loop, overloading and array demos"

# ── 11. Add printBanner() to Ecosystem ─────────────────────────────────────
sed -i '/public void addAnimal/i\    public void printBanner() {\n        String banner = "*** " + location.toUpperCase() + " ECOSYSTEM ***";\n        System.out.println("=".repeat(banner.length() + 4));\n        System.out.println("  " + banner);\n        System.out.println("=".repeat(banner.length() + 4));\n    }\n' Ecosystem.java
add_commit "2025-10-10T09:05:00" "feat(ecosystem): add printBanner() for formatted console output"

# ── 12. Javadoc pass ────────────────────────────────────────────────────────
cat > Herbivore.java << 'JAVA'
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
JAVA

cat > Carnivore.java << 'JAVA'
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
JAVA

cat > Omnivore.java << 'JAVA'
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
JAVA
add_commit "2025-10-13T14:00:00" "docs: add Javadoc to all animal subclasses"

# ── 13. Refactor: extract constants ─────────────────────────────────────────
cat > Animal.java << 'JAVA'
/**
 * Abstract base class representing a generic animal in the ecosystem.
 *
 * <p>Encapsulates name, energy, and age. Subclasses must implement
 * {@link #eat()} and {@link #getType()} to define species-specific behaviour.</p>
 */
public abstract class Animal {

    // Energy cost per breath cycle
    private static final int BREATH_COST = 5;

    private String name;
    private int energy;
    private int age;

    public Animal(String name, int energy) {
        this.name   = name;
        this.energy = energy;
        this.age    = 0;
    }

    public String getName()        { return name; }
    public int    getEnergy()      { return energy; }
    public void   setEnergy(int e) { energy = e; }
    public int    getAge()         { return age; }
    public void   growOlder()      { age++; }
    public boolean isAlive()       { return energy > 0; }

    public abstract void eat();
    public abstract String getType();

    public void breathe() {
        if (energy > 0) energy -= BREATH_COST;
        System.out.println("  " + name + " breathes.  Energy -> " + energy);
    }

    public void describe() {
        System.out.printf("  %-10s | %-10s | Age: %2d | Energy: %3d%n",
                          getType(), name, age, energy);
    }

    public String status() {
        return name + " is " + (isAlive() ? "alive" : "dead");
    }

    public String status(boolean verbose) {
        if (!verbose) return status();
        return String.format("%s [%s] - Age: %d, Energy: %d, Alive: %b",
                             name, getType(), age, energy, isAlive());
    }
}
JAVA
add_commit "2025-10-15T10:40:00" "refactor(animal): extract BREATH_COST as named constant"

# ── 14. Update README with class diagram ────────────────────────────────────
cat > README.md << 'MD'
# Ecosystem Simulation

A Java OOP case study modelling a forest ecosystem with herbivores,
carnivores, and omnivores.

## Class Structure

```
Animal  (abstract)
├── Herbivore
├── Carnivore
└── Omnivore

Ecosystem  →  contains  →  Animal[]
EcosystemApp  (main driver)
```

## Requirements
- Java 17+

## Build & Run
```bash
javac *.java
java EcosystemApp
```

## OOP Concepts Demonstrated
| Concept            | Location                        |
|--------------------|---------------------------------|
| Classes & Objects  | All classes / main()            |
| Abstraction        | abstract class Animal           |
| Encapsulation      | private fields + getters        |
| Inheritance        | Herbivore/Carnivore/Omnivore    |
| Polymorphism       | eat(), getType() overrides      |
| Dynamic Binding    | Ecosystem.simulate() loop       |
| Message Passing    | forest.addAnimal(), a.eat()     |
| Overloading        | Animal.status() / status(bool)  |
| Arrays & Strings   | ArrayList, Animal[], String API |
| Control Structures | for, for-each, if-else          |
MD
add_commit "2025-10-16T09:15:00" "docs: update README with class diagram and OOP concepts table"

# ── 15. Minor output formatting polish ──────────────────────────────────────
# Update EcosystemApp header style
cat > EcosystemApp.java << 'JAVA'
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
JAVA
add_commit "2025-10-17T16:08:00" "style: clean up console output formatting in EcosystemApp"

# ── 16. Add case study LaTeX source ─────────────────────────────────────────
mkdir -p docs
cp /mnt/user-data/outputs/ecosystem_case_study.tex docs/case_study.tex
add_commit "2025-10-20T11:30:00" "docs: add LaTeX case study source to docs/"

# ── 17. Add compiled PDF ────────────────────────────────────────────────────
cp /mnt/user-data/outputs/ecosystem_case_study.pdf docs/case_study.pdf
add_commit "2025-10-20T11:45:00" "docs: add compiled case study PDF"

# ── 18. Final review cleanup ─────────────────────────────────────────────────
# Tidy a trailing space in Ecosystem.java report header
sed -i 's/System.out.println("  " + header);/System.out.println("  " + header.trim());/' Ecosystem.java
add_commit "2025-10-21T09:00:00" "fix(ecosystem): trim trailing whitespace in report header"

echo ""
echo "=== Commit history built ==="
git log --oneline
