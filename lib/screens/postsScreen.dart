// ignore_for_file: file_names

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_app_challenge/bloc/posts/posts_bloc.dart';
import 'package:pin_app_challenge/models/responses/posts_response.dart';
import 'package:pin_app_challenge/screens/commentsScreen.dart';
import 'package:pin_app_challenge/widgets/app_loading.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  String searchQuery = '';
  List<Posts> filteredPosts = [];
  Set<int> likedPosts = {};

  @override
  void initState() {
    super.initState();
    context.read<PostsBloc>().add(GetPosts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      body: _buildView(context),
    );
  }

  SafeArea _buildView(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (query) {
                final state = context.read<PostsBloc>().state;
                if (state is PostsCompleted) {
                  _filterPosts(query, state.getPosts);
                }
              },
              decoration: _buildDecoration(),
            ),
          ),
          Expanded(
            child: BlocListener<PostsBloc, PostsState>(
              listener: (context, state) {
                if (state is PostsError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error: ${state.message}'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: BlocBuilder<PostsBloc, PostsState>(
                builder: (context, state) {
                  if (state is PostsInitial) {
                    return const Center(child: Text("Inicializando..."));
                  }

                  if (state is PostsLoading) {
                    return AppLoading();
                  }

                  if (state is PostsCompleted) {
                    final posts = searchQuery.isEmpty
                        ? state.getPosts
                        : filteredPosts;

                    if (posts.isEmpty) {
                      return const Center(
                        child: Text('No se encontraron resultados'),
                      );
                    }

                    return FadeInLeft(child: _buildList(posts));
                  }

                  if (state is PostsError) {
                    return const Center(
                      child: Text('Ocurrió un error al cargar los posts.'),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _buildDecoration() {
    return InputDecoration(
      hintText: 'Buscar por id...',
      prefixIcon: const Icon(Icons.search),
      filled: true,
      fillColor: Colors.deepPurple.shade50,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  ListView _buildList(List<Posts> posts) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: InkWell(
            onTap: () => _navigateToComments(post.id),
            borderRadius: BorderRadius.circular(12),
            child: _buildCard(post),
          ),
        );
      },
    );
  }

  Card _buildCard(Posts post) {
    final isLiked = likedPosts.contains(post.id);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.deepPurple,
                  child: Text(
                    post.id.toString(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'User ${post.userId}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.thumb_up,
                    color: isLiked ? Colors.deepPurple : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      if (isLiked) {
                        likedPosts.remove(post.id);
                      } else {
                        likedPosts.add(post.id);
                      }
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              post.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              post.body,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  void _filterPosts(String query, List<Posts> allPosts) {
    setState(() {
      searchQuery = query.trim();
      if (searchQuery.isEmpty) {
        filteredPosts = allPosts;
      } else {
        final int? queryId = int.tryParse(searchQuery);
        filteredPosts = queryId != null
            ? allPosts.where((post) => post.id == queryId).toList()
            : [];
      }
    });
  }

  Future<void> _navigateToComments(int postId) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<PostsBloc>(),
          child: CommentsScreen(idPost: postId),
        ),
      ),
    );
    if (mounted) {
      context.read<PostsBloc>().add(GetPosts());
    }
  }
}
