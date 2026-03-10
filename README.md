Abaixo está o arquivo completo, já formatado em Markdown:

# 🧹 Limpeza de Perfis *Unknown* em Servidores Windows

Este repositório contém um script PowerShell desenvolvido para identificar e remover perfis de usuário marcados como **"Unknown"** em servidores Windows.  
Perfis desse tipo geralmente aparecem após falhas de carregamento, corrupção de perfil ou remoção incorreta de contas AD.

---

## 📌 Funcionalidades

- 🔍 **Identificação automática** de perfis com status `Unknown`
- 🛡️ **Modo seguro** com parâmetro `-WhatIfMode`
- 🧹 **Remoção de perfis não carregados**
- 💥 **Remoção forçada** com `-Force`
- 📝 Log detalhado no console
- ✔️ Compatível com Windows Server 2012 R2, 2016, 2019, 2022

---

## 🚀 Como usar

### 1. Clonar o repositório
```powershell
git clone https://github.com/SEU-USUARIO/clean-unknown-profiles.git
cd clean-unknown-profiles

2. Executar o script
🔍 Modo de visualização (não remove nada)
.\LimparPerfis.ps1 -WhatIfMode

🧹 Remover perfis Unknown não carregados
.\LimparPerfis.ps1

💥 Forçar remoção (mesmo se carregado)
.\LimparPerfis.ps1 -Force

📂 Estrutura do Repositório
📁 clean-unknown-profiles
 ├── LimparPerfis.ps1
 ├── README.md
 └── infographic.png   # (opcional)

🧠 Requisitos
PowerShell 5.1 ou superior
Permissão de Administrador
Execução habilitada (Set-ExecutionPolicy RemoteSigned)

📣 Contribuições
Pull requests são bem-vindos!
Sinta-se à vontade para sugerir melhorias, novas funcionalidades ou reportar problemas.
