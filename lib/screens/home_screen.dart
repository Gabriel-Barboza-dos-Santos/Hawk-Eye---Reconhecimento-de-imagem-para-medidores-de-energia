import 'package:flutter/material.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';
import 'package:tcc_medidor_energia/utils/launcher_utils.dart';
import 'permission_screen.dart'; 
import 'settings_screen.dart'; 


class NbrItem {
  final String title;
  final String description;
  final IconData icon;
  final String url;

  NbrItem({required this.title, required this.description, required this.icon, required this.url});
}


final List<NbrItem> nbrItems = [
  NbrItem(
    title: 'NBR 5410',
    description: 'Instalações Elétricas de Baixa Tensão',
    icon: Icons.assignment_outlined,
    url: 'https://docente.ifrn.edu.br/jeangaldino/disciplinas/2015.1/instalacoes-eletricas/nbr-5410', // Link de simulação
  ),
  NbrItem(
    title: 'NBR 14519',
    description: 'Medidores eletrônicos de energia elétrica — especifica os requisitos aplicáveis a...',
    icon: Icons.assignment_outlined,
    url: 'https://pt.wikipedia.org/wiki/Associa%C3%A7%C3%A3o_Brasileira_de_Normas_T%C3%A9cnicas', // Link de simulação
  ),
  NbrItem(
    title: 'NBR 14521',
    description: 'Aceitação de lotes de medidores eletrônicos de energia elétrica — procedimento de...',
    icon: Icons.assignment_outlined,
    url: 'https://pt.wikipedia.org/wiki/Associa%C3%A7%C3%A3o_Brasileira_de_Normas_T%C3%A9cnicas',
  ),
  NbrItem(
    title: 'NBR 8377',
    description: 'Medidor de energia ativa — especifica condições mínimas exigíveis para...',
    icon: Icons.assignment_outlined,
    url: 'https://pt.wikipedia.org/wiki/Associa%C3%A7%C3%A3o_Brasileira_de_Normas_T%C3%A9cnicas',
  ),
];


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; 

  final List<Widget> _screens = [
    const ContentScreen(), 
    const Center(child: Text('Tela Início')), 
    const Center(child: Text('Histórico')), 
    const SettingsScreen(), 
  ];

  // Função centralizada para iniciar a tela de permissão
  void _startInspection(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const PermissionScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      
      body: _screens[_currentIndex], 

      floatingActionButton: FloatingActionButton(
        onPressed: () => _startInspection(context),
        backgroundColor: AppColors.primaryPurple,
        shape: const CircleBorder(),
        elevation: 6, 
        child: const Icon(Icons.camera_alt, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Inspecionar'),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: 'Histórico'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Configurações'),
        ],
        onTap: (index) {
          if (index == 1) { 
            _startInspection(context); 
          } else {
            setState(() {
              _currentIndex = index;
            });
          }
        },
      ),
    );
  }
}

class ContentScreen extends StatelessWidget {
  const ContentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        _buildCustomAppBar(),
        SliverList(
          delegate: SliverChildListDelegate(
            [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bem vindo, Gabriel Barboza!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryText)),
                    const SizedBox(height: 8),
                    const Text('Está é a maneira mais fácil de validar os padrões de sua instalação elétrica. Descubra aqui os padrões corretos ou explore nossa galeria de amostras.', style: TextStyle(fontSize: 14, color: Colors.grey)),
                    const SizedBox(height: 20),
                    _buildSegmentedButtons(),
                    const SizedBox(height: 20),

                    ...nbrItems.map((item) => _buildNbrCard(context, item)).toList(),
                    
                    const SizedBox(height: 80), 
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNbrCard(BuildContext context, NbrItem item) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(item.icon, color: AppColors.primaryPurple),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primaryText)),
                      // Botão Verificar
                      SizedBox(
                        height: 28, 
                        child: OutlinedButton(
                          onPressed: () {
                            launchNormaUrl(context, item.url); 
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            side: BorderSide(color: AppColors.primaryPurple.withOpacity(0.5)),
                          ),
                          child: const Text('Verificar', style: TextStyle(fontSize: 12, color: AppColors.primaryPurple)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(item.description, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildCustomAppBar() {
    return SliverAppBar(
      title: const Text('Início', style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600)),
      centerTitle: true,
      backgroundColor: Colors.white,
      pinned: true,
      elevation: 0,
      actions: [
        IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black), onPressed: () {}),
      ],
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.zero,
        background: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.symmetric(horizontal: 24.0).copyWith(bottom: 8.0), child: const Text('Inspetor Inteligente', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryText))),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 24.0).copyWith(bottom: 10.0), child: const Text('explore nossa galeria de amostras.', style: TextStyle(fontSize: 14, color: Colors.grey))),
        ]),
      ),
      expandedHeight: 140, 
    );
  }

  Widget _buildSegmentedButtons() {
    return Container(
      padding: const EdgeInsets.all(4.0),
      decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10.0)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(color: AppColors.primaryPurple, borderRadius: BorderRadius.circular(8.0)),
            child: const Row(children: [Icon(Icons.assignment_outlined, color: Colors.white, size: 18), SizedBox(width: 8), Text('Padrões ABNT', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(children: [Icon(Icons.lightbulb_outline, color: Colors.grey[600], size: 18), const SizedBox(width: 8), Text('Galeria', style: TextStyle(color: Colors.grey[600]))])),
      ]),
    );
  }
}