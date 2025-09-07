import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/style/app_text_style.dart';

class ArticleCardWidget extends StatelessWidget {
  const ArticleCardWidget({
    super.key,
    this.url,
    required this.title,
    required this.autherName,
    required this.date,
    this.onTap,
  });
  final String? url;
  final String title;
  final String autherName;
  final String date;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 238.w,
                height: 48.h,
                child: Text(title, style: AppTextStyle.primaryText),
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: 238.w,
                child: Text(
                  "${autherName} . ${date}",
                  style: AppTextStyle.secondText,
                ),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl:
                  url ??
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
