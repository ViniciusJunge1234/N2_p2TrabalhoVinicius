import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrGeneratorPage extends StatefulWidget {
  const QrGeneratorPage({super.key});

  @override
  State<QrGeneratorPage> createState() => _QrGeneratorPageState();
}

class _QrGeneratorPageState extends State<QrGeneratorPage> {
  final TextEditingController _textController = TextEditingController();
  String _qrData = 'https://pub.dev/packages/qr_flutter';

  void _generateQrCode() {
    final value = _textController.text.trim();

    if (value.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Digite um texto ou link antes de gerar o QR Code.'),
        ),
      );
      return;
    }

    if (value.length < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite pelo menos 3 caracteres.')),
      );
      return;
    }

    setState(() {
      _qrData = value;
    });

    FocusScope.of(context).unfocus();
  }

  void _clear() {
    _textController.clear();
    setState(() {
      _qrData = 'https://pub.dev/packages/qr_flutter';
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('QR Fácil'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(
                    Icons.qr_code_2_rounded,
                    size: 72,
                    color: Color(0xFF5B5FEF),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Transforme texto em QR Code',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Digite um texto, link ou informação e gere um código QR instantaneamente.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.black54,
                        ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _textController,
                    maxLength: 200,
                    minLines: 2,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Texto ou link',
                      hintText: 'Ex.: https://flutter.dev',
                      prefixIcon: Icon(Icons.edit_outlined),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onSubmitted: (_) => _generateQrCode(),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _generateQrCode,
                    icon: const Icon(Icons.qr_code),
                    label: const Text('Gerar QR Code'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _clear,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Limpar'),
                  ),
                  const SizedBox(height: 28),
                  Card(
                    elevation: 0,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [
                          const Text(
                            'QR Code gerado',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 16),
                          QrImageView(
                            data: _qrData,
                            version: QrVersions.auto,
                            size: 220,
                            backgroundColor: Colors.white,
                            errorCorrectionLevel: QrErrorCorrectLevel.M,
                          ),
                          const SizedBox(height: 12),
                          SelectableText(
                            _qrData,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
