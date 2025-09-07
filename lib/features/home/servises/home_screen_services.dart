import 'dart:developer';

import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/dio_healper.dart';
import 'package:news_app/features/home/models/top_head_line_model.dart';

class HomeScreenServices {
  Future<TopHeadLineModel?> getTopHeadLineArticle() async {
    try {
      final response = await DioHealper.getRequest(
        endpoint: ApiEndpoints.toHeadLineEndpoint,
        query: {"apiKey": ApiEndpoints.newsApiKey, "country": "us"},
      );
      if (response.statusCode == 200) {
        TopHeadLineModel topHeadLineModel = TopHeadLineModel.fromMap(
          response.data as Map<String, dynamic>,
        );
        log(topHeadLineModel.totalResults.toString());
        return topHeadLineModel;
      } else {
        log("Failed to fetch data. Status code: ${response.statusCode}");
        return null; // إرجاع null في حالة فشل الطلب
      }
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
