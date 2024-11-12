import 'package:dio/dio.dart';
import 'package:signinsignup/Modls/toke-model.dart';

class Signupservice
{
  static Dio dio = Dio();
  static addData(String name , String email , String pass)async
  {
    Response response = await dio.post('https://todo-app-backend-dusky.vercel.app/api/auth/register',
    data: {
      "name":name,
      "email":email,
      "password":pass,
    });
    if(response.statusCode! >= 200 && response.statusCode! < 300)
      {
        print(response.data);
        Regestiermodel.fromtoken(response.data);
      }
    else {
      throw Exception("Error in server");
    }
  }
}