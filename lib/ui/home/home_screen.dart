
import 'package:flutter/material.dart';
import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:news_app/models/news_category.dart';
import 'package:news_app/ui/taps/home_tap.dart';
import 'package:news_app/ui/taps/news_tap.dart';
import 'package:news_app/ui/taps/search_tap.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget{
  static const String routName='home_screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  NewsCategory? selectedCategory;
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AppConfigProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(selectedCategory==null?"Home":selectedCategory!.categoryName),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>SearchTap()),
            );
          }, icon:Icon(Icons.search)),
        ],
      ),
      drawer: _drawer(provider),
      body:selectedCategory==null?HomeTap(onClick:changeCategory,):NewsTap(category: selectedCategory!),
    );
  }
  void changeCategory(NewsCategory category) {
    selectedCategory = category;
    setState(() {

    });
  }
  Widget _drawer(AppConfigProvider provider){
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.center,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                ),
                height: 200,
                child: Text(
                  "News App",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: (){
                  selectedCategory = null;
                  setState(() {});
                  Navigator.pop(context);
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(
                        Icons.home,
                        size: 32,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "Go to home",
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 20, indent: 16, endIndent: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Theme",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: DropdownButton<ThemeMode>(
                        items: [
                          DropdownMenuItem(
                            value: ThemeMode.system,
                            child: Text("System Default"),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.light,
                            child: Text("Light"),
                          ),
                          DropdownMenuItem(
                            value: ThemeMode.dark,
                            child: Text("Dark"),
                          ),
                        ],
                        isExpanded: true,
                        borderRadius: BorderRadius.circular(16),
                        underline: const SizedBox(),
                        value: provider.themeMode,
                        onChanged: (ThemeMode? mode) {
                          if (mode != null) {
                            provider.changeTheme(mode);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Language",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: DropdownButton<String>(
                        items: [
                          DropdownMenuItem(
                            value: "en",
                            child: Text("English"),
                          ),
                        ],
                        isExpanded: true,
                        borderRadius: BorderRadius.circular(16),
                        underline: const SizedBox(),
                        value: "en",
                        onChanged: (String? mode) {
                        },
                      ),
                    ),
                  ],
                ),
              ),
        ],
          ),
        ),
      ),
    );
  }
}