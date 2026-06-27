SELECT 
    f.order_id,
    f.order_item_id,
    
    f.preco_unitario,
    f.valor_frete,
    (f.preco_unitario + f.valor_frete) AS valor_total,
    
    f.qtd_dias_atraso,
    f.flg_pedido_atrasado,
    
    p.categoria_nome,
    p.peso_gramas,
    
    lc.nome_cidade AS cidade_cliente,
    lc.sigla_uf AS uf_cliente,
    
    lv.nome_cidade AS cidade_vendedor,
    lv.sigla_uf AS uf_vendedor,
    
    t.data_completa AS data_compra,
    t.num_ano AS ano_compra,
    t.num_mes AS mes_compra,
    t.nome_dia_semana AS dia_semana_compra,
    t.flg_final_semana

FROM 
    public.fato_vendas_logistica f
    LEFT JOIN public.dim_produto p ON f.sk_produto = p.sk_produto
    LEFT JOIN public.dim_cliente c ON f.sk_cliente = c.sk_cliente
    LEFT JOIN public.dim_localidade lc ON c.sk_localidade = lc.sk_localidade
    LEFT JOIN public.dim_vendedor v ON f.sk_vendedor = v.sk_vendedor
    LEFT JOIN public.dim_localidade lv ON v.sk_localidade = lv.sk_localidade
    LEFT JOIN public.dim_tempo t ON f.sk_tempo_compra = t.sk_tempo;