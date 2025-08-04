// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';

class AppLoading extends StatefulWidget {
  final Color? color;
  const AppLoading({Key? key, this.color}) : super(key: key);

  @override
  State<AppLoading> createState() => _AppLoadingState();
}

class _AppLoadingState extends State<AppLoading> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: CircularProgressIndicator(color: widget.color),
            ),
          ),
        ],
      ),
    );
  }
}
