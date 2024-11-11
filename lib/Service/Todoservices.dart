import 'package:dio/dio.dart';

import '../Model/Todomodel.dart';
class TodoServicese
{
static Dio dio = Dio();
static Future<Todomodel>getdata()async{
  Response response = await dio.get( 'https://dummyjson.com/todos/user/13');
  try
      {
         if(response.statusCode==200)
           {
             return Todomodel.fromjson(response.data);
           }
         else
           {
             throw Exception("There is an Error");
           }
      }
      catch(e)
  {
    throw Exception("There is an Error  please try againn $e");

  }

}

static Future<void>additem({required String newtask})async
{
  await dio.post('https://jsonplaceholder.typicode.com/posts', data: {"todos":newtask, "completed":false,"userId":13});
}
}