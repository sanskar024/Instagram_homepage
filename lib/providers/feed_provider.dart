import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../repository/post_repository.dart';

class FeedProvider extends ChangeNotifier {

  final PostRepository repo = PostRepository();

  List<Post> posts = [];

  int page = 1;

  bool loading = true;

  bool fetchingMore = false;

  Future<void> loadPosts() async {

    if(fetchingMore) return;

    fetchingMore = true;

    final newPosts = await repo.fetchPosts(page);

    posts.addAll(newPosts);

    page++;

    loading = false;

    fetchingMore = false;

    notifyListeners();
  }

}