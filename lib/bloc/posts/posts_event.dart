part of 'posts_bloc.dart';

abstract class PostsEvent extends Equatable {
  const PostsEvent();
}

class GetPosts extends PostsEvent {
  @override
  List<Object> get props => [];
}

class GetPostsComments extends PostsEvent {
  final int idPost;

  const GetPostsComments(this.idPost);

  @override
  List<Object> get props => [idPost];
}