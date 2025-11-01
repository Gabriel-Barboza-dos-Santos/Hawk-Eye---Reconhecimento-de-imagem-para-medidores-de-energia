import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:tcc_medidor_energia/utils/app_colors.dart';
import 'processing_screen.dart';

class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    // Inicia a função de inicialização da camera
    _initializeControllerFuture = _initializeCamera();
  }

  // Função que inicia a camera
  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();

      if (cameras.isEmpty) {
        throw Exception("Nenhuma câmera disponível no dispositivo.");
      }

      // Seleciona a primeira camera
      _controller = CameraController(
        cameras[0],
        ResolutionPreset.high,
        enableAudio: false,
      );

      // Inicializa o controlador
      return _controller!.initialize();
    } catch (e) {
      print("Erro ao inicializar a câmera: $e");
      rethrow;
    }
  }

  // Funcao que sera chamada ao clicar em tirar foyo
  Future<void> _takePicture() async {
    // Verifica se a camera esta pronta para evitar erros
    if (_controller == null ||
        !_controller!.value.isInitialized ||
        _isProcessing) {
      return;
    }

    // Inicia o estado de processamento
    setState(() {
      _isProcessing = true;
    });

    try {
      final XFile file = await _controller!.takePicture();
      print("Foto capturada com sucesso: ${file.path}");

      // Navega para a tela de processamento com o caminho da imagem
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => ProcessingScreen(imagePath: file.path),
          ),
        );
      }
    } catch (e) {
      print("Erro na captura: $e");
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro ao tirar foto: $e')));
        setState(() {
          _isProcessing = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Capturar Imagem'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      // Usa FutureBuilder para gerenciar o estado da camera
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done &&
              _controller!.value.isInitialized) {
            // Se a camera estiver pronta exibe a pré-visualização
            return _buildCameraPreview(context);
          } else if (snapshot.hasError) {
            // Se houver um erro na inicialização
            return Center(
                child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text('Erro ao carregar a câmera: ${snapshot.error}',
                  textAlign: TextAlign.center),
            ));
          } else {
            // Enquanto estiver carregando
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  // Widget para a visualização da camera e botao
  Widget _buildCameraPreview(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: AspectRatio(
                  aspectRatio: _controller!.value.aspectRatio,
                  child: CameraPreview(_controller!),
                ),
              ),
            ),
          ),
        ),

        // Botão tirar foto
        Padding(
          padding:
              const EdgeInsets.only(bottom: 30.0, left: 24, right: 24, top: 20),
          child: ElevatedButton.icon(
            onPressed: _isProcessing
                ? null
                : _takePicture, // Desabilita o botão se estiver processando
            icon: const Icon(Icons.camera_alt, color: Colors.white),
            label: _isProcessing
                ? const Text('Processando...')
                : const Text('Tirar Foto'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPurple,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
              textStyle:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
