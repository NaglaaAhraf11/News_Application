import 'package:dio/dio.dart';
import 'package:newsapp/models/article_model.dart';

class NewsServices {
  final Dio dio;

  NewsServices(this.dio);

  Future<List<ArticleModel>> getCategoryNews(String category) async {
    Response response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&category=general&apiKey=f64155af06dd476bb6c8508415f63904',
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];

    List<ArticleModel> articleList = [];
    for (var article in articles) {
      articleList.add(
        ArticleModel(
          image: article['urlToImage'],
          title: article['title'],
          subtitle: article['description'],
        ),
      );
    }

    return articleList;
  }

  Future<List<ArticleModel>> getNews() async {
    Response response = await dio.get(
      'https://newsapi.org/v2/everything?q=bitcoin&apiKey=f64155af06dd476bb6c8508415f63904',
    );

    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];

    List<ArticleModel> articleList = [];
    for (var article in articles) {
      articleList.add(
        ArticleModel(
          image: article['urlToImage'],
          title: article['title'],
          subtitle: article['description'],
        ),
      );
    }

    return articleList;
  }
}
