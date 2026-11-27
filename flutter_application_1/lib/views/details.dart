import 'package:flutter/material.dart';

class Details extends StatelessWidget {
  const Details(
    {
      super.key,
      required this.book,
    }
  );
  final dynamic book;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(centerTitle: true ,title: Text(book['title']),),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: 400,
          decoration: BoxDecoration(
            
          ),
          child: Card(
            elevation: 12,
            child: Row(
              children: [
                Container(
                  height: double.infinity,
                  width: 200,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: NetworkImage(book['imageUrl']
                    ), fit: BoxFit.cover),
                    
                  ),
                ),
                SizedBox(width: 12,),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(book['title'],style: TextStyle(fontSize: 32,fontWeight: FontWeight.bold),),
                      SizedBox(height: 12,),
                      Text(book['author'],style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                      SizedBox(height: 12,),
                      Text(book['description'],style: TextStyle(fontSize: 16,),),
                      SizedBox(height: 12,),
                      Text('${book['rate'].toString()}⭐',style: TextStyle(fontSize: 16,),),
                      SizedBox(height: 12,),
                      Text('${book['price'].toString()} \$',style: TextStyle(fontSize: 16,),)
                    ],
                  ),
                )
              ],
            ),
            
          ),
        )
      ),
    );
  }
}