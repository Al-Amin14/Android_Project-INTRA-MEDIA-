import 'dart:convert';

import 'package:intra_media/news_feed_part/model/catagory_news_model.dart';
import 'package:intra_media/news_feed_part/model/news_catagory_model.dart';
import 'package:intra_media/news_feed_part/model/news_chanals.dart';
import 'package:http/http.dart' as http;

// Pass your NewsAPI key at build/run time:
//   flutter run --dart-define=NEWS_API_KEY=your_key
const String _newsApiKey = String.fromEnvironment('NEWS_API_KEY');

class fetching_data {
  Future<My_api_data_for_fetch> fetchNewChannelHeadlineApi(
      String news_keys) async {
    String url =
        'https://newsapi.org/v2/top-headlines?sources=${news_keys}&apiKey=$_newsApiKey';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return My_api_data_for_fetch.fromJson(body);
    }
    throw Exception('Error');
  }
  Future<NewsCatagoryModel> fetchNewsCatagoryModel(
      String catagory) async {
    String url =
        'https://newsapi.org/v2/top-headlines?sources=${catagory}&apiKey=$_newsApiKey';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return NewsCatagoryModel.fromJson(body);
    }
    throw Exception('Error');
  }
  Future<CatagoryNewsModel> fetchNewsCatagory_of_individual_Model(
      String catagory) async {
    String url =
        'https://newsapi.org/v2/everything?q=${catagory}&apiKey=$_newsApiKey';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      return CatagoryNewsModel.fromJson(body);
    }
    throw Exception('Error');
  }
}
