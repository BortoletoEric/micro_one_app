# Micro One App

Repositório do projeto Flutter `micro_one_app`.

## Estrutura do Projeto

Baseado nos arquivos identificados no repositório, a estrutura principal do projeto é a seguinte:

*   **`lib/main.dart`**: Ponto de entrada principal da aplicação Flutter.
*   **`pubspec.yaml`**: Arquivo de configuração e gerenciamento de dependências do projeto.
*   **`web/`**: Diretório contendo os recursos para a execução no navegador, incluindo `index.html`, manifesto e ícones de PWA.
*   **`windows/`**: Diretório com o código nativo em C++ e CMake (como `Runner.rc`, `flutter_window.cpp` e `CMakeLists.txt`) necessário para compilar a aplicação para Windows.
*   **`test/widget_test.dart`**: Arquivo base para a implementação de testes de interface.

## Plataformas Suportadas

A estrutura do projeto indica que o aplicativo está configurado para ser compilado nas seguintes plataformas:
*   **Web**
*   **Windows (Desktop)** 

## Como Executar (Instruções Padrão Flutter)

Certifique-se de ter o SDK do Flutter instalado no seu ambiente.

1. Baixe as dependências do projeto:
   ```bash
   flutter pub get
   ```

2. Para iniciar a aplicação em um navegador web:
   ```bash
   flutter run -d chrome
   ```

3. Para compilar e executar a aplicação desktop no Windows:
   ```bash
   flutter run -d windows
   ```
