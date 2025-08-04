import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_app_challenge/bloc/posts/posts_bloc.dart';
import 'package:pin_app_challenge/screens/postsScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
//final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();

    return MaterialApp(
      //navigatorObservers: [routeObserver],
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BlocProvider(
  create: (context) => PostsBloc(),
  child: const PostsScreen(),
),

    );
  }
}
