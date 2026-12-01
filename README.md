# QR Fácil

Aplicativo Flutter simples que gera QR Codes a partir de textos ou links utilizando a biblioteca externa `qr_flutter`, disponível no pub.dev.

## Biblioteca utilizada

- `qr_flutter: ^4.1.0`
- Página: https://pub.dev/packages/qr_flutter

## Como executar

1. Instale o Flutter SDK.
2. Abra esta pasta no VS Code ou Android Studio.
3. No terminal, execute:

```bash
flutter pub get
flutter run -d chrome
```

Também é possível executar em Android/iOS após adicionar/gerar as plataformas desejadas com o Flutter.

## Funcionalidades

- Entrada de texto ou link.
- Validação de campo vazio.
- Geração dinâmica de QR Code.
- Exibição do conteúdo usado no QR Code.
- Botão para limpar e voltar ao exemplo inicial.

## Gestão de configuração

Correção do projeto-base da N2 para o aplicativo original [QR Fácil](https://github.com/Vinicius-Mesquita/QrCode_Vinicius_Mesquita). A regra de tamanho mínimo e os testes são registrados na Issue #2. Consulte [Plano de GCS](docs/Plano_GCS.md). O CI executa `flutter test` e compila a versão web.
