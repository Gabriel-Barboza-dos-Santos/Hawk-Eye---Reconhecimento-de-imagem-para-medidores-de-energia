import 'package:flutter/material.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';
import 'result_viewer_screen.dart'; 

class ProcessingScreen extends StatefulWidget {
  final String imagePath;
  const ProcessingScreen({super.key, required this.imagePath});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  String _statusMessage = 'Aguarde enquanto preparamos a visualização';

  @override
  void initState() {
    super.initState();
    _navigateToResults(); 
  }

  Future<void> _navigateToResults() async {
    await Future.delayed(const Duration(seconds: 2)); 
    
    setState(() {
      _statusMessage = 'Análise concluída. Preparando resultados...';
    });

    final List<dynamic> simulatedYoloResult = []; 
    
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ResultViewerScreen(
            imagePath: widget.imagePath,
            yoloResult: simulatedYoloResult, 
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Layout da tela de processamento
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Processing Image'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              width: 100,
              height: 100,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 100, height: 100,
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primaryPurple.withOpacity(0.2), width: 5)),
                  ),
                  const SizedBox(
                    width: 80, height: 80,
                    child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryPurple), strokeWidth: 5),
                  ),
                  const Icon(Icons.cached, color: AppColors.primaryPurple, size: 35), 
                ],
              ),
            ),
            
            const SizedBox(height: 40),

            const Text(
              'Analisando imagem',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryText),
            ),
            
            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                _statusMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}