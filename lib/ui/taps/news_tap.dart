import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/articles.dart' hide Source;
import 'package:news_app/models/news_category.dart';
import 'package:news_app/models/sources_response.dart' ;
import 'package:news_app/ui/home/widgets/article_card.dart';

class NewsTap extends StatelessWidget {
  final NewsCategory category;

  NewsTap({super.key, required this.category});

  final ApiManager apiManager = ApiManager();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<SourcesResponse>(
      future: apiManager.getSources(category.categoryId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        } else if (snapshot.hasError) {
          return Center(
            child: Text(snapshot.error.toString()),
          );
        } else {
          if (snapshot.data?.message != null) {
            return Center(
              child: Text(snapshot.data!.message!),
            );
          } else {
            var sources = snapshot.data?.source ?? [];

            if (sources.isEmpty) {
              return const Center(
                child: Text("No Sources Available"),
              );
            }

            return NewsLayout(sources);
          }
        }
      },
    );
  }
}

class NewsLayout extends StatefulWidget {
  final List<Source> sources;

  const NewsLayout(this.sources, {super.key});

  @override
  State<NewsLayout> createState() => _NewsLayoutState();
}

class _NewsLayoutState extends State<NewsLayout> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DefaultTabController(
          length: widget.sources.length,
          child: TabBar(
            tabAlignment: TabAlignment.start,
            isScrollable: true,
            dividerHeight: 0,
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            tabs: widget.sources
                .map(
                  (e) => Padding(
                padding: const EdgeInsets.all(10),
                child: Text(
                  e.name ?? "",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            )
                .toList(),
          ),
        ),
        Expanded(
          child: FutureBuilder<ArticleResponse>(
            future: ApiManager().getArticles(widget.sources[selectedIndex].id ?? ""),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Text(snapshot.error.toString()),
                );
              } else {
                if (snapshot.data?.message != null) {
                  return Center(
                    child: Text(snapshot.data!.message!),
                  );
                } else {
                  var articles = snapshot.data?.articles ?? [];
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: ListView.separated(
                      separatorBuilder: (_,_)=>Padding(padding: EdgeInsets.symmetric(vertical: 8)),
                      itemCount: articles.length,
                      itemBuilder: (context, index) => ArticleCard(article: articles[index]),
                    ),
                  );
                }
              }
            },
          ),
        ),
      ],
    );
  }
}