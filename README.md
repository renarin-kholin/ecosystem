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
