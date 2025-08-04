import 'package:pin_app_challenge/api_provider/posts_api_provider.dart';
import 'package:pin_app_challenge/models/responses/posts_comments_response.dart';
import 'package:pin_app_challenge/models/responses/posts_response.dart';

class PostsRepository{
  late PostsApiProvider _postsApiProvider;

  PostsRepository(){
    _postsApiProvider = PostsApiProvider();
  }

    Future<List<Posts>> getPosts() {
    return _postsApiProvider.getPosts();
  }

   Future<List<PostsComments>> getPostsComments(int postId) {
    return _postsApiProvider.getPostsComments(postId);
  }
}