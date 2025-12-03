// LAB 4 - Inheritance Section

class Animal {
  void makeSound() {}
}

class Dog extends Animal {
  @override
  void makeSound() => print("Woof!");
}

class Cat extends Animal {
  @override
  void makeSound() => print("Meow!");
}

class ShapeBase {
  String color;
  ShapeBase(this.color);
}

class Circle extends ShapeBase {
  double radius;
  Circle(this.radius, String color) : super(color);
}

class Square extends ShapeBase {
  double sideLength;
  Square(this.sideLength, String color) : super(color);
}

class Employee {
  String name;
  double baseSalary;
  Employee(this.name, this.baseSalary);

  double calculateSalary() => baseSalary;
}

class Manager extends Employee {
  double bonus;

  Manager(String name, double baseSalary, this.bonus)
      : super(name, baseSalary);

  @override
  double calculateSalary() => baseSalary + bonus;
}

class LibraryItem {
  String title;
  int id;
  LibraryItem(this.title, this.id);

  String getDetails() => "ID: $id, Title: $title";
}

class BookItem extends LibraryItem {
  String author;
  BookItem(String title, int id, this.author) : super(title, id);

  @override
  String getDetails() => "${super.getDetails()}, Author: $author";
}

class DVD extends LibraryItem {
  String director;
  DVD(String title, int id, this.director) : super(title, id);

  @override
  String getDetails() => "${super.getDetails()}, Director: $director";
}
