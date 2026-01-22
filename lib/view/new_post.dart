import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/app_color.dart';
import '../cubit/post_cubit.dart';
import '../models/post_model.dart';

class NewPost extends StatefulWidget {
  const NewPost({super.key});

  @override
  State<NewPost> createState() => _NewPostState();
}
class _NewPostState extends State<NewPost> {

  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('New Post', style:  TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25 ),),
      centerTitle: true,),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Title :",style: TextStyle(fontSize: 19),),
              SizedBox(height: 7,),
              TextFormField(
                controller: titleController,
                decoration:  InputDecoration(
                    filled: true,
                    fillColor: AppColor.thirdColor,
                    hintText: 'Enter post title',
                    hintStyle: TextStyle(color: AppColor.fourColor),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(17),
                        borderSide: BorderSide(
                            color: Color(0xFF111828),
                            width: 3))),
                validator: (v) =>
                v == null || v.isEmpty ? 'Title required' : null,
              ),
              SizedBox(height: 21,),
              Text("Body :",style: TextStyle(fontSize: 19),),
              SizedBox(height: 8,),
              TextFormField(
                controller: bodyController,
                decoration: InputDecoration( filled: true,
                    fillColor: AppColor.thirdColor,
                    hintText: 'Write your content here..',
                    hintStyle: TextStyle(color: AppColor.fourColor),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(17),
                        borderSide: const BorderSide(
                            color: Color(0xFF111828),
                            width: 3))),
                maxLines: 4,
                validator: (v) =>
                v == null || v.isEmpty ? 'Body required' : null,
              ),
              const SizedBox(height: 20),
              Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.PrimaryYellow,
                  ),
                  onPressed: _savePost,
                  child: const Text('Save Post', style:  TextStyle(fontWeight:FontWeight.bold,fontSize: 20 , color: Colors.white ),),
                ),

              )
            ],
          ),
        ),
      ),
    );
  }

  void _savePost() async {
    if (!_formKey.currentState!.validate()) return;

    final post = PostModel(
      userId: 1,
      id: 0,
      title: titleController.text,
      body: bodyController.text,
    );

    await context.read<PostCubit>().newPost(post);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text(
              'Post added successfully', style: TextStyle(fontSize: 20),
          )
      ),
    );

    Navigator.pop(context);
  }
}
