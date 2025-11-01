import 'home_screen.dart'; 
import 'package:flutter/material.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';


class ComponentDisplay {
  final String name;
  final double confidence;
  final bool isConforme;

  ComponentDisplay({required this.name, required this.confidence, this.isConforme = true});
}


class ResultViewerScreen extends StatefulWidget {
  final String imagePath;
  final List<dynamic>? yoloResult; 

  const ResultViewerScreen({
    super.key, 
    required this.imagePath, 
    this.yoloResult,
  });

  @override
  State<ResultViewerScreen> createState() => _ResultViewerScreenState();
}

class _ResultViewerScreenState extends State<ResultViewerScreen> {
  final List<ComponentDisplay> _simulatedResults = [
    ComponentDisplay(name: 'Medidor de Energia', confidence: 0.98),
    ComponentDisplay(name: 'Disjuntores', confidence: 0.92),
    ComponentDisplay(name: 'Cabeamento 10mm', confidence: 0.85, isConforme: false), 
    ComponentDisplay(name: 'Aterramento', confidence: 0.95),
    ComponentDisplay(name: 'Barramentos', confidence: 0.89, isConforme: false),
    ComponentDisplay(name: 'Curvas tubulação', confidence: 0.92),
    ComponentDisplay(name: 'Altura Medidor', confidence: 0.92),
  ];

  @override
  Widget build(BuildContext context) {
    bool isConformeGeral = _simulatedResults.every((r) => r.confidence >= 0.90); 
    
    Color statusColor = isConformeGeral ? Colors.green.shade700 : Colors.red.shade700;
    String statusTitle = isConformeGeral ? "Instalação dentro do padrão!" : "Não está dentro do padrão.";
    String statusSubtitle = isConformeGeral 
        ? 'Foram detectados os componentes requeridos dentro das normas.' 
        : 'Alguns componentes não atingiram o índice de conformidade. Verifique!';


    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Resultado'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Icon(
              isConformeGeral ? Icons.check_circle_outline : Icons.cancel_outlined,
              size: 80,
              color: statusColor,
            ),
            const SizedBox(height: 10),
            Text(
              statusTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              statusSubtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            
            const SizedBox(height: 40),

            const Text(
              'Componentes detectados',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            ..._buildResultList(_simulatedResults),
            
            const SizedBox(height: 40),

            ElevatedButton.icon(
              onPressed: () {
                print('Agendar Vistoria Clicado!');
              },
              icon: const Icon(Icons.calendar_month, color: Colors.white),
              label: const Text('Agendar Vistoria'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),

            const SizedBox(height: 40),

            const Text(
              'Comparações e Referência:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/img/disjuntor_ref.png', 
                    height: 150,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.image, size: 150, color: Colors.grey);
                    },
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Reference Standard',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            
            ElevatedButton(
              onPressed: () {
                
                Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryPurple,
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                textStyle: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 0, 0, 0)),
              ),
              child: const Text('Voltar'),
            ),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  List<Widget> _buildResultList(List<ComponentDisplay> results) {
    return results.map((item) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item.name,
              style: const TextStyle(fontSize: 16, color: AppColors.primaryText),
            ),
            Text(
              '${(item.confidence * 100).toStringAsFixed(0)}%',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: item.isConforme ? AppColors.primaryPurple : Colors.red,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  // Widget para simular o BottomNavigationBar da Home
  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomNavigationBar(
        currentIndex: 0, 
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt_outlined), label: 'Inspecionar'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Histórico'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Configurações'),
        ],
        onTap: (index) {
          if (index == 0) {
             Navigator.of(context).popUntil((route) => route.isFirst); 
          }
        },
      );
  }
}