import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_manager_app/api/post_api_service.dart';
import 'package:post_manager_app/cubit/post_cubit.dart';
import 'package:post_manager_app/view/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostCubit (PostApiService())..fetchPosts(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData( fontFamily: 'NotoSerif'),
        home:const Home(),
      ),
    );
  }
}
