import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/articleModel.dart';
import '../models/blogModel.dart';
import '../models/reportModel.dart';

class ApiController {
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  // Fetch Articles (News)
  Future<List<ArticleModel>> fetchArticles() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/articles/'));
      
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        List<dynamic> results = jsonResponse['results'];
        return results.map((json) => ArticleModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load articles');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Fetch Article Detail by ID
  Future<ArticleModel> fetchArticleDetail(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/articles/$id/'));
      
      if (response.statusCode == 200) {
        return ArticleModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load article detail');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Fetch Blogs
  Future<List<BlogModel>> fetchBlogs() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/blogs/'));
      
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        List<dynamic> results = jsonResponse['results'];
        return results.map((json) => BlogModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load blogs');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Fetch Blog Detail by ID
  Future<BlogModel> fetchBlogDetail(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/blogs/$id/'));
      
      if (response.statusCode == 200) {
        return BlogModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load blog detail');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Fetch Reports
  Future<List<ReportModel>> fetchReports() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/reports/'));
      
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        List<dynamic> results = jsonResponse['results'];
        return results.map((json) => ReportModel.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load reports');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Fetch Report Detail by ID
  Future<ReportModel> fetchReportDetail(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/reports/$id/'));
      
      if (response.statusCode == 200) {
        return ReportModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load report detail');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}