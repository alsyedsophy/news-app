import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:news_app/core/style/app_colors.dart';
import 'package:news_app/features/home/servises/home_screen_services.dart';
import 'package:news_app/features/home/widgets/article_card_widget.dart';
import 'package:news_app/features/home/widgets/custom_category_item.dart';
import 'package:news_app/features/home/widgets/top_head_item_widget.dart';
import 'package:news_app/generated/locale_keys.g.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // @override
  // void initState() {
  //   HomeScreenServices().getTopHeadLineArticle();
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 90.h,
        backgroundColor: AppColors.appbarColor,
        title: Text(
          LocaleKeys.explorer.tr(),
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search, size: 40)),
          SizedBox(width: 10.w),
        ],
      ),
      body: FutureBuilder(
        future: HomeScreenServices().getTopHeadLineArticle(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          if (snapshot.hasData) {
            if (snapshot.data!.totalResults == 0) {
              return Center(child: Text(LocaleKeys.no_result.tr()));
            }

            return Column(
              children: [
                SizedBox(height: 16.h),
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 32.w),
                  child: SizedBox(
                    height: 40.h,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      physics: BouncingScrollPhysics(),
                      children: [
                        CustomCategoryItem(
                          title: LocaleKeys.travel.tr(),
                          onTap: () {},
                        ),
                        CustomCategoryItem(title: LocaleKeys.technology.tr()),
                        CustomCategoryItem(title: LocaleKeys.business.tr()),
                        CustomCategoryItem(
                          title: LocaleKeys.entertailment.tr(),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 32.w,
                      vertical: 25.h,
                    ),
                    child: Column(
                      children: [
                        TopHeadItemWidget(
                          url: snapshot.data!.articles![0].urlToImage,
                          title: snapshot.data!.articles![0].title ?? "",
                          autherName: snapshot.data!.articles![0].author ?? "",
                          date: snapshot.data!.articles![0].publishedAt ?? "",
                        ),
                        Expanded(
                          child: ListView.separated(
                            physics: BouncingScrollPhysics(),
                            separatorBuilder: (context, index) =>
                                SizedBox(height: 24.h),
                            itemCount: snapshot.data!.articles!.length,
                            itemBuilder: (context, index) {
                              var model = snapshot.data!.articles![index];
                              return ArticleCardWidget(
                                url: model.urlToImage,
                                title: model.title ?? "",
                                autherName: model.author ?? "",
                                date: model!.publishedAt ?? "",
                                onTap: () {},
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return Center(child: Text("Somrthing error"));
        },
      ),
    );
  }
}
