import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:news_app/core/provider/app_config_provider.dart';
import 'package:news_app/core/theme/appColors.dart';
import 'package:news_app/l10n/app_localizations.dart';
import 'package:news_app/ui/home/home_screen.dart';
import 'package:news_app/ui/splash/splash_screen.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
void main(){
  runApp(ChangeNotifierProvider
    (create: (context) => AppConfigProvider() ,
      child: MyApp()));
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<AppConfigProvider>(context);
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     localizationsDelegates: [
       AppLocalizations.delegate,
       ...GlobalMaterialLocalizations.delegates,
     ],
     supportedLocales: AppLocalizations.supportedLocales,
     themeMode: provider.themeMode,
     theme: AppTheme(LightAppColors()).theme,
     darkTheme: AppTheme(DarkAppColors()).theme,
     routes: {
       SplashScreen.routName:(_)=>SplashScreen(),
      HomeScreen.routName:(_)=>HomeScreen()
     },
     initialRoute: SplashScreen.routName,
   );
  }

}
