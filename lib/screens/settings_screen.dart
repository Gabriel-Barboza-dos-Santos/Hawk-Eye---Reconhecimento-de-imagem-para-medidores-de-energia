import 'package:flutter/material.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';
import 'login_screen.dart'; 

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              child: Image.asset(
                'assets/img/profile_placeholder.png', 
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 20),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildUserInfoCard(),

            const SizedBox(height: 30),

            _buildSectionTitle(context, 'Configuração da conta'),
            _buildSettingsItem(
              icon: Icons.person_outline,
              title: 'Editar perfil',
              onTap: () => print('Navegar para Editar Perfil'),
            ),
            _buildSettingsItem(
              icon: Icons.lock_outline,
              title: 'Nova senha',
              onTap: () => print('Navegar para Mudar Senha'),
            ),

            const SizedBox(height: 30),

            _buildSectionTitle(context, 'Informações do Aplicativo'),
            _buildSettingsItem(
              icon: Icons.shield_outlined,
              title: 'Política de privacidade',
              onTap: () => print('Abrir Política de Privacidade'),
            ),
            _buildSettingsItem(
              icon: Icons.description_outlined,
              title: 'Termos de serviço',
              onTap: () => print('Abrir Termos de Serviço'),
            ),
            _buildSettingsItem(
              icon: Icons.mail_outline,
              title: 'Conta-te nos',
              onTap: () => print('Abrir Contato'),
            ),
            _buildVersionInfo('Versão', '1.2.0'),

            const SizedBox(height: 40),

            _buildLogoutButton(context),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfoCard() {
    return Center(
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: Image.asset(
              'assets/img/hawklogo.png',
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 50, color: Colors.blue),
            ).image,
          ),
          const SizedBox(height: 10),
          const Text(
            'Gabriel Barboza',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryText),
          ),
          const Text(
            'teste@teste.com',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 10.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[700]),
      ),
    );
  }

  Widget _buildSettingsItem({required IconData icon, required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryPurple, size: 24),
            const SizedBox(width: 15),
            Expanded(
              child: Text(title, style: const TextStyle(fontSize: 16)),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildVersionInfo(String title, String version) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8.0),
      child: Row(
        children: [
          const SizedBox(width: 40), 
          Expanded(
            child: Text(title, style: const TextStyle(fontSize: 16)),
          ),
          Text(version, style: const TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }

  // Botão Logout
  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0.0), 
      child: ElevatedButton.icon(
        onPressed: () {
          
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const LoginScreen()), 
            (Route<dynamic> route) => false, 
          );
        },
        icon: const Icon(Icons.logout, color: Colors.white),
        label: const Text('Sair', style: TextStyle(fontSize: 18, color: Colors.white)),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.shade600,
          padding: const EdgeInsets.symmetric(vertical: 15.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
          elevation: 3,
          minimumSize: const Size(double.infinity, 50), 
        ),
      ),
    );
  }


}