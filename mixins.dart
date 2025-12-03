// LAB 4 - Mixins Section

mixin Flyer {
  void fly() => print("Taking off!");
}

class Bird with Flyer {}

class Plane with Flyer {}

mixin Logger {
  void log(String message) => print("[LOG] $message");
}

class DataService with Logger {
  void fetch() => log("Fetching data");
}

mixin Validator {
  bool isEmailValid(String email) => email.contains("@");
  bool isPasswordStrong(String password) => password.length > 8;
}

class UserSignup with Validator {
  void validate(String email, String password) {
    print("Email valid: ${isEmailValid(email)}");
    print("Password strong: ${isPasswordStrong(password)}");
  }
}

mixin Performer {
  void perform() => print("Performing...");
}

mixin Musician {
  void playInstrument() => print("Playing instrument...");
}

class Artist {}

class Dancer extends Artist with Performer {}

class Guitarist extends Artist with Performer, Musician {}
