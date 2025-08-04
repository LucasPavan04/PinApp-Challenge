import 'dart:convert';

List<PostsComments> postsCommentsFromJson(String str) => List<PostsComments>.from(json.decode(str).map((x) => PostsComments.fromJson(x)));

String postsCommentsToJson(List<PostsComments> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PostsComments {
    int postId;
    int id;
    String name;
    String email;
    String body;

    PostsComments({
        required this.postId,
        required this.id,
        required this.name,
        required this.email,
        required this.body,
    });

    factory PostsComments.fromJson(Map<String, dynamic> json) => PostsComments(
        postId: json["postId"],
        id: json["id"],
        name: json["name"],
        email: json["email"],
        body: json["body"],
    );

    Map<String, dynamic> toJson() => {
        "postId": postId,
        "id": id,
        "name": name,
        "email": email,
        "body": body,
    };
}
