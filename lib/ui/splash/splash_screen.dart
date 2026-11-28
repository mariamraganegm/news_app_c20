import 'package:flutter/material.dart';
import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:news_app/ui/home/home_screen.dart';
import 'package:provider/provider.dart';

import '../../core/utils/context_extension.dart';
class SplashScreen extends StatefulWidget{
  static const String routName="splash_screen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushReplacementNamed(context, HomeScreen.routName);
    });
  }
  @override
  Widget build(BuildContext context) {
    var porvider=Provider.of<AppConfigProvider>(context);
    return SafeArea(
      child: Scaffold(
        body: Column(
              children: [
                   Expanded(child: Image.asset("assets/images/news_logo_${porvider.isDarkMode?"dark":"light"}.png"),),
                    Image.asset("assets/images/news_branding _${porvider.isDarkMode?"dark":"light"}.png",width: context.width * 0.6,),
              ],
            ),

      ),
    );
  }
}