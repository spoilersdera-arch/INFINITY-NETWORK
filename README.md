# INFINITY NETWORK

Projeto do servidor Minecraft INFINITY NETWORK.

## Objetivo
Construir uma rede Minecraft com suporte a Java e Bedrock, começando por uma infraestrutura Paper e mantendo os arquivos do projeto versionados neste repositório.

## Mundos planejados
- **WORLD 01 — INFINITY WORLD:** continente gigantesco, sobrevivência com progressão, uma capital (INFINITY CITY) e várias cidades menores. Economia livre entre jogadores.
- **WORLD 02 — SPACE WORLD:** mundo de exploração espacial expansível; o planejamento atual não inclui planetas.

## Versões-alvo
- **Java Edition:** compatibilidade planejada desde a 1.21.11 até a versão estável mais recente. O servidor principal usa a versão estável mais recente compatível com Paper.
- **Bedrock Edition:** versão estável mais recente, conectando por GeyserMC + Floodgate.
- **Base verificada em 29/11/2026:** Java 26.3 e Bedrock 26.60. Java 26.4 ainda está em pré-lançamento e não é a versão principal.

## Arquitetura inicial
- **Servidor principal:** Paper (Java).
- **Compatibilidade Java entre versões:** ViaVersion + ViaBackwards.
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
