
--Questão 1
SELECT COUNT(*)
FROM fato_vendas
WHERE id_cliente IS NULL;

-- Questão 2
SELECT COUNT(DISTINCT id_cliente)
FROM fato_vendas;

-- Questão 3
SELECT SUM(valor_total) AS faturamento
FROM fato_vendas
WHERE data_vendas >= '01-01-2025';

--Questão 4
SELECT DISTINCT marca
FROM dim_produto
WHERE categoria = 'Higiene'
ORDER BY marcas ASC;

-- Questão 5
SELECT AVG (valor_total) AS valor_medio
FROM fato_vendas
WHERE canal = 'Aplicativo';

--Questão 6
SELECT COUNT(*) 
FROM dim_produto
WHERE categoria = 'Bebidas'
AND preco_tabela > 10.00;

--Questão 7
SELECT nome_produto, marca, preco_tabela
     MAX(preco_tabela)
FROM dim_produto
ORDER BY preco_tabela DESC, nome_produto ASC;

--Questão 8
SELECT categoria,
    COUNT(*) AS qtd_produtos
FROM dim_produto
GROUP BY categoria
ORDER BY qtd_produtos DESC, categoria ASC;

--Questão 9
SELECT categoria, 
	   AVG(preco_tabela) AS preco_medio
FROM dim_produtos
GROUP BY categoria
ORDER BY preco_medio DESC;

--Questão 10
SELECT cidade,
	  COUNT(*) AS qtd_clientes
FROM dim_cliente
GROUP BY cidade
HAVING COUNT(*) >= 60
ORDER BY qtd_clientes DESC, cidade ASC; 

--Questão 11
SELECT COUNT (email)
FROM dim_cliente
WHERE email IS NULL;

--Questão 12
SELECT COUNT(*)
FROM dim_cliente
WHERE sexo = 'F' AND data_nascimento BETWEEN '01-01-1990' AND '31-12-1999';

--Questão 13
SELECT COUNT(*)
FROM dim_cliente
WHERE nome LIKE 'Ana %';

--Questão 14
SELECT uf,
		COUNT(*) AS qtd_lojas
FROM dim_loja
GROUP BY uf
HAVING COUNT(*) > 3
ORDER BY qtd_lojas DESC;

--Questão 15
SELECT nome_loja, cidade, data_inauguracao
FROM dim_loja
WHERE data_inauguracao < '01-01-2007'
ORDER BY data_inaguracao ASC;

-- Questão 16
SELECT canal,
		SUM(valor_total) AS faturamento
FROM fato_vendas
WHERE data_venda BETWEEN '01-01-2025' AND '31-12-2025'
GROUP BY canal
ORDER BY faturamento DESC;

--Questão 17
SELECT forma_pagamento,
	  COUNT(*) AS qtd_linhas,
	  SUM(valor_total) AS faturamento
FROM fato_vendas
WHERE canal = 'Loja física'
GROUP BY forma_pagamento
ORDER BY faturamento DESC;

--Questão 18
SELECT id_produto, 
	  SUM(quantidade) AS total_unidades
FROM fato_venda
GROUP BY id_produto
ORDER BY total_unidades DESC, id_produto ASC
LIMIT 10;

--Questão 19
SELECT id_lojas,
	  SUM(valor_total) AS faturamento
FROM fato_vendas
WHERE data_venda BETWEEN '01-01-2024' AND '31-12-2024'
GROUP BY id_loja
ORDER BY faturamento DESC 
limit 5;

--Questão 20
SELECT id_loja,
	  COUNT(*) AS qtd_linhas
FROM fato_vedas
GROUP BY id_loja
HAVING COUNT(*) > 300
ORDER BY qtd_linhas DESC;

--Questão 21
SELECT id_cliente,
	  COUNT(*) AS qtd_linhas
FROM fato_vendas
WHERE id_cliente IS NOT NULL
GROUP BY id_cliente
HAVING COUNT(*) >= 70
ORDER BY qtd_linhas DESC, id_cliente ASC;

--Questão 22
SELECT COUNT(*) 
	   ROUND(AVG(desconto),2)
FROM fato_vendas
WHERE desconto > 0;

--Questão 23
SELECT MAX(valor_total)
		MIN(valor_total)
FROM fato_vendas
WHERE data_venda BETWEEN '01-12-2025' AND '31-12-2025';

-- Questão 24
SELECT COUNT (*)
	   SUM(valor_total)
FROM fato_vendas
WHERE data_venda = '24-12-2025';

--Questão 25
SELECT id_venda,
	   desconto
	   (quantidade * preco_unitario),
	   valor_total
	   desconto* valor_total/100
FROM fato_vendas
WHERE canal = 'Site' AND desconto > 0 AND data_venda BETWEEN '01-01-2025' AND '31-12-2025' 
ORDER BY percentual_desconto DESC, id_venda ASC
LIMIT 10;




