// ignore_for_file: file_names

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_app_challenge/bloc/posts/posts_bloc.dart';
import 'package:pin_app_challenge/models/responses/posts_comments_response.dart';
import 'package:pin_app_challenge/widgets/app_loading.dart';

class CommentsScreen extends StatefulWidget {
  final int idPost;
  const CommentsScreen({super.key, required this.idPost});

  @override
  State<CommentsScreen> createState() => _CommentsScreenState();
}

class _CommentsScreenState extends State<CommentsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PostsBloc>().add(GetPostsComments(widget.idPost));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Comentarios del Post ${widget.idPost}',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
      ),
      body: BlocListener<PostsBloc, PostsState>(
        listener: (context, state) {
          if (state is PostsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.message}'),
                backgroundColor: Colors.red,
                action: SnackBarAction(
                  label: 'Reintentar',
                  textColor: Colors.white,
                  onPressed: () {
                    context
                        .read<PostsBloc>()
                        .add(GetPostsComments(widget.idPost));
                  },
                ),
              ),
            );
          }
        },
        child: BlocBuilder<PostsBloc, PostsState>(
          builder: (context, state) {
            if (state is PostsCommentsLoading) {
              return AppLoading();
            } else if (state is PostsCommentsCompleted) {
              final comments = state.getPostsComments;

              if (comments.isEmpty) {
                return const Center(child: Text('No hay comentarios.'));
              }

              return FadeInLeft(child: SafeArea(child: _buildList(comments)));
            } else if (state is PostsCommentsInitial ||
                state is PostsInitial) {
              return const Center(child: Text('Inicializando...'));
            } else if (state is PostsLoading) {
              return AppLoading();
            } else {
              return const Center(child: Text('Ocurrió un error o no hay datos.'));
            }
          },
        ),
      ),
    );
  }

  ListView _buildList(List<PostsComments> comments) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: comments.length,
      itemBuilder: (context, index) {
        final comment = comments[index];
        return _buildCard(comment);
      },
    );
  }

  Card _buildCard(PostsComments comment) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  child: Text(
                    comment.id.toString(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    comment.email,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              comment.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              comment.body,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
