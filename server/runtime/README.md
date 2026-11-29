# Runtime local do servidor

Esta pasta é criada na máquina/hospedagem que executará o Minecraft. Os binários do servidor, plugins, mundos, logs e dados de jogadores não devem ser versionados no Git.

1. Na raiz do repositório, defina a versão do Minecraft escolhida.
2. Execute `MC_VERSION=<versão> bash scripts/setup-paper.sh`.
3. Revise a EULA oficial em https://aka.ms/MinecraftEULA e aceite manualmente apenas se concordar.
4. Copie/revise `server/server.properties.example` como `server/runtime/server.properties`.
5. Inicie com `bash scripts/start-paper.sh`.

O script baixa Paper, Geyser-Spigot e Floodgate-Spigot de seus endpoints oficiais. A versão do Minecraft precisa ser escolhida antes da instalação. O suporte Bedrock exige configurar a porta UDP e a rede da hospedagem; apenas baixar os plugins não conclui essa configuração.
