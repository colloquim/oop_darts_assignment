// oop_concepts/polymorphism.dart
class Animal {
  void makeSound() {
    print("The animal makes a sound");
  }
}

class Dog extends Animal {
  @override
  void makeSound() {
    print("The dog barks 🐶");
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print("The cat meows 🐱");
  }
}
