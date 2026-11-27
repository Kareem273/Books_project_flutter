import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/models/booksmodel.dart';
import 'package:flutter_application_1/services/bookservice.dart';

class Booksprovider extends ChangeNotifier
{
  Booksmodel ?books;
  Booksmodel ?searchmodel;
  String ?errormessage;

  Future getbooks()async{
    try{
      books = await Bookservice.getBooks();
      
    }
    catch(e)
    {
      errormessage=e.toString();
      
    }
    notifyListeners();
  }

  Future search({required String keyword})async
  {
     try{
      searchmodel = await Bookservice.search(keywoord:keyword );
      
    }
    catch(e)
    {
      errormessage=e.toString();
      
    }
    notifyListeners();
  }


}