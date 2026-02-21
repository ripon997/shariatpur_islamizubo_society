import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../models/blog_model.dart';

class BlogRepository {
  final ApiClient apiClient;

  BlogRepository({required this.apiClient});

  Future<List<BlogModel>> getAllBlogs() async {
    try {
      final response = await apiClient.get(
        ApiEndpoints.baseUrl + ApiEndpoints.allBlog,
      );

      // Debug: Print the response to console to see what API actually returns
      // print("API Response: $response");

      List<dynamic> list = [];

      // 1. If response is directly a List
      if (response is List) {
        list = response;
      }
      // 2. If response is a Map (JSON Object)
      else if (response is Map<String, dynamic>) {
        if (response.containsKey('data') && response['data'] is List) {
          // Standard pagination or wrapper
          list = response['data'];
        } else if (response.containsKey('blog') && response['blog'] is List) {
          // Specific case for your API naming convention
          list = response['blog'];
        } else if (response.containsKey('blogs') && response['blogs'] is List) {
          list = response['blogs'];
        } else {
          // Fallback: Check nested 'data' inside 'data'
          if (response['data'] is Map && response['data']['data'] is List) {
            list = response['data']['data'];
          }
        }
      }

      if (list.isEmpty && response is Map && !response.containsKey('status')) {
        // If we couldn't find a list, but didn't error out, return empty
        // or throw specific error based on your needs
      }

      return list
          .map((json) => BlogModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Repository Error: $e');
    }
  }
}