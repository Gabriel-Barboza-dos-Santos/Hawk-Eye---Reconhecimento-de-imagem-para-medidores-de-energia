import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; 
import 'utils/app_colors.dart'; 

void main() {
  runApp(const TCCApp());
}

class TCCApp extends StatelessWidget {
  const TCCApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Verificação de Medidores - TCC',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primaryColor: AppColors.primaryPurple, 

        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.deepPurple, 
          accentColor: AppColors.secondaryBlue, 
          brightness: Brightness.light, 
        ),
        fontFamily: 'Roboto', 
      ),
      

      home: Builder(
        builder: (context) {
          return const LoginScreen();
        }
      ),
    );
  }
}