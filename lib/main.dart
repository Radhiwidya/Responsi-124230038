import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'services/hive_service.dart';
import 'services/session_service.dart';
import 'pages/login_page.dart';
import 'pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await HiveService.init();

  final username = await SessionService.getSession();

  runApp(MyApp(initialUsername: username));
}

class MyApp extends StatelessWidget {
  final String? initialUsername;

  const MyApp({super.key, this.initialUsername});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyMeal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: initialUsername != null ? const HomePage() : const LoginPage(),
    );
  }
}
