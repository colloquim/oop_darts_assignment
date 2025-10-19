// oop_concepts/inheritance.dart
class Vehicle {
  String brand;
  int speed;

  Vehicle(this.brand, this.speed);

  void displayInfo() {
    print("Brand: $brand, Speed: $speed km/h");
  }
}

class Car extends Vehicle {
  String model;

  Car(String brand, int speed, this.model) : super(brand, speed);

  void showDetails() {
    print("Brand: $brand, Model: $model, Speed: $speed km/h");
  }
}
