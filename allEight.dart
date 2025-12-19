// Returns a list of names of students who scored more than 75.

// Also returns the average marks of all students.

void main(){
    List<Map<String, dynamic>> students = [
    {'name': 'Alice', 'marks': 85},
    {'name': 'Bob', 'marks': 58},
    {'name': 'Charlie', 'marks': 91},
    {'name': 'Diana', 'marks': 76},
    {'name': 'Eve', 'marks': 42},
  ];

  List filteredList = [];
  int totalMarks = 0;


  for(var student in students){
    final name = student["name"];
    final marks = student["marks"];
    totalMarks += marks as int;

    if(student["marks"] > 75){
      filteredList.add(name);
    }
  }
  final average = totalMarks / students.length;
  print(filteredList);
  print(average);
}