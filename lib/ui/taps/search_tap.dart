import 'dart:async';
import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/articles.dart';
import 'package:news_app/ui/home/widgets/article_card.dart';

class SearchTap extends StatefulWidget {
  const SearchTap({super.key});

  @override
  State<SearchTap> createState() => _SearchTapState();
}

class _SearchTapState extends State<SearchTap> {
  List<Articles> searchResults = [];
  bool isLoading = false;
  Timer? _debounce;
  final apiManager = ApiManager();

  void onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) {
      _debounce!.cancel();
    }
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      if (query.isEmpty) {
        setState(() => searchResults = []);
        return;
      }
      setState(() => isLoading = true);
      try {
        final response = await apiManager.getSearch(query: query);
        if (!mounted) return;
        setState(() => searchResults = response.articles ?? []);
      } catch (e) {
        debugPrint("Search error: $e");
      } finally {
        if (mounted) setState(() => isLoading = false);
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: "Search",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          if (isLoading) const LinearProgressIndicator(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.separated(
                separatorBuilder: (_, __) =>
                const Padding(padding: EdgeInsets.symmetric(vertical: 8)),
                itemCount: searchResults.length,
                itemBuilder: (context, index) =>
                    ArticleCard(article: searchResults[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}