# Novo Diário

Aplicativo Flutter para controle de jornada de motorista e checklist de veículo.

Funcionalidades iniciais:
- Login com senha inicial
- Tela de jornada: motorista, placa, KM inicial/final, seleção de atividades, início/fim de atividades com cálculo de horas, observações e assinatura
- Tela de checklist com 51 itens (Conforme / Não conforme / N/A)
- Armazenamento local com SQLite (sqflite)

Como rodar:
1. Instalar Flutter SDK
2. No diretório do projeto rodar: flutter pub get
3. Abrir em um emulador/ dispositivo: flutter run

Testes:
- Exemplo de widget test em /test

Git (transferir/clonar):
1. Inicializar repositório remoto (opcional): criar repo no GitHub / GitLab e copiar URL.
2. Ou clonar localmente via USB/compartilhamento: copie a pasta do projeto.

Para usar via Git (local):
1. No Windows, abra PowerShell no diretório do projeto.
2. Executar:
   git init
   git add .
   git commit -m "Initial scaffold"
   (Opcional) git remote add origin <url>
   git push -u origin main

Para rodar localmente em outra máquina:
1. Clonar o repositório ou copiar a pasta para a nova máquina.
2. Instalar Flutter SDK e Android Studio (ver instruções no README principal acima).
3. No diretório do projeto executar:
   flutter pub get
   flutter run

