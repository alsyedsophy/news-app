import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/style/app_text_style.dart';
import 'package:news_app/features/models/article_model.dart';

class ArticleDetailsScreen extends StatelessWidget {
  const ArticleDetailsScreen({super.key, required this.model});

  final Article model;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        child: Stack(
          children: [
            Container(
              width: 430.w,
              height: 316.h,
              child: CachedNetworkImage(
                imageUrl:
                    model.urlToImage ??
                    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZNjvNqJX1YXbFSpZfQe76Eqc-NOWnHT0wXg&s",
                width: 430.w,
                height: 316.h,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 271.h,
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24.r),
                    topRight: Radius.circular(24.r),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Text(model.title!, style: AppTextStyle.primaryText),
                        SizedBox(height: 10.h),
                        Text(
                          "${model.author} . ${model.publishedAt}",
                          style: AppTextStyle.secondText,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          model.description!,
                          style: AppTextStyle.primaryText.copyWith(
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          model.content!,
                          style: AppTextStyle.primaryText.copyWith(
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
