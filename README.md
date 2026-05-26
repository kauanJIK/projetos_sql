# Modelagem e Consultas de Banco de Dados: Clone do Spotify 🎵

Este repositório contém um projeto prático em SQL onde desenvolvi e organizei a estrutura de banco de dados para um serviço de streaming de música simplificado. 

O script aborda desde a criação das tabelas e relacionamentos até a inserção de registros fictícios e execução de consultas complexas.

## 📊 Estrutura do Banco de Dados
O sistema conta com relacionamentos de chaves estrangeiras (`FOREIGN KEY`) entre as seguintes entidades:
* **Usuários:** Dados de perfil e preferências.
* **Artistas, Músicas e Álbuns:** Catálogo musical detalhado por categoria.
* **Playlists:** Listas de reprodução criadas pelos usuários.
* **Tabelas de Relacionamento:** Controle de músicas favoritadas, reproduções feitas e modos de reprodução nas playlists.

## 🛠️ Conceitos Aplicados
* **DDL (Data Definition Language):** Criação de tabelas (`CREATE TABLE`) com restrições de integridade (`PRIMARY KEY`, `NOT NULL`, `CHECK`).
* **DML (Data Manipulation Language):** Inserção de dados em massa (`INSERT INTO`).
* **DQL (Data Query Language):** Consultas de dados utilizando múltiplos joins (`INNER JOIN`) para cruzar dados de diferentes tabelas de maneira lógica.

## 🚀 Como rodar o código
O script foi escrito seguindo a sintaxe padrão do SQL e pode ser executado diretamente em qualquer SGBD compatível (como PostgreSQL ou MySQL).
