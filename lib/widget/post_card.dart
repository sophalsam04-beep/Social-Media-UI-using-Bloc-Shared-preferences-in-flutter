import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:self_learning1/bloc/post_bloc.dart';
import 'package:self_learning1/bloc/post_event.dart';
import 'package:self_learning1/bloc/post_state.dart';
import 'package:equatable/equatable.dart';
import 'package:self_learning1/repository/post_repository.dart';
import 'package:self_learning1/models/post_model.dart';
import 'package:self_learning1/screen/home_screen.dart';
import 'package:self_learning1/widget/post_card.dart';

class PostCard extends StatefulWidget {
  const PostCard({super.key});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  void initState() {
    super.initState();

    context.read<PostBloc>().add(LoadPosts());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Facebook Clone",
          style: TextStyle(fontSize: 26, color: Colors.black),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<PostBloc>().add(
            AddPosts(
              PostModel(
                name: "Sam Sophal",
                profileImage:
                    "https://i.pinimg.com/736x/62/75/d8/6275d84f47221e408d546f54952c3e69.jpg",
                postImage:
                    "https://i.pinimg.com/736x/ef/0c/2d/ef0c2d755bb78831af68eb59ab2e3dc2.jpg",
                caption: "Welcome to Flutter!",
              ),
            ),
          );
        },
        child: Icon(Icons.add_business_rounded),
      ),

      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PostLoaded) {
            return ListView.builder(
              itemCount: state.post.length,
              itemBuilder: (context, index) {
                final post = state.post[index];

                return Card(
                  margin: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            post.profileImage,
                            webHtmlElementStrategy:
                                WebHtmlElementStrategy.fallback,
                          ),
                        ),

                        title: Text(post.name),
                        subtitle: Text(post.caption),
                      ),

                      Image.network(post.postImage),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(post.caption),
                      ),
                    ],
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
