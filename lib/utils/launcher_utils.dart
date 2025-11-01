import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart'; 

Future<void> launchNormaUrl(BuildContext context, String url) async {
  final uri = Uri.parse(url);
  
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.platformDefault);
  } else {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir a norma. Link inválido.'), backgroundColor: Colors.red),
      );
    }
  }
}