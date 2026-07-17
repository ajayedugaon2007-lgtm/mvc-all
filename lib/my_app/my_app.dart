import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../routes/app_routes_name.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
      BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
      false,

      initialRoute:
      AppRoutes.home,

      routes:
      AppPages.routes,
    );
  }
}