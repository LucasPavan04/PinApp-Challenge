import 'package:dio/dio.dart';
import 'package:pin_app_challenge/models/responses/posts_comments_response.dart';
import 'package:pin_app_challenge/models/responses/posts_response.dart';

class PostsApiProvider {
  Dio dio = Dio();

  Future<List<Posts>> getPosts() async {
    try {
      Response response = await dio.get(
        'https://jsonplaceholder.typicode.com/posts',
        options: Options(
          validateStatus: (status) => status != null && status < 500,
          headers: {
            'User-Agent':
                'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0.0.0 Safari/537.36',
            'Accept': 'application/json',
            'Accept-Language': 'en-US,en;q=0.9',
          },
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      return List<Posts>.from(response.data.map((x) => Posts.fromJson(x)));
    } catch (e) {
      throw Exception('Falló al obtener los posts: $e');
    }
  }

  Future<List<PostsComments>> getPostsComments(int postId) async {
    try {
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/comments?postId=$postId',
        options: Options(
          validateStatus: (status) => status != null && status < 500,
           headers: {
            'User-Agent':
                'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/115.0.0.0 Safari/537.36',
            'Accept': 'application/json',
            'Accept-Language': 'en-US,en;q=0.9',
          },
          receiveTimeout: const Duration(seconds: 10),
        ),
      );
      return List<PostsComments>.from(
        response.data.map((x) => PostsComments.fromJson(x)),
      );
    } catch (e) {
      throw Exception('Falló al obtener los comments: $e');
    }
  }
}
