// LAB 4 - Exceptions Section

void printElement(List list, int index) {
  try {
    print(list[index]);
  } on RangeError {
    print("Error: Invalid index.");
  }
}

class InvalidInputException implements Exception {
  String message;
  InvalidInputException(this.message);

  @override
  String toString() => message;
}

void processText(String text) {
  if (text.isEmpty) throw InvalidInputException("Input cannot be empty!");
  print("Processed: $text");
}

void readDatabase() {
  try {
    print("Reading data...");
    throw Exception("Database error!");
  } catch (e) {
    print("Error occurred: $e");
  } finally {
    print("Database connection closed.");
  }
}
