import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/details.dart';

class BookCard extends StatelessWidget {
  const new({
    super.key,
    required this.book,
  });

  final dynamic book;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Details(book: book,)));
      },
      child: Card(
      elevation: 12,
      child: ListTile(
        leading: Container(
          width: 50,
          height: 70,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(
              image: NetworkImage(book['imageUrl']),
              fit: BoxFit.cover
            )
          ),
        ),
        title: Text(book['title']),
        subtitle: Text(book['author']),
        trailing: Text(book['rate'].toString()),
      ),
         ),
    );
  }
}