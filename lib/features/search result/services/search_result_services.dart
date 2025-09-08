import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/core/networking/api_endpoints.dart';
import 'package:news_app/core/networking/dio_healper.dart';
import 'package:news_app/features/models/top_head_line_model.dart';

class SearchResultServices {
  Future<TopHeadLineModel?> getSearchResult({required String query}) async {
    try {
      Response response = await DioHealper.getRequest(
        endpoint: ApiEndpoints.searchEndpoint,
        query: {"apiKey": ApiEndpoints.newsApiKey, "q": query},
      );
      if (response.statusCode == 200) {
        TopHeadLineModel topHeadLineModel = TopHeadLineModel.fromMap(
          response.data as Map<String, dynamic>,
        );
        log(topHeadLineModel.totalResults.toString());
        return topHeadLineModel;
      }
      return null;
    } catch (e) {
      log(e.toString());
      return Future.error(e.toString());
    }
  }
}
