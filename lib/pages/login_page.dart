import 'package:flutter/material.dart';
import '../widgets/app_textfield.dart';
import '../widgets/app_button.dart';
import '../services/hive_service.dart';
import '../services/session_service.dart';
import '../app_colors.dart';
import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();

  void doLogin() async {
    if (HiveService.login(usernameC.text, passwordC.text)) {
      await SessionService.saveSession(usernameC.text);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Username atau password salah")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.restaurant_menu,
                size: 80, color: AppColors.primary),
            const SizedBox(height: 16),
            const Text(
              "Welcome to MyMeal",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),
            AppTextField(controller: usernameC, hint: "Username"),
            const SizedBox(height: 16),
            AppTextField(
              controller: passwordC,
              hint: "Password",
              isPassword: true,
            ),
            const SizedBox(height: 24),
            AppButton(text: "Login", onTap: doLogin),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterPage()),
                );
              },
              child: const Text("Belum punya akun? Register"),
            ),
          ],
        ),
      ),
    );
  }
}
