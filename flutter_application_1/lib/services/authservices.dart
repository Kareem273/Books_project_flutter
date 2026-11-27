import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/authmodel.dart';

class Authservices {
  static Dio dio=Dio();

    static Future<Authmodel>rigester({
      required String name,
      required String email,
      required String phone,
      required String password,
    })async
    {
        try{
            Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",data: {"name":name,"email":email,"password":password,"phone":phone});
            return Authmodel.fromJson(response.data);
        }
        on DioException catch(e)
        {
          throw Exception(e);
        }
        catch(e)
        {
          throw Exception(e);
        }
    }




    static Future<Authmodel>login({
      required String email,
      required String password,
    })async
    {
        try{
            Response response = await dio.post("https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",data: {"email":email,"password":password});
            return Authmodel.fromJson(response.data);
        }
        on DioException catch(e)
        {
          throw Exception(e);
        }
        catch(e)
        {
          throw Exception(e);
        }
    }
    
}