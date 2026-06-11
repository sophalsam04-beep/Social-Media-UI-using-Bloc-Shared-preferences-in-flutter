import 'package:shared_preferences/shared_preferences.dart';
import 'package:self_learning1/models/post_model.dart';
import 'dart:convert';

class PostRepository {
  Future<List<PostModel>> getPost() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final data = await prefs.getString('posts');

    if(data == null) return [];

    final List decoded = jsonDecode(data.toString());

    return decoded.map((e) => PostModel.fromJson(e)).toList();
  }

  Future<void> savePost(List<PostModel> posts) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    final encoded = posts.map((e) => e.toJson()).toList();

    await prefs.setString('posts', encoded.toString());
  }
}
