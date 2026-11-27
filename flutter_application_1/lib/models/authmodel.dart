

class Authmodel {
  bool  statusCode;
  String message;

  Authmodel({required this.message,required this.statusCode});

  factory Authmodel.fromJson(Map<String,dynamic>json)
  {
    return Authmodel(message: json['message'], statusCode: json['statusCode']);
  }
}