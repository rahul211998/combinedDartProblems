// Print the total hours worked by each employee (as a Map).

// Determine the task that took the most total hours across all employees.

// Return the employee who worked the most hours.


void main() {
  List<Map<String, dynamic>> workLogs = [
    {
      'name': 'Alice',
      'log': [
        {'task': 'Design', 'hours': 5},
        {'task': 'Coding', 'hours': 3},
        {'task': 'Review', 'hours': 2},
      ]
    },
    {
      'name': 'Bob',
      'log': [
        {'task': 'Coding', 'hours': 6},
        {'task': 'Testing', 'hours': 2},
      ]
    },
    {
      'name': 'Charlie',
      'log': [
        {'task': 'Design', 'hours': 2},
        {'task': 'Coding', 'hours': 4},
        {'task': 'Review', 'hours': 4},
      ]
    },
  ];

  Map<String, int> employeeHours = {};
  Map<String, int> taskHours = {};

  for (var entry in workLogs) {
    String name = entry['name'];
    int total = 0;

    for (var taskEntry in entry['log']) {
      String task = taskEntry['task'];
      int hours = taskEntry['hours'];
      // print("hours is => $hours");

      total += hours;
      // print("total is => $total");
      taskHours[task] = (taskHours[task] ?? 0) + hours;
    }

    employeeHours[name] = total;
  }

  print("Total hours by employee:");
  employeeHours.forEach((k, v) => print('$k: $v'));

  String mostTask = taskHours.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  int mostHours = taskHours[mostTask]!;
  print("\nMost time-consuming task: $mostTask ($mostHours hours)");

  String topEmployee = employeeHours.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  int topHours = employeeHours[topEmployee]!;
  print("\nTop employee: $topEmployee ($topHours hours)");
}


//  Step-by-step Visual:
// 🧍 Alice:
// Outer loop runs with entry = Alice

// Inner loop runs 3 times (Design, Coding, Review)

// 🧍 Bob:
// Outer loop runs with entry = Bob

// Inner loop runs 2 times (Coding, Testing)

// 🧍 Charlie:
// Outer loop runs with entry = Charlie

// Inner loop runs 3 times (Design, Coding, Review)
