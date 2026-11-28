import 'package:flutter/material.dart';
import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:news_app/models/news_category.dart';
import 'package:provider/provider.dart';

class HomeTap extends StatelessWidget {
  final void Function(NewsCategory)onClick;
  const HomeTap({super.key,required this.onClick});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<AppConfigProvider>(context);
    var categories = NewsCategory.getCategories(provider.isDarkMode);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SafeArea(
          child: Text(
            "Good Morning \nHere is Some News For You",
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        for (int i = 0; i < categories.length; i++)
          _buildCategoryCard(categories[i], i, context,onClick),
      ],
    );
  }

  Widget _buildCategoryCard(
      NewsCategory category,
      int index,
      BuildContext context,
      void Function(NewsCategory)onClick,
      ) {
    return Column(
      children: [
            const SizedBox(height: 10),
        InkWell(
        onTap:(){
          onClick(category);
        },
          child: Stack(
              alignment: index % 2 == 0 ? Alignment.centerRight : Alignment.centerLeft,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.asset(category.categoryImage),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: index % 2 == 0
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                          Text(
                            category.categoryName,
                            style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              color: Theme.of(context).colorScheme.surface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface.withAlpha(80),
                            borderRadius: BorderRadius.circular(100),
                          ),
                           child:  Row(
                             textDirection: index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  child: Text(
                                    "View All",
                                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: Theme.of(context).colorScheme.onSecondary,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15
                                    ),
                                  ),
                                ),
                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor:Theme.of(context).colorScheme.onPrimary,
                                  child: Icon(
                                    Icons.arrow_forward_ios,
                                    size: 14,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                    ],
                  ),
                ),
              ],
            ),),
          ],
    );
  }
}