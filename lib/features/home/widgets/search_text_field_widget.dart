import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/routing/app_routes.dart';
import 'package:news_app/features/home/widgets/custom_text_field.dart';
import 'package:news_app/generated/locale_keys.g.dart';

class SearchTextFieldWidget extends StatefulWidget {
  const SearchTextFieldWidget({super.key});

  @override
  State<SearchTextFieldWidget> createState() => _SearchTextFieldWidgetState();
}

class _SearchTextFieldWidgetState extends State<SearchTextFieldWidget> {
  bool showSearch = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        showSearch
            ? CustomTextField(
                width: 200.w,
                hintText: LocaleKeys.search.tr(),
                onSubmitted: (value) {
                  GoRouter.of(
                    context,
                  ).pushNamed(AppRoutes.searchResultScreen, extra: value);
                },
              )
            : SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              showSearch = !showSearch;
            });
          },
          icon: Icon(Icons.search, size: 40),
        ),
      ],
    );
  }
}
