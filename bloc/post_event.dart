import 'package:self_learning1/models/post_model.dart';

abstract class PostEvent{}
class LoadPosts extends PostEvent{}
class AddPosts extends PostEvent{
      final PostModel post;

      AddPosts(this.post);

      
}