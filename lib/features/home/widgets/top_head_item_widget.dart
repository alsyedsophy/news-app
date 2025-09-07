import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:news_app/core/style/app_text_style.dart';

class TopHeadItemWidget extends StatelessWidget {
  const TopHeadItemWidget({
    super.key,
    this.url,
    required this.title,
    required this.date,
    required this.autherName,
  });
  final String? url;
  final String title;
  final String autherName;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 292.h,
      width: 366.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
              imageUrl:
                  url ??
                  "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZNjvNqJX1YXbFSpZfQe76Eqc-NOWnHT0wXg&s",
              height: 206.h,
              width: 366.w,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(
            height: 24.h,
            width: 366.w,
            child: Text(title, style: AppTextStyle.primaryText, maxLines: 2),
          ),
          SizedBox(height: 5.h),
          Text("${autherName} . ${date}", style: AppTextStyle.secondText),
        ],
      ),
    );
  }
}
