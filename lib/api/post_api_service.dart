
import 'package:dio/dio.dart';
import 'package:post_manager_app/api/dio_client.dart';
import 'package:post_manager_app/models/post_model.dart';

class PostApiService {
  final Dio _dio = DioClient.dio;

  static const String postsEndpoint = '/posts';


  Future<List<PostModel>>getAllPost() async{
    try{
      final response = await _dio.get(postsEndpoint);
      final List data = response.data;
      return data.map((e) => PostModel.fromjson(e)).toList();
    }catch (e){
      throw Exception('Failed to load posts');
    }
  }

     Future<PostModel> createPost(PostModel post) async{
    try{
      final response = await _dio.post(
        postsEndpoint,
          data: post.tojson(),
      );
      return PostModel.fromjson(response.data);
    }catch (e){
      throw Exception('Failed to create post');
    }
     }
    Future<void> deletePost(int id) async{
    try{
      final response = await _dio.delete('$postsEndpoint/$id');
    }catch (e){
      throw Exception('Failed to delete post');
    }
     }
}