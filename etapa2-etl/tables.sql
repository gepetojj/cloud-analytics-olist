CREATE TABLE dim_tempo (
    sk_tempo INT PRIMARY KEY, 
    data_completa DATE NOT NULL,
    num_ano INT NOT NULL,
    num_mes INT NOT NULL,
    dia_mes INT NOT NULL,
    nome_dia_semana VARCHAR(20) NOT NULL,
    flg_final_semana BOOLEAN NOT NULL
);

CREATE TABLE dim_localidade (
    sk_localidade SERIAL PRIMARY KEY,
    zip_code_prefix VARCHAR(5) UNIQUE NOT NULL,
    nome_cidade VARCHAR(150),
    sigla_uf VARCHAR(2)
);

CREATE TABLE dim_cliente (
    sk_cliente SERIAL PRIMARY KEY,
    customer_id VARCHAR(32) UNIQUE NOT NULL,
    customer_unique_id VARCHAR(32) NOT NULL,
    sk_localidade INT REFERENCES dim_localidade(sk_localidade)
);

CREATE TABLE dim_vendedor (
    sk_vendedor SERIAL PRIMARY KEY,
    seller_id VARCHAR(32) UNIQUE NOT NULL,
    sk_localidade INT REFERENCES dim_localidade(sk_localidade)
);

CREATE TABLE dim_produto (
    sk_produto SERIAL PRIMARY KEY,
    product_id VARCHAR(32) NOT NULL,
    categoria_nome VARCHAR(100),
    peso_gramas FLOAT,
    dt_inicio_versao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dt_fim_versao TIMESTAMP DEFAULT "9999-12-31 23:59:59",
    flg_versao_ativa BOOLEAN DEFAULT TRUE
);

CREATE TABLE fato_vendas_logistica (
    sk_fato SERIAL PRIMARY KEY,
    order_id VARCHAR(32) NOT NULL,
    order_item_id INT NOT NULL,
    
    sk_tempo_compra INT REFERENCES dim_tempo(sk_tempo),
    sk_tempo_entrega INT REFERENCES dim_tempo(sk_tempo),
    sk_tempo_estimado INT REFERENCES dim_tempo(sk_tempo),
    sk_cliente INT REFERENCES dim_cliente(sk_cliente),
    sk_vendedor INT REFERENCES dim_vendedor(sk_vendedor),
    sk_produto INT REFERENCES dim_produto(sk_produto),

    preco_unitario NUMERIC(10,2),
    valor_frete NUMERIC(10,2),
    qtd_dias_prometido INT,
    qtd_dias_realizado INT,
    qtd_dias_atraso INT,
    flg_pedido_atrasado BOOLEAN
);