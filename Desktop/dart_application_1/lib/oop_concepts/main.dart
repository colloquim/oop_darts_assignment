// oop_concepts/main.dart
import 'encapsulation.dart';
import 'inheritance.dart';
import 'polymorphism.dart';
import 'abstraction.dart';

void main() {
  print("---- Encapsulation ----");
  BankAccount acc = BankAccount("Alice", 500);
  acc.deposit(200);
  acc.withdraw(100);

  print("\n---- Inheritance ----");
  Car car = Car("Toyota", 180, "Corolla");
  car.showDetails();

  print("\n---- Polymorphism ----");
  List<Animal> animals = [Dog(), Cat()];
  for (var a in animals) {
    a.makeSound();
  }

  print("\n---- Abstraction ----");
  Shape circle = Circle(5);
  Shape rect = Rectangle(4, 6);
  print("Area of Circle: ${circle.area()}");
  print("Area of Rectangle: ${rect.area()}");
}
