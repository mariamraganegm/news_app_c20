import 'dart:async';
import 'package:dio/dio.dart';
import 'package:news_app/models/articles.dart';
import 'package:news_app/models/sources_response.dart';

class ApiManager {
  final Dio dio = Dio();
  final String baseUrl = "https://newsapi.org";

  ApiManager() {
    dio.options = BaseOptions(
      baseUrl: baseUrl,
      receiveTimeout: const Duration(seconds: 180),
      connectTimeout: const Duration(seconds: 180),
    );
  }

  Future<SourcesResponse> getSources(String category) async {
    Response response = await dio.get(
      "/v2/top-headlines/sources",
      queryParameters: {
        "apiKey": "da8979c0f2ee4cbfb89cda25f92fef37",
        "category": category,
      },
    );
    return SourcesResponse.fromJson(response.data);
  }
  Future<ArticleResponse> getArticles(String source) async {
    Response response = await dio.get(
      "/v2/top-headlines",
      queryParameters: {
        "apiKey": "da8979c0f2ee4cbfb89cda25f92fef37",
        "sources": source,
      },
    );
    return ArticleResponse.fromJson(response.data);
  }
  Future<ArticleResponse>getSearch({required String query})async{
    final response=await dio.get(
        "/v2/top-headlines",
      queryParameters:{
        "apiKey": "da8979c0f2ee4cbfb89cda25f92fef37",
        "q":query,
        }
    );
    return ArticleResponse.fromJson(response.data);
  }

}


