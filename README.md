# Lab Clínicas

Projeto completo de gerenciamento para clínicas e laboratórios de análises com aplicações mobile e web.

## 📋 Visão Geral

O **Lab Clínicas** é uma solução integrada que oferece:
- **App de Administração** - Gerenciamento de check-ins e fluxo de pacientes
- **App Self-Service** - Autoatendimento para pacientes (cadastro, coleta de dados com câmera)
- **Painel Web** - Dashboard administrativo em tempo real
- **API Backend** - Servidor REST com autenticação JWT e WebSocket

## 📁 Estrutura do Projeto

```
lab_clinicas/
├── lab_clinicas_adm/          # App mobile de administração (Flutter)
├── lab_clinicas_self_service/ # App mobile self-service (Flutter)
├── lab_clinicas_panel/        # Painel web (Flutter Web)
├── lab_clinicas_core/         # Biblioteca compartilhada
├── lab_clinicas_api/          # API REST Backend
└── README.md
```

## 📦 Módulos

### 🔧 `lab_clinicas_adm`
Aplicação móvel para administradores gerenciar o fluxo de pacientes.

**Plataformas:** iOS, Android, macOS, Windows

**Funcionalidades principais:**
- Check-in de pacientes
- Gerenciamento de filas
- Fluxo de pré e pós coleta

**Tecnologias:**
- Flutter 3.2.6+
- GetIt (injeção de dependência)
- Signals (gerenciamento de estado)
- Dio (requisições HTTP)
- SharedPreferences (armazenamento local)

---

### 👥 `lab_clinicas_self_service`
Aplicação móvel para autoatendimento de pacientes.

**Plataformas:** iOS, Android

**Funcionalidades principais:**
- Cadastro de pacientes
- Coleta de documentos e fotos com câmera
- Preenchimento de formulários
- Validação de dados

**Tecnologias:**
- Flutter 3.2.3+
- Camera (captura de fotos e documentos)
- Brasil Fields (máscaras de campos brasileiros)
- Validação de dados integrada
- GetIt e Signals (mesmo padrão da adm)

---

### 🖥️ `lab_clinicas_panel`
Painel administrativo web para monitoramento em tempo real.

**Plataforma:** Web (responsivo)

**Funcionalidades principais:**
- Dashboard de pacientes
- Monitoramento em tempo real via WebSocket
- Gerenciamento administrativo
- Relatórios e estatísticas

**Tecnologias:**
- Flutter Web 3.2.6+
- WebSocket (comunicação em tempo real)
- Intl (internacionalização)
- Gerenciamento de estado com Signals

---

### 📚 `lab_clinicas_core`
Biblioteca compartilhada com componentes reutilizáveis.

**Componentes:**
- `LabClinicasCoreConfig` - Configuração central da aplicação
- Temas e estilos padronizados
- Exceções customizadas
- ClientRest (Dio configurado)
- Widgets reutilizáveis
- Helpers e utilitários
- Sistema de carregamento (LoadingAnimationWidget)
- Notificações com TopSnackbar

**Dependências principais:**
- Dio, AsyncState, Signals Flutter
- SharedPreferences, Flutter GetIt
- Loading Animation Widget

---

### ⚡ `lab_clinicas_api`
Backend API REST em Node.js (JSON Rest Server).

**Configuração:**
- Porta padrão: `8080`
- WebSocket habilitado (porta `8081`)
- Banco de dados: `database.json`
- Autenticação JWT com secret configurável
- Permissões por rota (URL skip patterns)

**Arquivos de configuração:**
- `config.yaml` - Configurações do servidor
- `database.json` - Base de dados local
- `storage/` - Armazenamento de arquivos

---

## 🚀 Como Começar

### Pré-requisitos
- Flutter 3.2.3+ instalado
- Dart 3.2.3+
- Node.js (para rodar a API)
- Git

## 🏗️ Arquitetura

Todos os módulos Flutter seguem uma arquitetura clara e organizada:

```
lib/src/
├── bindings/         # Injeção de dependências (GetIt)
├── core/             # Lógica compartilhada da aplicação
├── models/           # Modelos de dados
├── pages/            # Páginas/Telas
├── repositories/     # Acesso a dados (API)
├── services/         # Serviços de negócio
└── shared/           # Widgets e componentes compartilhados
```

**Padrões utilizados:**
- **Injeção de Dependência:** GetIt
- **Gerenciamento de Estado:** Signals Flutter + AsyncState
- **HTTP Client:** Dio
- **Validação:** Validatorless
- **Armazenamento Local:** SharedPreferences

## 📱 Plataformas Suportadas

| Módulo | iOS | Android | Web | macOS | Windows |
|--------|-----|---------|-----|-------|---------|
| **Admin** | ✅ | ✅ | ❌ | ✅ | ✅ |
| **Self-Service** | ✅ | ✅ | ❌ | ❌ | ❌ |
| **Painel** | ❌ | ❌ | ✅ | ❌ | ❌ |

## 🛠️ Tecnologias Principais

### Frontend (Flutter/Dart)
- **Framework:** Flutter 3.2.3+
- **Linguagem:** Dart
- **Estado:** Signals Flutter, AsyncState
- **DI:** GetIt
- **HTTP:** Dio
- **Validação:** Validatorless
- **UI:** Material Design, CupertinoIcons
- **Câmera:** Camera Plugin
- **Storage:** SharedPreferences
- **Time:** Intl

### Backend
- **Runtime:** Node.js
- **Banco:** JSON Rest Server
- **Auth:** JWT
- **Real-time:** WebSocket
- **Database:** database.json
