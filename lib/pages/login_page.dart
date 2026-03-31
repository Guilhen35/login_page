import 'package:flutter/material.dart';
import 'package:login_page/components/my_textfield.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // controladores dos campos
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),

              // logo
              const Icon(Icons.lock, size: 100),

              const SizedBox(height: 50),

              // bem vindo de volta, sentimos sua falta!
              Text(
                'Bem vindo de volta, sentimos sua falta!',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 25),

              // usuario textfield
              MyTextfield(
                controller: usernameController,
                hintText: 'Nome de usuário',
                obscureText: false,
              ),

              const SizedBox(height: 10),

              // senha textfield
              MyTextfield(
                controller: passwordController,
                hintText: 'Senha',
                obscureText: true,
              ),

              const SizedBox(height: 10),

              // esqueceu a senha ?
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 25.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Esqueceu a senha ?',
                      style: TextStyle(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              // click no botão
              const SizedBox(height: 25),
              // ou continue com

              // google + apple aperte nos botões

              // nao tem conta ? Crie uma agora !
            ],
          ),
        ),
      ),
    );
  }
}
