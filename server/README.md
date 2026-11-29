# Servidor INFINITY NETWORK

## Perfil inicial: Paper + GeyserMC

Este perfil atende Minecraft Java e permite conexões Bedrock por meio de GeyserMC e Floodgate.

### Requisitos
- Linux ou Windows em uma máquina/hospedagem que permita executar Java.
- Java compatível com a versão do Paper escolhida (consulte a documentação oficial da versão).
- Acesso para abrir/configurar as portas do servidor.

### Preparação
1. Baixe uma versão estável do Paper para a versão de Minecraft desejada em https://papermc.io/downloads/paper.
2. Coloque o arquivo do servidor em `server/runtime/paper.jar`.
3. Execute o Paper uma vez para gerar os arquivos iniciais.
4. Leia e aceite o EULA somente se concordar com os termos: https://aka.ms/MinecraftEULA.
5. Instale os plugins compatíveis com a versão escolhida em `server/runtime/plugins/`.
6. Para Java + Bedrock, instale GeyserMC e Floodgate seguindo https://geysermc.org/wiki/.

### Observações importantes
- Paper aceita plugins Bukkit/Spigot/Paper, não mods Fabric/Forge/NeoForge.
- Mods ficam em um perfil separado e exigem um servidor com o carregador correspondente.
- Resource packs podem ser configurados no servidor e/ou distribuídos aos jogadores; valide tamanho, URL e hash conforme a documentação da versão.
- Nunca publique tokens, senhas, chaves SSH, endereços privados ou backups com dados pessoais.
- O GitHub armazena os arquivos do projeto; não mantém o processo do Minecraft ligado 24 horas por dia.

## Mundos
Os mundos planejados são INFINITY WORLD e SPACE WORLD. A criação e configuração efetiva serão feitas na instância do servidor, depois de definir versão e plugins.
