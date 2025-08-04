part of 'posts_bloc.dart';

abstract class PostsState extends Equatable {
  const PostsState();
}

class PostsInitial extends PostsState {
  const PostsInitial();

  @override
  List<Object> get props => [];
}

class PostsLoading extends PostsState {
  const PostsLoading();

  @override
  List<Object> get props => [];
}

class PostsCompleted extends PostsState {
  final List<Posts> _listaPosts;

  const PostsCompleted(this._listaPosts);

  List<Posts> get getPosts => _listaPosts;

  @override
  List<Object?> get props => [_listaPosts];
}

class PostsCommentsInitial extends PostsState {
  const PostsCommentsInitial();

  @override
  List<Object> get props => [];
}

class PostsCommentsLoading extends PostsState {
  const PostsCommentsLoading();

  @override
  List<Object> get props => [];
}

class PostsCommentsCompleted extends PostsState {
  final List<PostsComments> _listaPostsComments;

  const PostsCommentsCompleted(this._listaPostsComments);

  List<PostsComments> get getPostsComments => _listaPostsComments;

  @override
  List<Object?> get props => [_listaPostsComments];
}
class PostsError extends PostsState {
  final String message;

  const PostsError(this.message);

  @override
  List<Object> get props => [message];
}