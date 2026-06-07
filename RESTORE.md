RESTORE & RUN - Novo Diário

Arquivo ZIP criado:
- D:\Área de Trabalho\Projetos\novo_diario.zip

Objetivo:
Instruções passo a passo para restaurar o projeto em outra máquina Windows e executar o app.

Passos rápidos (resumo):
1. Copiar novo_diario.zip para a nova máquina por pendrive / nuvem.
2. Descompactar para uma pasta (ex.: C:\Projetos\novo_diario).
3. Instalar Flutter e Android Studio (veja seção "Instalar Flutter").
4. No PowerShell, abrir a pasta do projeto e rodar: flutter pub get
5. Iniciar um emulador ou conectar um dispositivo: flutter devices
6. Rodar o app: flutter run

Descompactar (PowerShell):
- Abra PowerShell e execute:
  Expand-Archive -Path "C:\caminho\para\novo_diario.zip" -DestinationPath "C:\Projetos\novo_diario" -Force

Instalar Flutter (resumido):
1. Baixar Flutter SDK (Stable) em https://flutter.dev/docs/get-started/install/windows
2. Extrair em C:\src\flutter (recomendado)
3. Adicionar ao PATH: C:\src\flutter\bin (System Properties → Environment Variables → Path)
4. Fechar e reabrir o terminal
5. No terminal: flutter doctor — seguir recomendações

Android SDK / Emulador:
1. Instalar Android Studio: https://developer.android.com/studio
2. Pelo SDK Manager, instalar uma Android Platform (ex.: Android 13) e uma imagem de sistema x86/x86_64
3. Instalar "Android SDK Command-line Tools" e "Android Emulator"
4. Adicionar ao PATH (se necessário): %LOCALAPPDATA%\Android\Sdk\platform-tools
5. Configurar/abrir AVD pelo Android Studio (AVD Manager). Iniciar o AVD antes de flutter run.
6. Se preferir, conectar celular Android via USB com "Developer options" e depuração USB habilitada.

Executar no projeto:
1. Abrir PowerShell em C:\Projetos\novo_diario (ou onde descompactou)
2. flutter pub get
3. flutter doctor --android-licenses (aceitar licenças)
4. flutter devices  # ver dispositivos/emuladores
5. flutter run

Problemas comuns e soluções:
- "flutter" não reconhecido: reiniciar terminal após adicionar ao PATH.
- Emulador não inicia: habilitar virtualização no BIOS e usar imagem x86; altern. usar dispositivo físico.
- Erros de dependências: verificar pubspec.yaml e executar flutter pub cache repair

Opções alternativas de transferência:
- Subir novo_diario.zip para Google Drive/OneDrive e baixar na outra máquina.
- Criar repo remoto (GitHub) e clonar: git init (local) / git remote add origin <url> / git push -u origin main

Observações finais:
- Pubspec inclui dependências: sqflite, path_provider, path, signature, intl, flutter_lints.
- Teste rápido: flutter test

## Sessão - 07/06/2026

### O que foi feito:
1. **Correções iniciais** para fazer o app rodar:
   - SDK constraint atualizado (`>=3.2.0 <4.0.0`)
   - Adicionado `path` e `flutter_lints` como dependências
   - Removida pasta `java/` obsoleta do Android
   - Completado model `JornadaEntry` com `fromMap()`
   - Adicionados métodos CRUD no `DBHelper`
   - Implementado salvamento da Jornada e Checklist no SQLite

2. **Melhorias na tela de Jornada**:
   - Multi atividades com botão "Add" + cards removíveis
   - Soma total de horas automática
   - Assinatura fixa no rodapé (fora da rolagem)
   - Navega automática para Checklist após salvar
   - Nova tabela `atividades` + model `AtividadeEntry`

### Status: App compila e roda no emulador (Android 17, Pixel_6)

### Para continuar amanhã:
1. Abrir terminal na pasta do projeto
2. Rodar: `flutter run`
3. Chamar o opencode novamente e pedir para restaurar desta sessão

Se desejar, posso:
- Preparar um arquivo .bat ou script PowerShell para automatizar a restauração.
- Subir o ZIP para um serviço (se fornecer destino) ou preparar um repositório remoto.

