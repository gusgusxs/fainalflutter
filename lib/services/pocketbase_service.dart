import 'package:pocketbase/pocketbase.dart';
import '../models/post_model.dart';

class PocketBaseService {
  final pb = PocketBase('http://127.0.0.1:8090');

  Future<List<Post>> getPosts() async {
    final records = await pb.collection('post').getFullList();
    return records.map((r) => Post.fromJson(r.toJson())).toList();
  }

  Future<void> updatePost(String id, Map<String, dynamic> data) async {
    await pb.collection('post').update(id, body: data);
  }

  Future<void> addPost(Map<String, dynamic> data) async {
    await pb.collection('post').create(body: data);
  }

  Future<void> deletePost(String id) async {
    await pb.collection('post').delete(id);
  }
}
