import 'package:self_learning1/repository/post_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:self_learning1/bloc/post_bloc.dart';
import 'package:self_learning1/bloc/post_event.dart';
import 'package:self_learning1/bloc/post_state.dart';
import 'package:self_learning1/models/post_model.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  List<PostModel> posts = [];
  PostBloc(this.repository) : super(PostInitial()) {

      on<LoadPosts>((event, emit) async{
            emit(PostLoading());

            posts = await repository.getPost();

            emit(PostLoaded(posts));
      });


      on<AddPosts>((event, emit) async{
               
               posts.add(event.post);

              await repository.savePost(posts);

             emit(PostLoaded(List.from(posts)));


      });



  }
}
