// Create a Map where the key is the projectName, and the value is the total hours worked by all employees on that project.

// Return a List of employee names who have worked more than 50 hours total across all projects.

// Return a Map where each employee's name maps to a List of project names they worked on.


void main() {
  List<Map<String, dynamic>> employees = [
    {
      "id": 1,
      "name": "Alice",
      "projects": [
        {"projectId": 101, "projectName": "Alpha", "hoursWorked": 40},
        {"projectId": 102, "projectName": "Beta", "hoursWorked": 20},
      ]
    },
    {
      "id": 2,
      "name": "Bob",
      "projects": [
        {"projectId": 101, "projectName": "Alpha", "hoursWorked": 10},
        {"projectId": 103, "projectName": "Gamma", "hoursWorked": 60},
      ]
    },
    {
      "id": 3,
      "name": "Charlie",
      "projects": []
    }
  ];

  // Task 1: Total hours per project
  Map<String, int> totalHoursPerProject = {};
  for (var emp in employees) {
    for (var project in emp['projects']) {
      String name = project['projectName'];
      // print(name);
      int hours = project['hoursWorked'];
      totalHoursPerProject[name] = (totalHoursPerProject[name] ?? 0) + hours;
    }
  }
  print("Total hours per project:\n$totalHoursPerProject");

  // Task 2: Employees who worked more than 50 hours
  List<String> heavyWorkers = [];
  for (var emp in employees) {
    int totalHours = 0;
    for (var project in emp['projects']) {
      totalHours += project['hoursWorked'] as int;
    }
    if (totalHours > 50) {
      heavyWorkers.add(emp['name']);
    }
  }
  print("Employees with > 50 hours: $heavyWorkers");

  // Task 3: Map employee name to list of project names
  Map<String, List<String>> employeeProjects = {};
  for (var emp in employees) {
    String name = emp['name'];
    List<String> projectNames = emp['projects']
        .map<String>((p) => p['projectName'] as String)
        .toList();
    employeeProjects[name] = projectNames;
  }
  print("Employee to projects: $employeeProjects");
}
