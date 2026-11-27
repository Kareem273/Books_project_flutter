class Booksmodel {
  // int id;
  // String imageUrl;
  // double price;
  // String title;
  // String author;
  // String description;
  // double rate;

  // Booksmodel({
  //   required this.id,
  //   required this.imageUrl,
  //   required this.price,
  //   required this.title,
  //   required this.author,
  //   required this.description,
  //   required this.rate
  // });

  // factory Booksmodel.fromJson(Map<String,dynamic>json)
  // {
  //   return Booksmodel(id: json['id'], 
  //   imageUrl: json['imageUrl'],
  //   title: json['title'], 
  //   author: json['author'], 
  //   description: json['description'], 
  //   price: (json['price'] as num).toDouble(),
  //   rate: (json['rate'] as num).toDouble(),
  //   );
  // }

  List<dynamic> books;

  Booksmodel({required this.books});

  factory Booksmodel.fromJson(List<dynamic>json)
  {
    return Booksmodel(books: json);
  }

}