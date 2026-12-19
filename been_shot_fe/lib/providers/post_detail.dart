import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../models/posts.dart';
import '../services/posts.dart';

part 'post_detail.g.dart';

@riverpod
Future<Post> postDetail(Ref ref, int id) async {
  final postService = PostsService();
  return postService.getPost(id);
}