import 'package:flutter/material.dart';

import 'package:flutter_application_1/custom/bookcard.dart';
import 'package:flutter_application_1/poviders/booksprovider.dart';
import 'package:provider/provider.dart';

class Search extends StatelessWidget {
  Search({super.key});

  final TextEditingController search = TextEditingController();
  @override
  Widget build(BuildContext context) {
    Booksprovider provider = Provider.of<Booksprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("search"),
        
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextField(
                controller: search,
                onChanged: (value) {
                  provider.search(keyword: value);
                },
              ),
              Expanded(
                child: Consumer<Booksprovider>(
                  builder: (context, value, child) {
                    if (value.searchmodel == null) {
                      value.search(keyword: search.text);

                      return Center(child: CircularProgressIndicator());
                    }
                    if (search.text.isEmpty) {
                      value.search(keyword: search.text);
                      return Center(child: Text("no results found"));
                    }
                    var bookslist = value.searchmodel!.books;
                    if (bookslist.isEmpty) {
                      return Center(child: Text("No books found"));
                    }

                    return ListView.builder(
                      itemCount: bookslist.length,
                      itemBuilder: (context, index) {
                        var book = bookslist[index];
                        return BookCard(book: book);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
