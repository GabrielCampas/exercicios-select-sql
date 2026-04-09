USE sakila_pt;

-- SELECT Básico: Fáceis
-- EX 1: Ordenando classificacao, taxa_aluguel e titulo. Titulo por ordem alfabética.
SELECT titulo, classificacao, taxa_aluguel FROM filmes ORDER BY titulo ASC;

-- EX 2: Exibindo primeiro nome, o último nome e e-mail de todos os clientes ativos ordenados pelo último nome.
SELECT CONCAT(primeiro_nome, ' ', ultimo_nome) AS nome, email 
	FROM clientes WHERE ativo = 1 ORDER BY ultimo_nome ASC;

-- EX 3:  Listando titulos dos filmes com classificação 'PG' ou 'G', ordenados pela taxa de aluguel mais barata pra mais cara
SELECT titulo, classificacao, taxa_aluguel FROM filmes WHERE classificacao IN ('PG', 'G') ORDER BY taxa_aluguel ASC;

-- EX 4: Listando 10 filmes com maior duração, exibindo titulo e duração em minutos. Em caso de empate, ordena pelo título alfabeticamente
SELECT titulo, duracao AS minutos FROM filmes ORDER BY duracao DESC, titulo ASC LIMIT 10;

-- EX 5: Listando nomes distintos de todos os países cadastrados em ordem alfabética
SELECT DISTINCT pais FROM paises ORDER BY pais ASC;

-- SELECT Básico: Intermediários
-- EX 1: Listando titulo e duração de todos os filmes entre 90 e 120 minutos e que tenham taxa de aluguel acima de R$3. Ordenados pelo título
SELECT titulo, duracao AS minutos FROM filmes WHERE duracao BETWEEN 90 AND 120 AND taxa_aluguel > 3 ORDER BY titulo ASC;

-- EX 2: Encontrando todos atores cujo último nome começa com 'S'. Exibindo primeiro nome, último nome e coluna nome completo no formato 'SOBRENOME, Nome'. Último nome todo em maiúsculo
SELECT CONCAT(UPPER(ultimo_nome), ', ', primeiro_nome) FROM atores AS sobrenome_nome WHERE ultimo_nome LIKE "S%";

-- EX 3: Listando filmes que não possuem idioma original cadastrado (coluna idioma_original_id é NULL). Exibindo título e classificação, ordenados pela classificação e depois título
SELECT classificacao, titulo FROM filmes WHERE idioma_original_id IS NULL ORDER BY classificacao ASC, titulo ASC;

-- EX 4: Exibindo titulo, taxa de aluguel e custo de reposição. Adicionando coluna calculada chamada 'margem_estimada' que representa a diferença entre custo_reposicao e taxa_aluguel. Ordenadas pela margem em ordem decrescente, mostrando apenas os 15 filmes com maior margem
SELECT titulo, taxa_aluguel, custo_reposicao, (custo_reposicao - taxa_aluguel) AS margem_estimada FROM filmes ORDER BY margem_estimada DESC LIMIT 15;

-- EX 5: Listando todos os clientes cadastrados antes de 2006 em coluna chamada "criado_em". Exibindo o nome completo e formatando como "Primeiro Último", com email e data de criação no padrão brasileiro.
SELECT CONCAT(primeiro_nome, ' ', ultimo_nome) AS 'Primeiro Último', email, DATE_FORMAT(criado_em, '%d/%m/%Y') AS criado_em FROM clientes WHERE criado_em < "2006-01-01";
SELECT * FROM clientes;

-- SELECT Básico: Difíceis
-- EX 1: Exibindo titulo e coluna chamada "faixa_preco" para cada filme, com rótulos: 'economico -> taxa até R$1,99'; 'Regular -> taxa de R$2,00 até R$3,99'; 'Premium -> taxa de R$4,00 ou mais' - baseados na "taxa_aluguel". Ordenados pela faixa de preço e depois título
SELECT titulo,
	-- Quando taxa_aluguel <= 1.99 -> 'Econômico'
	CASE WHEN taxa_aluguel <= 1.99 THEN 'Econômico'
    -- Quando taxa_aluguel entre 2 e 3.99 -> 'Regular'
    WHEN taxa_aluguel BETWEEN 2.00 AND 3.99 THEN 'Regular'
    -- Quando taxa_aluguel >= 4 -> 'Premium'
    WHEN taxa_aluguel >= 4 THEN 'Premium'
    END AS faixa_preco FROM filmes ORDER BY faixa_preco DESC, titulo;
    
-- EX 2: Listando filmes cujo título tem exatamente 5 palavras. Exibindo o título e o número de caracteres como "tamanho_título"
-- ---------------------------------------------------- Ao realizar essa conta (número de caracteres totais - número de caracteres sem espaço) e colocar = 4, o banco vai mostrar apenas aqueles que têm 4 espaços entre as palavras
SELECT titulo, LENGTH(titulo) AS tamanho_titulo FROM filmes WHERE (LENGTH(titulo) - LENGTH(REPLACE(titulo, ' ', ''))) = 4;

-- SELECT com INNER JOIN: Fáceis
-- EX 1: Listando o título de cada filme e o nome do seu idioma. Exibindo colunas titulo e idioma e ordenando pelo nome do idioma e depois pelo título
SELECT f.titulo, i.nome AS idioma
	FROM filmes AS f
	INNER JOIN idiomas AS i ON f.idioma_id = i.id_idioma ORDER BY i.nome ASC, f.titulo ASC;
    
-- EX 2: Listando nome completo dos atores e os títulos dos filmes em que participaram. Exibindo colunas ator e titulo, ordenadas pelo nome do ator e depois pelo título
-- exercicio errado
SELECT CONCAT(a.primeiro_nome, ' ', a.ultimo_nome) AS ator, f.titulo FROM atores as a
	INNER JOIN filmes_atores AS fa ON a.id_ator = fa.ator_id
    INNER JOIN filmes AS f ON fa.id_filme = f.filme_id
    ORDER BY ator ASC, f.titulo ASC;
    







