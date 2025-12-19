void main(){
  Map<String, List<String>> cityToTrucks = {
  "New York": ["T1", "T3"],
  "Los Angeles": ["T1"],
  "Chicago": ["T1", "T2"],
  "Houston": ["T2", "T3"],
  "Phoenix": ["T2"],
  "Miami": ["T3"]
};

// print(cityToTrucks.entries);
  // for (var entry in cityToTrucks.entries) {
  //   print("City: ${entry.key}, Trucks: ${entry.value}");
  // }
// }
// var vals = cityToTrucks.entries.where((element) => element.value.length > 1).map((e) => e.key).toSet();
// print(vals);

// List nums = [1,2,3,4,5];
// nums = nums.map((e) => e +1).where((element) => element > 4).toList();
// print(nums);
}
