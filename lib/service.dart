import 'package:dio/dio.dart';
import 'package:placeholder_app/model.dart';

class PostService {
  final Dio client;

  PostService(this.client);

  Future<Result<List<Post>>> get(int page) async {
    try {
      final response = await client.get(
        'posts',
        queryParameters: {'_page': page},
      );
      final data = List<Map<String, dynamic>>.from(response.data);
      return Result.success(data.map((e) => Post.fromJson(e)).toList());
    } catch (e) {
      return Result.failure(e);
    }
  }
}
