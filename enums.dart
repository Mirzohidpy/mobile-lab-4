// LAB 4 - Enums Section

enum OrderStatus { pending, processing, shipped, delivered, cancelled }

enum TrafficLight { red, yellow, green }

String trafficAction(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      return "Stop";
    case TrafficLight.yellow:
      return "Caution";
    case TrafficLight.green:
      return "Go";
  }
}

enum UserRole { admin, editor, guest }

class User {
  String name;
  UserRole role;

  User(this.name, this.role);

  bool hasEditPermission() =>
      role == UserRole.admin || role == UserRole.editor;
}

extension TrafficLightDuration on TrafficLight {
  int get durationInSeconds {
    switch (this) {
      case TrafficLight.red:
        return 30;
      case TrafficLight.yellow:
        return 5;
      case TrafficLight.green:
        return 45;
    }
  }
}
