import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/core/style/app_text_style.dart';
import 'package:news_app/features/models/article_model.dart';

class ArticleCardWidget extends StatelessWidget {
  const ArticleCardWidget({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(
          context,
        ).pushNamed(AppRoutes.articleDetailsScreen, extra: article);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 238.w,
                height: 48.h,
                child: Text(
                  article.title ?? "",
                  style: AppTextStyle.primaryText,
                ),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: 238.w,
                child: Text(
                  "${article.author} . ${article.publishedAt}",
                  style: AppTextStyle.secondText,
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl:
                  article.urlToImage ??
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZNjvNqJX1YXbFSpZfQe76Eqc-NOWnHT0wXg&s",
              height: 80.h,
              width: 112.w,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
