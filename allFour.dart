// Problem: Student Grades Analysis System
// You are given a List<Map<String, dynamic>> where each map represents a student and their scores across subjects. Your task is to:

// Compute the average score for each student.

// Identify the top 3 students based on their average scores.

// Create a new list that groups students by grade bands:

// "A" for average ≥ 90

// "B" for average ≥ 75 and < 90

// "C" for average ≥ 60 and < 75

// "D" for average < 60

final students = [
  {
    'name': 'Alice',
    'scores': {'Math': 95, 'English': 88, 'Science': 92}
  },
  {
    'name': 'Bob',
    'scores': {'Math': 78, 'English': 81, 'Science': 74}
  },
  {
    'name': 'Charlie',
    'scores': {'Math': 65, 'English': 58, 'Science': 60}
  },
  {
    'name': 'David',
    'scores': {'Math': 99, 'English': 93, 'Science': 96}
  },
  {
    'name': 'Eve',
    'scores': {'Math': 88, 'English': 79, 'Science': 85}
  },
];


void main(){
  List<Map<String, dynamic>> withAverages = students.map((student) {
    

    final scores = student['scores'] as Map<String, int>;
        if(scores == null){
          print("yes");
    };
    // print(scores);
    final total = scores.values.reduce((a, b) => a + b);
    var avg = total / scores.length;
    // print(avg);
    return {
      'name': student['name'],
      'average': avg,
    };
  }).toList();
  print(withAverages);
  
  final topOne = withAverages.map((e) => e["average"]).reduce((value, element) {
    if(value < element){
      return element;
    }
    return value;
  });

  print("the first is $topOne");
      double first = topOne;
    double second = 0.0;
    double third = 0.0;
    Map names = {"myName1" : "", "myName2" : "" , "myName3" : ""};

  List<dynamic> topThree = withAverages.map((e) {
    // return e["average"];

    if(e["average"] >= first){
      names["myName1"] = e["name"];
      return e["name"];
    }
    else if(e["average"] >= second){
      second = e["average"];
      print("second is => $second");
      names["myName2"] = e["name"];
      return e["name"];
    }
    else if(e["average"] >= third){
      third = e["average"];
      print("third is => $third");
      names["myName3"] = e["name"];
      return e["name"];
    }

    // if(e["average"] >= first){
    //   first = e["average"];
    // }
    // else if(e["average"] >= second){
    //   second = e["average"];
    // }
    // else{
    //   third = e["average"];
    // }
    // // print("$first , $second , $third");
    // return {first,second,third};
  }).toList();
  // topThree.sort();
  print(topThree);
  print("the names is => $names");

  final grades = withAverages.map((e) {
    final avrgs = e["average"];

    if(avrgs >= 90){
      e.addAll({"grade" : "A"});
      return e;
    }
    if(avrgs >= 75 && avrgs < 90){
      e.addAll({"grade" : "B"});
      return e;
    }
        if(avrgs >= 60 && avrgs < 75){
      e.addAll({"grade" : "C"});
      return e;
    }
            if(avrgs < 60){
      e.addAll({"grade" : "D"});
      return e;
    }
    
  });

  print("grades is => $grades");
}



// print(scores); => {Math: 95, English: 88, Science: 92}
// {Math: 78, English: 81, Science: 74}
// {Math: 65, English: 58, Science: 60}
// {Math: 99, English: 93, Science: 96}
// {Math: 88, English: 79, Science: 85}

//toatl => 275
// 233
// 183
// 288
// 252