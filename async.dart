// LAB 4 - Async Programming Section

Future<String> generateReport() {
  return Future.delayed(Duration(seconds: 1), () => "Report generated!");
}

Future<String> generateReportAsync() async {
  await Future.delayed(Duration(seconds: 1));
  return "Report generated!";
}

Future<int> fetchUserId() async {
  await Future.delayed(Duration(seconds: 1));
  return 123;
}

Future<String> fetchUserDetails(int userId) async {
  await Future.delayed(Duration(seconds: 1));
  return "User-$userId";
}

Future<String> fetchConfiguration() async {
  await Future.delayed(Duration(seconds: 1));
  return "Config Loaded";
}

Future<String> loadResources() async {
  await Future.delayed(Duration(seconds: 2));
  return "Resources Loaded";
}
