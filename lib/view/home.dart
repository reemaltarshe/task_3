import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_manager_app/core/app_color.dart';
import 'package:post_manager_app/cubit/post_cubit.dart';
import 'package:post_manager_app/widget/post_card.dart';

import 'new_post.dart';

class Home extends StatelessWidget {
  const Home ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.secondaryColor,
      appBar: AppBar(
        backgroundColor: AppColor.secondaryColor,
        title: Text("All Posts" ,
          style: TextStyle(
               fontWeight: FontWeight.bold,
               fontSize: 25
         ),),
        centerTitle:  true,
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => NewPost()),
                 );
          },
          child: const Icon(Icons.add),
        backgroundColor: AppColor.PrimaryYellow,
      ),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state is PostLoading){
            return const Center(child: CircularProgressIndicator(),);
          }
          if(state is PostSuccess){
            return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: state.post.length,
                itemBuilder:(context , index){
                  return PostCard(post: state.post[index]);
                }
            );
          }
          if (state is PostError){
            return Center(child:  Text(state.message),);
          }
          return const SizedBox();
        },
      ),
    );
  }
}
