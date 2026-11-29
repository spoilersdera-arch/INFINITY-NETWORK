# Runtime local do servidor

Esta pasta é criada na máquina/hospedagem que executará o Minecraft. Os binários do servidor, plugins, mundos, logs e dados de jogadores não devem ser versionados no Git.

## Versões e compatibilidade
- Paper padrão: Minecraft Java 26.3 (versão estável mais recente definida em 29/11/2026).
- Java dos jogadores: objetivo de compatibilidade da 1.21.11 até a versão estável atual, usando ViaVersion + ViaBackwards.
- Bedrock: versão estável atual, por GeyserMC + Floodgate. Na data da documentação, Bedrock 26.60 está dentro da faixa suportada pelo Geyser (26.40–26.66).
- Minecraft Java 26.3 exige Java 25 no ambiente que executa o servidor.

## Preparação
1. Instale Java 25, curl e jq na máquina Linux.
2. Na raiz do repositório, execute `MC_VERSION=26.3 bash scripts/setup-paper.sh`.
3. Revise a EULA oficial em https://aka.ms/MinecraftEULA e aceite manualmente apenas se concordar.
4. Copie/revise `server/server.properties.example` como `server/runtime/server.properties`.
5. Inicie com `bash scripts/start-paper.sh`.

O script baixa Paper, Geyser-Spigot, Floodgate-Spigot, ViaVersion e ViaBackwards de seus endpoints oficiais. A compatibilidade entre versões Java depende desses plugins e pode ter limitações em recursos introduzidos em versões mais novas.

## Rede Bedrock
Geyser precisa de uma porta UDP acessível na hospedagem, além da porta TCP usada pelo Java. Confira a configuração gerada em `plugins/Geyser-Spigot/config.yml` e configure a porta UDP disponibilizada pela hospedagem. O transporte de rede deve permanecer compatível com a versão atual do Bedrock; confira a documentação do Geyser após cada atualização. Baixar os plugins não conclui a configuração de rede.

Não exponha o servidor até configurar portas, whitelist, permissões e proteção básica.
