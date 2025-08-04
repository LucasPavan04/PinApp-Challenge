import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pin_app_challenge/models/responses/posts_comments_response.dart';
import 'package:pin_app_challenge/models/responses/posts_response.dart';
import 'package:pin_app_challenge/repository/posts_repository.dart';
part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  PostsRepository? postsRepository;
  PostsBloc({this.postsRepository}) : super(PostsInitial()) {
    postsRepository = PostsRepository();
    on<PostsEvent>(mapEventToState);
  }

  Future<void> mapEventToState(
    PostsEvent event,
    Emitter<PostsState> emit,
  ) async {
    try {
      if (event is GetPosts) {
        emit(PostsLoading());

        var response = await postsRepository!.getPosts();
        emit(PostsCompleted(response));
      }
      if(event is GetPostsComments){
        var response = await postsRepository!.getPostsComments(event.idPost);
        emit(PostsCommentsCompleted(response));
      }
    } catch (e) {
      emit(PostsError(e.toString()));
    }
  }
}
