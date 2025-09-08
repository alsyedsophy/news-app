import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/home/widgets/article_card_widget.dart';
import 'package:news_app/features/search%20result/services/search_result_services.dart';
import 'package:news_app/generated/locale_keys.g.dart';

class SearchResultScreen extends StatelessWidget {
  const SearchResultScreen({super.key, required this.query});
  final String query;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90,
        title: Text(LocaleKeys.search_result.tr()),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: SearchResultServices().getSearchResult(query: query),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (snapshot.hasData) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: ListView.separated(
                itemBuilder: (context, index) {
                  var model = snapshot.data!.articles![index];
                  return ArticleCardWidget(article: model);
                },
                separatorBuilder: (context, index) => SizedBox(height: 24.h),
                itemCount: snapshot.data!.articles!.length,
              ),
            );
          } else {
            return Center(
              child: Container(child: Text(LocaleKeys.no_result.tr())),
            );
          }
        },
      ),
    );
  }
}
