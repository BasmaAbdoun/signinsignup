import 'package:dio/dio.dart';
import 'package:signinsignup/Modls/toke-model.dart';

class Loginsrvices {
  static Dio dio = Dio();
  static addData(String email, String pass) async {
    Response response = await dio.post(
      'https://todo-app-backend-dusky.vercel.app/api/auth/login',
      data: {"password": pass, "email": email},
    );
    if (response.statusCode! >= 200 && response.statusCode! < 300) {
      print(response.data);
      return Regestiermodel.fromtoken(response.data);
    } else {
      throw Exception("Error in server");
    }
  }
}
