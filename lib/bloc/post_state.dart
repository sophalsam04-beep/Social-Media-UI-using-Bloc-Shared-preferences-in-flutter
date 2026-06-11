import 'package:self_learning1/models/post_model.dart';

abstract class PostState{}
class PostInitial extends PostState{}
class PostLoading extends PostState{}
class PostLoaded extends PostState{
    final List<PostModel> post;

    PostLoaded(this.post);
}