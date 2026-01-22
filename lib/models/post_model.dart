class PostModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  PostModel({required this.userId, required this.id, required this.title, required this.body});

  Map<String, dynamic>tojson() {
    return{
      'userId' : userId,
      'title' : title,
      'body' : body,
    };
  }

  factory PostModel.fromjson(Map<String , dynamic>json){
    return PostModel(
        userId: json['userId'],
        id: json['id'],
        title: json['title'],
        body: json['body'],
    );
  }

}