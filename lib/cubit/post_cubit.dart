import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:post_manager_app/api/post_api_service.dart';
import 'package:post_manager_app/models/post_model.dart';

part 'post_state.dart';

class PostCubit extends Cubit<PostState> {
  final PostApiService apiService;
  PostCubit(this.apiService) : super(PostInitial());
  
   List<PostModel> _posts=[];
   
   Future<void>fetchPosts() async {
     emit(PostLoading());
     try{
       _posts = await apiService.getAllPost();
       emit(PostSuccess(post: List.from(_posts)));
     }catch (e){
       emit(PostError(message: 'No Internet'));
     }
   }

   Future<void> newPost(PostModel post) async {
     emit(PostLoading());
     try{
       final addPost= await apiService.createPost(post);
       _posts.insert(0, addPost);
       emit(PostSuccess(post: List.from(_posts)));
     }catch(e){
       emit(PostError(message: 'Failed to create post'));
     }
   }

   Future<void> deletePost(int id) async {
     try {
       await apiService.deletePost(id);
       _posts.removeWhere((p) => p.id == id);
       emit(PostSuccess(post: List.from(_posts)));
     } catch (e){
       emit(PostError(message: 'Failed delete'));
     }
   }
}
