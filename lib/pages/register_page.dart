import 'package:flutter/material.dart';
import '../services/hive_service.dart';
import '../widgets/app_textfield.dart';
import '../widgets/app_button.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameC = TextEditingController();
  final passwordC = TextEditingController();

  void doRegister() async {
    if (usernameC.text.isEmpty || passwordC.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Username dan password wajib diisi")),
      );
      return;
    }

    await HiveService.register(usernameC.text, passwordC.text);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Create Your Account",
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
            AppButton(text: "Register", onTap: doRegister),
          ],
        ),
      ),
    );
  }
}
