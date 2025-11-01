import 'package:flutter/material.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';
import 'home_screen.dart'; 


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Função para mostrar o erro (o popup de Falha no Login)
  void _showErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          contentPadding: EdgeInsets.zero,
          
          content: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15.0),
              border: Border.all(color: Colors.red.shade200, width: 2), 
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Icone e titulo
                Row(
                  children: [
                    Icon(Icons.error_outline, color: Colors.red, size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Falha no Login',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                // Mensagem de erro
                Text(
                  'O e-mail ou a senha informada está incorreta. Por favor, verifique as informações e tente novamente.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          
          // Botão ok para fechar
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); 
              },
              child: const Text('Tentar Novamente', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _handleLogin() {
    // Validação: Sucesso se e-mail for 'adm' e senha for '123'
    if (_emailController.text == 'adm' && _passwordController.text == '123') {
      print('Log In Sucesso! Tentando Navegar...');
      
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const HomeScreen()), 
          (Route<dynamic> route) => false, 
        );
      });
      
    } else {
      print('Log In Falha! Mostrando alerta...');
      _showErrorDialog(context); // Chama a função do alerta de erro
    }
  }

  // Limpa os controllers quando o widget é descartado
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: <Widget>[
            _buildLogo(),
            
            const SizedBox(height: 32.0),
            
            const Text(
              'Bem-vindo',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryText,
              ),
            ),
            
            const SizedBox(height: 8.0),

            const Text(
              'Faça o Login para iniciar',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            
            const SizedBox(height: 40.0),

            _buildInputField(
              hint: 'concessionaria@gmail.com',
              icon: Icons.email_outlined,
              controller: _emailController, 
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 16.0),

            _buildInputField(
              hint: 'Senha',
              icon: Icons.lock_outline,
              controller: _passwordController, 
              isPassword: true,
            ),
            
            const SizedBox(height: 32.0),

            _buildLoginButton(),
            
            const SizedBox(height: 16.0),

            _buildForgotPasswordLink(),

            const SizedBox(height: 80.0),

            _buildRegisterLink(),
          ],
        ),
      ),
    );
  }

  // Widget para a Logo
Widget _buildLogo() {
    const logoImagePath = 'assets/img/hawklogo.png'; 

    return Column(
      children: [
        Image.asset(
          logoImagePath, 
          height: 120,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.error_outline, size: 120, color: Colors.red);
          },
        ),
      ],
    );
  }

  Widget _buildInputField({
    required String hint, 
    required IconData icon, 
    TextEditingController? controller, 
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10), 
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller, 
        keyboardType: keyboardType,
        obscureText: isPassword, 
        style: const TextStyle(fontSize: 16),
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: Colors.grey),
          border: InputBorder.none, 
          contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 10.0),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return ElevatedButton(
      onPressed: _handleLogin, 
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryPurple, 
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 5, 
      ),
      child: const Text(
        'Login',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildForgotPasswordLink() {
    return TextButton(
      onPressed: () {
        print('Esqueceu a senha?');
      },
      child: const Text(
        'Esqueceu sua senha?',
        style: TextStyle(
          color: AppColors.secondaryBlue, 
          fontSize: 16,
        ),
      ),
    );
  }
  
  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Text(
          'Não tem uma conta?',
          style: TextStyle(
            color: AppColors.primaryText,
            fontSize: 15,
          ),
        ),
        TextButton(
          onPressed: () {
            print('Criar conta!');
          },
          child: const Text(
            'Criar conta',
            style: TextStyle(
              color: AppColors.secondaryBlue,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}