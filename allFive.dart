void main() {
  List<Map<String, dynamic>> students = [
    {
      "name": "Alice",
      "attendance": {
        "2024-05-01": "P",
        "2024-05-02": "A",
        "2024-05-03": "L",
        "2024-05-04": "P"
      }
    },
    {
      "name": "Bob",
      "attendance": {
        "2024-05-01": "A",
        "2024-05-02": "A",
        "2024-05-03": "L",
        "2024-05-04": "P"
      }
    },
    {
      "name": "Charlie",
      "attendance": {
        "2024-05-01": "P",
        "2024-05-02": "P",
        "2024-05-03": "P",
        "2024-05-04": "L"
      }
    },
  ];

  List<Map<String, dynamic>> studentScores = [];

  for (var student in students) {
    String name = student["name"];
    Map<String, String> attendance = Map<String, String>.from(student["attendance"]);

    double score = 0;
    int totalDays = attendance.length;

    attendance.forEach((date, status) {
      if (status == "P") {
        score += 1.0;
      } else if (status == "L") {
        score += 0.5;
      } // A gives 0, so no need to add
    });

    double rate = (score / totalDays) * 100;

    studentScores.add({
      "name": name,
      "rate": rate,
    });
  }

  // Sort by attendance rate descending
  studentScores.sort((a, b) => b["rate"].compareTo(a["rate"]));

  // Print result
  print("📋 Attendance Summary:");
  for (var student in studentScores) {
    print("${student["name"]} - ${student["rate"].toStringAsFixed(1)}%");
  }

  var topStudent = studentScores.first;
  print("\n🏆 ${topStudent["name"]} has the highest attendance rate: ${topStudent["rate"].toStringAsFixed(1)}%");
}
