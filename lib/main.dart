import 'package:flutter/material.dart';
import 'app/router/app_routes.dart';

void main() {
  runApp(const OrganisationApp());
}

class OrganisationApp extends StatelessWidget {
  const OrganisationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: ThemeData(useMaterial3: false),
      routerConfig: AppRouter.router,
    );
  }
}