class Todomodel
{
  List<dynamic>result;
  int Total;
  Todomodel({required this.result , required this.Total});
  factory Todomodel.fromjson(Map<String,dynamic>json)
  {
    return Todomodel(result: json['todos'], Total: json['total']);
  }

}