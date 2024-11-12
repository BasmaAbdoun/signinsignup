import 'package:flutter/cupertino.dart';

import '../Modls/toke-model.dart';
import '../Services/Signupservices.dart';

class Signupprovider extends ChangeNotifier
{
  Regestiermodel?regestiermodel;
  Future<bool>Signup(name , email , pass)async
  {
     try
         {
           await Signupservice.addData(name, email, pass);
           notifyListeners();
           return true;
         }
         catch(e)
    {
      throw Exception("Server Error");
    }
     return false;
  }
}