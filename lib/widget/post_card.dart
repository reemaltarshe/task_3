import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:post_manager_app/cubit/post_cubit.dart';
import 'package:post_manager_app/models/post_model.dart';

class PostCard extends StatelessWidget {
  final PostModel post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
          padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment:  CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                    child: Text(post.title, style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold
                    ),),
                ),
                IconButton(
                    onPressed:(){
                      context.read<PostCubit>().deletePost(post.id);
                    },
                    icon:const Icon(Icons.delete, color: Colors.red,))
              ],
            ),
            const SizedBox(height: 5,),
            Text(post.body)
          ],
        ),
      ),
    );
  }
}
