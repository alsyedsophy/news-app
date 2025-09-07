import 'package:news_app/features/home/models/source_model.dart';

class Article {
  final Source source;
  final String? author;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final String? publishedAt;
  final String? content;

  Article({
    required this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Article.fromMap(Map<String, dynamic> data) {
    return Article(
      source: Source.fromMap(data['source'] ?? {}),
      author: data["author"],
      title: data["title"],
      description: data["description"],
      url: data["url"],
      urlToImage: data["urlToImage"],
      publishedAt: data['publishedAt'],
      content: data["content"],
    );
  }

  Map<String, dynamic> tpMap() {
    return {
      "source": source.toMap(),
      "author": author,
      "title": title,
      "description": description,
      "url": url,
      "urlToImage": urlToImage,
      "publishedAt": publishedAt,
      "content": content,
    };
  }
}
