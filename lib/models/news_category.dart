
class NewsCategory {
String categoryName;
String categoryImage;
String categoryId;

NewsCategory({
required this.categoryName,
required this.categoryImage,
required this.categoryId,
});

static List<NewsCategory> getCategories(bool isDarkMode) {
final folder = isDarkMode ? 'dark' : 'light';

return [

NewsCategory(
categoryId: 'general',
categoryName: 'General',
categoryImage: 'assets/images/$folder/general.png',
),
  NewsCategory(
    categoryId: 'business',
    categoryName: 'Business',
    categoryImage: 'assets/images/$folder/busniess.png',
  ),
  NewsCategory(
    categoryId: 'sports',
    categoryName: 'Sports',
    categoryImage: 'assets/images/$folder/sport.png',
  ),
  NewsCategory(
    categoryId: 'technology',
    categoryName: 'Technology',
    categoryImage: 'assets/images/$folder/technology.png',
  ),
  NewsCategory(
    categoryId: 'entertainment',
    categoryName: 'Entertainment',
    categoryImage: 'assets/images/$folder/entertainment.png',
  ),
NewsCategory(
categoryId: 'health',
categoryName: 'Health',
categoryImage: 'assets/images/$folder/helth.png',
),
NewsCategory(
categoryId: 'science',
categoryName: 'Science',
categoryImage: 'assets/images/$folder/science.png',
),
];
}
}
