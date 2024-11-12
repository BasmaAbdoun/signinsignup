import 'package:flutter/cupertino.dart';

import '../Modls/toke-model.dart';
import '../Services/Loginservicess.dart';

class Loginprovider extends ChangeNotifier
{
  Regestiermodel?regestiermodel;
  Future<bool>Login(email , pass)async{
    try
    {
      await Loginsrvices.addData(email, pass);
      notifyListeners();
      return true;
    }
    catch(e)
    {
      throw Exception("Errror");
    }
    return false;
  }
}