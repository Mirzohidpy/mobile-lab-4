// LAB 4 - Polymorphism Section

class Weapon {
  void action() {}
}

class Sword extends Weapon {
  @override
  void action() => print("Swinging!");
}

class Bow extends Weapon {
  @override
  void action() => print("Firing!");
}

class AnimalPoly {
  void eat() {}
}

class Lion extends AnimalPoly {
  @override
  void eat() => print("Eating meat.");
}

class Goat extends AnimalPoly {
  @override
  void eat() => print("Eating grass.");
}

void feed(AnimalPoly animal) => animal.eat();

abstract class PaymentMethod {
  void pay(double amount);
}

class CreditCard extends PaymentMethod {
  @override
  void pay(double amount) => print("Paid $amount by Credit Card.");
}

class PayPal extends PaymentMethod {
  @override
  void pay(double amount) => print("Paid $amount via PayPal.");
}

abstract class DataFormatter {
  String format(Map<String, dynamic> data);
}

class JSONFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) => data.toString();
}

class KeyValueFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) =>
      data.entries.map((e) => "${e.key}: ${e.value}").join("\n");
}
