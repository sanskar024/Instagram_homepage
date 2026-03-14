import 'dart:async';
import '../models/post_model.dart';

class PostRepository {

  Future<List<Post>> fetchPosts(int page) async {

    await Future.delayed(const Duration(milliseconds: 1500));

    return List.generate(10, (index) {

      return Post(
        username: "user_${page}_$index",
        location: "Tokyo, Japan",
        caption: "Amazing place 🔥",
        profileImage: "https://i.pravatar.cc/150?img=${index+1}",
        images: [
          "https://picsum.photos/500/700?random=${index+1}",
          "https://picsum.photos/500/700?random=${index+11}",
          "https://picsum.photos/500/700?random=${index+21}",
        ],
      );

    });

  }
}