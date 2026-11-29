# INFINITY NETWORK

Projeto do servidor Minecraft INFINITY NETWORK.

## Objetivo
Construir uma rede Minecraft com suporte a Java e Bedrock, começando por uma infraestrutura Paper e mantendo os arquivos do projeto versionados neste repositório.

## Mundos planejados
- **WORLD 01 — INFINITY WORLD:** continente gigantesco, sobrevivência com progressão, uma capital (INFINITY CITY) e várias cidades menores. Economia livre entre jogadores.
- **WORLD 02 — SPACE WORLD:** mundo de exploração espacial expansível; o planejamento atual não inclui planetas.

## Arquitetura inicial
- **Servidor principal:** Paper (Java).
- **Compatibilidade Bedrock:** GeyserMC + Floodgate, instalados como plugins Paper.
- **Plugins:** `server/plugins/`
- **Configurações:** `server/config/`
- **Resource packs:** `server/resourcepacks/`
- **Mods:** `server/mods/` — destinados a um perfil separado Fabric/Forge/NeoForge; mods não são carregados pelo Paper.
- **Scripts:** `scripts/`

## Começar
Consulte [server/README.md](server/README.md) para preparar o servidor localmente ou em uma hospedagem compatível.

## GitHub não é a hospedagem do Minecraft
Este repositório guarda código, configurações e documentação. O processo do Minecraft precisa rodar em uma máquina ou hospedagem externa. GitHub Actions será usado inicialmente para validar os arquivos, não para manter o servidor online 24/7.

## Envio de arquivos
Antes de adicionar plugins, mods ou resource packs, confira a versão do Minecraft e o carregador compatível. Não coloque arquivos executáveis desconhecidos no servidor.
