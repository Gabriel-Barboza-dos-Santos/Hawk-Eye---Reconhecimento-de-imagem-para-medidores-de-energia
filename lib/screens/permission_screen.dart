import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';
import 'camera_screen.dart'; 

class PermissionScreen extends StatelessWidget {
  const PermissionScreen({super.key});

  // Funcao que solicita a permissao da camera
  Future<void> _requestCameraPermission(BuildContext context) async {
    var status = await Permission.camera.request();

    if (status.isGranted) {
      if (context.mounted) { 
        // Navega para a tela da camera e remove a tela de premissao
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const CameraScreen()),
        );
      }
    } else {
      // Logica para permissao negada
      if (context.mounted) {
        if (status.isPermanentlyDenied) {
          openAppSettings();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Permissão de câmera negada permanentemente. Habilite nas configurações.')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Permissão de câmera é necessária.')),
          );
        }
        Navigator.of(context).pop(); // Volta para a Home
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Permissão da Câmera'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const Icon(
              Icons.camera_alt_outlined,
              size: 100,
              color: AppColors.primaryPurple,
            ),
            const SizedBox(height: 30),
            const Text(
              'Acesso necessário a Câmera',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryText),
            ),
            const SizedBox(height: 20),
            const Text(
              'Para uma melhor performance, o aplicativo precisa de permissão para acessar a câmera do seu dispositivo,',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 60),

            // Botao permitir acesso
            ElevatedButton(
              onPressed: () => _requestCameraPermission(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
                elevation: 5,
              ),
              child: const Text('Permitir acesso à câmera', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}