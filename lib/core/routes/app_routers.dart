import 'package:news_app/Pages/home_page/home_page.dart';
import 'page_route_name.dart';
import 'package:flutter/material.dart';

abstract class AppRouters {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
      switch (settings.name) {
        case PageRouteName.home:
          return MaterialPageRoute(builder: (context) => HomePage());
      }

  }
}
