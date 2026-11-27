import 'package:dio/dio.dart';
import 'package:flutter_application_1/models/booksmodel.dart';

class Bookservice {
  static Dio dio=Dio();

  static Future<Booksmodel> getBooks()async
  {
    Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBooks");

    

    return Booksmodel.fromJson(response.data);
  }

  static Future<Booksmodel> search({required String keywoord})async
  {
    Response response =await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$keywoord");
     

     return Booksmodel.fromJson(response.data);
  }
}