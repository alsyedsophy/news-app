import 'package:news_app/features/home/models/article_model.dart';

class TopHeadLineModel {
  final String status;
  final int totalResults;
  final List<Article>? articles;

  TopHeadLineModel({
    required this.status,
    required this.totalResults,
    this.articles,
  });

  factory TopHeadLineModel.fromMap(Map<String, dynamic> data) {
    return TopHeadLineModel(
      status: data["status"] as String,
      totalResults: data["totalResults"] as int,
      articles: data["articles"] != null
          ? (data["articles"] as List<dynamic>)
                .map((item) => Article.fromMap(item as Map<String, dynamic>))
                .toList()
          : [], // تحويل القائمة إلى List<Article>
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "status": status,
      "totalResults": totalResults,
      "articles": articles?.map((article) => article.tpMap()).toList(),
    };
  }
}
