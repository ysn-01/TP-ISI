# 🏀 TP01 - ETL NBA Stats

## 📘 Identificação do Autor

- **Nome:** Yuri Santos Nascimento  
- **Número:** 27957  
- **Curso:** Licenciatura em Engenharia de Sistemas Informáticos  
- **Unidade Curricular:** Integração de Sistemas de Informação  
- **Ano Letivo:** 2025/26  

---

## 📖 Descrição do Projeto

Este projeto desenvolve um **pipeline ETL completo (Extract, Transform, Load)** com dados estatísticos da **NBA (National Basketball Association)**, utilizando a **API “balldontlie”**.  
O sistema extrai dados de equipas, jogadores e jogos, transforma-os em múltiplos formatos (CSV, JSON, XML, YAML), e carrega-os numa base de dados **PostgreSQL** para posterior análise e visualização em **Node-RED**.

Além da integração e transformação de dados, o projeto implementa dashboards interativos que mostram tabelas e gráficos sobre o desempenho das equipas, permitindo uma análise visual das estatísticas calculadas.

---

## 🗂️ Estrutura de Ficheiros

### 📁 `data/`

Contém os ficheiros de dados utilizados e gerados ao longo do processo ETL.

- **input/**
  - `games.xml` → dados brutos dos jogos  
  - `players_0.json` → dados brutos dos jogadores  
  - `teams.csv` → dados brutos das equipas  

- **output/**
  - `games_0.json` → dados transformados dos jogos  
  - `players.xml` → dados transformados dos jogadores  
  - `teams.yaml` → dados transformados das equipas  

---

### ⚙️ `dataint/` (Transformações Pentaho)

Contém as transformações e o job principal do **Pentaho Data Integration (Kettle)**:

1. `01_extract_teams_to_csv.ktr` — Extrai equipas da API e exporta para CSV  
2. `01_transform_teams_to_yaml.ktr` — Processa e exporta equipas para YAML  
3. `02_extract_players_to_json.ktr` — Extrai jogadores e exporta para JSON  
4. `02_transform_players_to_xml.ktr` — Transforma jogadores e exporta para XML  
5. `03_extract_games_to_xml.ktr` — Extrai jogos e exporta para XML  
6. `03_transform_games_to_json.ktr` — Transforma jogos e exporta para JSON  
7. `04_team_stats.ktr` — Calcula estatísticas (vitórias, derrotas, médias, percentagens)  
8. `main_etl_job.kjb` — Job principal que encadeia todas as transformações  

---

### 💾 `sql/` (Base de Dados PostgreSQL)

Scripts SQL para criação e análise das tabelas:

- `teams.sql` — Estrutura da tabela de equipas  
- `players.sql` — Estrutura da tabela de jogadores  
- `games.sql` — Estrutura da tabela de jogos  
- `team_stats.sql` — Estrutura da tabela de estatísticas  
- `logs.sql` — Registo de logs de execução  

---

### 📊 `node_red/` (Dashboards Interativos)

Fluxos Node-RED para visualização e análise:

- `node_red_teams.json` — Tabela com todas as equipas  
- `node_red_players.json` — Tabela com todos os jogadores  
- `node_red_games.json` — Tabela com os jogos  
- `node_red_team_stats.json` — Tabela com estatísticas das equipas  
- `node_red_charts.json` — Gráficos comparativos de vitórias, derrotas e percentagem de vitória  

---

### 📄 `doc/`

- `Relatório TP ISI (Fase 1).pdf` — Relatório técnico detalhado do projeto  

---

## 🧰 Tecnologias Utilizadas

### Software

1. **Pentaho Data Integration (PDI/Kettle)** — versão 10.2  
2. **Node-RED** — versão 4.1.1  
3. **PostgreSQL** — versão 18  
4. **Node.js** — versão 22.19.0  

### Bibliotecas Node-RED

- `node-red-contrib-postgres`  
- `node-red-dashboard`  

---

## ⚙️ Execução da Solução

### 1️⃣ Pré-requisitos

#### Instalação do PostgreSQL

```bash
# Criar base de dados
createdb nbaStats

# Criar tabelas
psql -d nbaStats -f sql/teams.sql
psql -d nbaStats -f sql/players.sql
psql -d nbaStats -f sql/games.sql
psql -d nbaStats -f sql/team_stats.sql
psql -d nbaStats -f sql/logs.sql
```
#### QR Code do vídeo

<img width="374" height="375" alt="qr_code_ISI" src="https://github.com/user-attachments/assets/8e59bacf-9edd-41a1-a193-75e70625743b" />

#### Link do repositório

https://github.com/ysn-01/TP-ISI
