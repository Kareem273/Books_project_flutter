import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/authmodel.dart';
import 'package:flutter_application_1/services/authservices.dart';

class Authprovider extends ChangeNotifier
{
  Authmodel ? authmodel;
  String ?errormessage;

  Future register({required String name,
      required String email,
      required String phone,
      required String password,})async
      {
        try{
          authmodel = await Authservices.rigester(name: name, email: email, phone: phone, password: password);
        }
        catch(e)
        {
          errormessage = e.toString();
        }
        notifyListeners();
 } 

 Future login({
      required String email,
      required String password,})async
      {
        try{
          authmodel = await Authservices.login( email: email, password: password);
        }
        catch(e)
        {
          errormessage = e.toString();
        }

        notifyListeners();
 } 

}