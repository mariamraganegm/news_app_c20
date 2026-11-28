import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/provider/app_config_provider.dart';
import '../../../models/articles.dart';


class ArticleCard extends StatefulWidget {
  final Articles article;
  const ArticleCard({super.key, required this.article});

  @override
  State<ArticleCard> createState() => _ArticleCardState();
}

class _ArticleCardState extends State<ArticleCard> {
  @override
  Widget build(BuildContext context) {
    var porvider=Provider.of<AppConfigProvider>(context);
    return GestureDetector(
      onTap: _showBottomSheet ,
      child: Container(
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(width: 1,color: Theme.of(context).colorScheme.onSecondary)
        ),
        child: Column(
          spacing: 12,
          children: [
            ClipRRect(
              borderRadius:  BorderRadius.circular(16),
              child: CachedNetworkImage(
                imageUrl: widget.article.urlToImage ?? "",
                placeholder:(_,_)=> Image.asset(
                  "assets/images/news_logo_${porvider.isDarkMode?"dark":"light"}.png"),
                errorWidget: (_,_,_)=>Image.asset(
                    "assets/images/news_logo_${porvider.isDarkMode?"dark":"light"}.png"),
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            Text(widget.article.title??"",style:Theme.of(context).textTheme.titleLarge ,),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 8),
              child: Row(
                children: [
                Expanded(child: Text("By: ${widget.article.author}""",style: Theme.of(context).textTheme.labelSmall,)) ,
                Text(widget.article.publishedAt??"",style: Theme.of(context).textTheme.labelSmall,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Future<void> _launchURL(String? urlString) async {
    if (urlString == null || urlString.isEmpty) return;
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  void _showBottomSheet(){
    showModalBottomSheet(backgroundColor:Colors.transparent,
        isScrollControlled: true,
        context: context,
        builder: (context){
      return Container(
        margin: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:  Theme.of(context).colorScheme.onSecondary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 10,
            crossAxisAlignment: .stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(imageUrl: widget.article.urlToImage??"",
                placeholder: (context,url)=>CircularProgressIndicator(),
                 errorWidget: (context,url,error)=>Icon(Icons.error),
                ),
              ),
              Text(widget.article.description??"",
                  style:TextStyle(color: Theme.of(context).colorScheme.surface)),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            _launchURL(widget.article.url);
          },
          style: ElevatedButton.styleFrom(
          minimumSize: Size.fromHeight(60),
            backgroundColor: Theme.of(context).colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
        ),
      ),
          child: Text(
          "View Full Article",
          style: TextStyle(
          color: Theme.of(context).colorScheme.onSecondary,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          ),),
        ),
            ],
          ),
        ),

        );
    });
  }
}
