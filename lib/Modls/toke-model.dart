class Regestiermodel
{
  String token;
  Regestiermodel({required this.token});
  factory Regestiermodel.fromtoken(Map<String,dynamic>json)
  {
    return Regestiermodel(token: json['token']);
  }
}