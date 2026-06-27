# Cloud Analytics

> Arquitetura moderna de dados na nuvem baseada nos dados públicos da Olist.  

## Visão Geral

Este projeto implementa uma arquitetura completa de Data Warehouse em nuvem com pipeline ETL local→nuvem e dashboards interativos de BI, utilizando os dados públicos da [Olist](https://github.com/olist/work-at-olist-data).

## Estrutura do Repositório

```text
cloud-analytics-olist/
│
├── etapa1-modelagem/
│   ├── diagrama-dimensional.png
│   ├── documentacao-dimensoes.xlsx
│   └── diagrama-relacional.jpeg
│
├── etapa2-etl/
│   ├── tables.sql
│   ├── dim_localidade.hpl
│   ├── dim_cliente.hpl
│   ├── dim_vendedor.hpl
│   ├── dim_produto.hpl
│   ├── fato_vendas.hpl
│   ├── wf_dimensoes.hwf
│   ├── wf_fato.hwf
│   ├── wf_master.hwf
│   └── screenshots/
│       ├── dim_localidade.jpeg
│       ├── dim_cliente.jpeg
│       ├── dim_vendedor.jpeg
│       ├── dim_produto.jpeg
│       └── fatos_vendas.jpeg
│
└── etapa3-bi/
    ├── bi.sql
    ├── dashboard.pdf
    └── relatorio.pdf
```

## Etapa 1 — Modelagem Dimensional

### Escopo e Granularidade

- **Escopo:** análise de vendas e logística de pedidos realizados nos marketplaces parceiros da Olist.
- **Granularidade da tabela fato:** 1 linha por item de pedido (`order_id` + `order_item_id`).

### Diagramas

- Modelo dimensional: [etapa1-modelagem/diagrama-dimensional.png](./etapa1-modelagem/diagrama-dimensional.png)
- Modelo relacional: [etapa1-modelagem/diagrama-relacional.jpeg](./etapa1-modelagem/diagrama-relacional.jpeg)

### Star Schema

| Tabela | Tipo | Descrição |
|--------|------|-----------|
| `fato_vendas_logistica` | Fato | Item de pedido com métricas financeiras e logísticas |
| `dim_tempo` | Dimensão | Tempo de compra, entrega e estimativa |
| `dim_localidade` | Dimensão | CEP prefix, cidade e UF |
| `dim_cliente` | Dimensão | Cliente e localidade |
| `dim_vendedor` | Dimensão | Vendedor e localidade |
| `dim_produto` | Dimensão | Produto, categoria e peso |

## Etapa 2 — Pipeline ETL com Apache Hop

### Script DDL

- [etapa2-etl/tables.sql](./etapa2-etl/tables.sql)

### Pipelines `.hpl`

- [etapa2-etl/dim_localidade.hpl](./etapa2-etl/dim_localidade.hpl)
- [etapa2-etl/dim_cliente.hpl](./etapa2-etl/dim_cliente.hpl)
- [etapa2-etl/dim_vendedor.hpl](./etapa2-etl/dim_vendedor.hpl)
- [etapa2-etl/dim_produto.hpl](./etapa2-etl/dim_produto.hpl)
- [etapa2-etl/fato_vendas.hpl](./etapa2-etl/fato_vendas.hpl)

### Workflows `.hwf`

- [etapa2-etl/wf_dimensoes.hwf](./etapa2-etl/wf_dimensoes.hwf)
- [etapa2-etl/wf_fato.hwf](./etapa2-etl/wf_fato.hwf)
- [etapa2-etl/wf_master.hwf](./etapa2-etl/wf_master.hwf)

### Screenshots dos Fluxos

- [etapa2-etl/screenshots/dim_localidade.jpeg](./etapa2-etl/screenshots/dim_localidade.jpeg)
- [etapa2-etl/screenshots/dim_cliente.jpeg](./etapa2-etl/screenshots/dim_cliente.jpeg)
- [etapa2-etl/screenshots/dim_vendedor.jpeg](./etapa2-etl/screenshots/dim_vendedor.jpeg)
- [etapa2-etl/screenshots/dim_produto.jpeg](./etapa2-etl/screenshots/dim_produto.jpeg)
- [etapa2-etl/screenshots/fatos_vendas.jpeg](./etapa2-etl/screenshots/fatos_vendas.jpeg)

## Etapa 3 — BI e Análise de Dados

### Dataset SQL

- [etapa3-bi/bi.sql](./etapa3-bi/bi.sql)

### Relatório Final

- [etapa3-bi/relatorio.pdf](./etapa3-bi/relatorio.pdf)

### Dashboard no Preset.io

- [Link do dashboard](https://91b65588.us1a.app.preset.io/superset/dashboard/8/?native_filters_key=SLH3tcioEc0&authuser=3)

## Dataset de Origem

- [Olist public dataset](https://github.com/olist/work-at-olist-data)
