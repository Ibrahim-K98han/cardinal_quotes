import 'package:cardinal_quotes/routes.dart';
import 'package:cardinal_quotes/utils/texts.dart';
import 'package:cardinal_quotes/widgets/custom_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375.0, 812.0),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      builder: (BuildContext context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: Texts.appName,
          initialRoute: Routes.splashScreen,
          onGenerateRoute: Routes.generatedRoutes,
          onUnknownRoute: (RouteSettings settings) {
            return MaterialPageRoute(
              builder:
                  (_) => Scaffold(
                    body: Text(
                      'No route defined for ${settings.name}',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
            );
          },
          theme: MyTheme.theme,
        );
      },
    );
  }
}
