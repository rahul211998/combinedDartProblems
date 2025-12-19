void main(){
    List<Map<String, dynamic>> trucks = [
  {"truckId": "T1", "cities": ["New York", "Los Angeles", "Chicago"]},
  {"truckId": "T2", "cities": ["Chicago", "Houston", "Phoenix"]},
  {"truckId": "T3", "cities": ["New York", "Miami", "Houston"]},
];

String id = "";
List<String> myCities = [];
Map<String,dynamic> vals = {};

for(var truck in trucks){
   id = truck["truckId"];
   myCities = truck["cities"];
    for(var myCity in myCities){
    vals.putIfAbsent(myCity, () => []).add(id);
  }
  }
  print(vals);
}