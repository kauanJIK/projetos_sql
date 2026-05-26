# Modelagem Relacional e Consultas Avançadas: App de Música 🎵

Este repositório apresenta o desenvolvimento completo de um banco de dados relacional para um ecossistema simplificado de um aplicativo de streaming de música. O projeto abrange desde a criação e normalização das tabelas até a inserção de dados fictícios e geração de relatórios analíticos complexos.

## 📊 Estrutura e Modelagem do Banco (Schema)
O banco foi modelado utilizando restrições de integridade estritas (`PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `CHECK`) e tabelas associativas para garantir a consistência dos dados.

* **Usuários:** Dados cadastrais com validação de segurança para tamanho mínimo de senha.
* **Artistas e Músicas:** Catálogo musical categorizado por género (Trap, K-Pop, Pop, Lo-Fi).
* **Álbuns e Músicas:** Relacionamento estruturado através da tabela associativa `AlbumMusica`.
* **Playlists:** Controle de listas criadas por utilizadores e ordenação de reprodução (`PlaylistUsuario`).
* **Interações:** Histórico detalhado de reproduções com suporte a data e hora (`TIMESTAMP`), além do mapeamento de faixas favoritas.

## 🛠️ Recursos Técnicos Utilizados
* **Garantia de Integridade:** Uso de `DROP TABLE ... CASCADE` para reconfiguração limpa do ambiente de desenvolvimento.
* **Normalização de Dados:** Resolução de relacionamentos Muitos-para-Muitos (N:N) de forma eficiente.
* **Manipulação de Tipos Avançados:** Uso do tipo `TIMESTAMP` para registrar com precisão o momento exato das reproduções (`YYYY-MM-DD HH:MM:SS`).

## 📈 Consultas Analíticas (DQL) Desenvolvidas
O script inclui 10 consultas prontas focadas em extração de relatórios de negócio, aplicando:
1. **INNER JOIN Múltiplos:** Cruzamento de até 4 tabelas simultaneamente para mapear as músicas dentro das playlists de cada utilizador.
2. **Filtros Avançados (`WHERE`):** Isolamento de dados, como o rastreamento apenas de músicas ouvidas até ao fim.
3. **Agregações e Agrupamentos (`GROUP BY` + `COUNT`):** Geração de relatórios de performance, como o ranking dos artistas mais reproduzidos na plataforma.
4. **Formatação de Saída:** Uso de *Aliases* (`AS "Nome da Coluna"`) para gerar relatórios limpos e de fácil leitura, ordenados (`ORDER BY`) alfabeticamente.

## 🚀 Como Executar
O script foi escrito em SQL padrão e está pronto para ser executado em ferramentas como PostgreSQL, MySQL ou qualquer IDE de banco de dados compatível. Basta copiar o conteúdo do arquivo `Projeto_Final_BEATSZ.sql` e executá-lo no seu SGBD.
