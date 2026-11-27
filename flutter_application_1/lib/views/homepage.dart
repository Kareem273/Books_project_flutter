import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/bookcard.dart';
import 'package:flutter_application_1/poviders/booksprovider.dart';
import 'package:flutter_application_1/views/search.dart';
import 'package:provider/provider.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(centerTitle: true, title: Text("books"),automaticallyImplyLeading: false,actions: [IconButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>Search()));}, icon:Icon( Icons.search))],),

      body: SafeArea(
        child:Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Consumer<Booksprovider>(
                  builder: (context,value,child){
                    if(value.books==null)
                    {
                      value.getbooks();
                      
                      return  Center(child: CircularProgressIndicator());
                    }
                    var bookslist=value.books!.books;
                    if (bookslist.isEmpty) {
                      return Center(
                        child: Text("No books found"),
                      );
                    }
                
                    return ListView.builder(
                      itemCount:bookslist.length ,
                      itemBuilder:(context,index){
                        var book = bookslist[index];
                        return BookCard(book: book);
                      }
                    );
                  }
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}

