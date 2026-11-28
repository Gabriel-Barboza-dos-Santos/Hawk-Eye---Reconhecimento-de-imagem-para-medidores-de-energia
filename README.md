# Sistema Inteligente de Inspeção de Medidores de Energia (Computer Vision & Edge AI)

Aplicação móvel desenvolvida para automatizar a inspeção técnica e a verificação de conformidade de padrões de entrada de energia elétrica (normas ABNT), utilizando Visão Computacional embarcada (*on-device*) em tempo real.

---

## Problema & Solução
A inspeção manual de instalações elétricas e medidores está sujeita a falhas humanas, retrabalho e lentidão na emissão de laudos. Este sistema transforma um smartphone comum em uma ferramenta de diagnóstico técnico capaz de capturar imagens, detectar componentes críticos da instalação e gerar relatórios estruturados de conformidade sem depender de conexão constante com a internet.

---

## Arquitetura e Pipeline Técnico
1. **Engenharia de Dados & Dataset:** Coleta, curadoria, pré-processamento e rotulagem (anotação) de imagens de medidores e componentes elétricos para treinamento supervisionado.
2. **Treinamento & Otimização de Modelo:** Treinamento de rede neural convolucional com **YOLOv8** para detecção multi-classe e conversão/quantização para **TensorFlow Lite (TFLite)**, reduzindo latência e consumo de memória para execução *Edge AI*.
3. **Aplicação Mobile & Inferência:** Integração nativa em **Flutter/Dart** com captura de imagem em alta resolução, inferência em tempo real direto no dispositivo e motor de regras para validação normativa (ABNT).
4. **Saída Estruturada:** Consolidação automática dos resultados da detecção em relatórios técnicos de conformidade.

---

## Stack Tecnológica
- **Visão Computacional & ML:** Python, YOLOv8 (Ultralytics), TensorFlow Lite (TFLite)
- **Desenvolvimento Mobile:** Flutter, Dart (Android / iOS)
- **Processamento & Dados:** Pipeline de preparação de imagens, rotulagem de classes (dígitos, disjuntores, sistema de aterramento e componentes do padrão) e geração de relatórios estruturados.

---

## Principais Funcionalidades
- **Detecção de Objetos em Tempo Real:** Identificação automatizada de disjuntores, sistema de aterramento, leitura de dígitos e itens obrigatórios da instalação.
- **Inferência Offline (*On-Device*):** Execução local do modelo otimizado em TFLite, garantindo baixa latência e funcionamento em campo sem internet.
- **Relatório de Conformidade Automatizado:** Validação das detecções contra os critérios técnicos da ABNT com histórico e visualização clara para auditoria.
## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
