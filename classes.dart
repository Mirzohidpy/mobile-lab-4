// LAB 4 - Classes Section

class Book {
  String title;
  String author;
  int numberOfPages;
  Book(this.title, this.author, this.numberOfPages);
}

class Student {
  String name;
  int age;
  List<double> grades;
  Student(this.name, this.age, this.grades);

  double calculateAverageGrade() {
    return grades.reduce((a, b) => a + b) / grades.length;
  }
}

class BankAccount {
  String accountNumber;
  String accountHolderName;
  double balance;

  BankAccount(this.accountNumber, this.accountHolderName, this.balance);

  void deposit(double amount) {
    balance += amount;
    print("Deposited $amount. New balance: $balance");
  }

  void withdraw(double amount) {
    if (balance - amount < 0) {
      print("Error: Insufficient funds.");
    } else {
      balance -= amount;
      print("Withdrew $amount. New balance: $balance");
    }
  }
}

class Rectangle {
  double width;
  double height;
  Rectangle(this.width, this.height);

  double get area => width * height;
  double get perimeter => 2 * (width + height);
}
