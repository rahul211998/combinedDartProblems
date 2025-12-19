void main() {
  Map projects = {
    "lists": [
      {"projectId": 101, "projectName": "Alpha", "hoursWorked": 40},
      {"projectId": 102, "projectName": "Beta", "hoursWorked": 20},
      {"projectId": 101, "projectName": "Alpha", "hoursWorked": 80},
      {"projectId": 102, "projectName": "Beta", "hoursWorked": 20},
    ]
  };

  List<dynamic> myList = projects["lists"];
  Map<String, dynamic> totalHours = {};

  for (var item in myList) {
    String name = item["projectName"];
    int hours = item["hoursWorked"];

    // putIfAbsent creates the list if it doesn't exist
    totalHours.putIfAbsent(name, () => []).add(hours);
    // totalHours[name]!.add(hours);
    
  }
  
  for(var t in totalHours.entries){
    var lists = t.value.reduce((a,b) => a+b);
    totalHours[t.key] = lists;
  }
  

  print(totalHours);
}
