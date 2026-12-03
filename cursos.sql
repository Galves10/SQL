
-- Questão 1
SELECT i.nome, COUNT(c.id_curso) AS total_cursos_ministrados
FROM instrutores AS i
INNER JOIN cursos AS c ON i.id_instrutor = c.id_instrutor
GROUP BY i.id_instrutor, i.nome
ORDER BY total_cursos_ministrados DESC, i.nome ASC
LIMIT 5;

--Questão 2
SELECT i.nome, i.especialidade
FROM instrutores AS i
LEFT JOIN cursos AS c ON i.id_instrutor = c.id_instrutor
WHERE c.id_curso IS NULL
ORDER BY i.nome ASC;

-- Questão 3
SELECT c.titulo, c.categoria
FROM cursos AS c
LEFT JOIN matriculas AS m ON c.id_curso = m.id_curso
WHERE m.id_matricula IS NULL
ORDER BY titulo ASC;

--Questão 4
SELECT c.categoria, SUM(m.valor_pago) AS faturamento
FROM matriculas AS m
INNER JOIN cursos AS c ON m.id_curso = c.id_curso
WHERE m.status != 'Cancelada'
GROUP BY c.categoria
ORDER BY faturamento DESC;

--Questão 5
SELECT a.nome, SUM(m.valor_pago) AS total_gasto
FROM alunos AS a
INNER JOIN matriculas AS m ON a.id_aluno = m.id_aluno
WHERE m.status <> 'Cancelada'
GROUP BY a.id_aluno, a.nome
ORDER BY total_gasto DESC, a.nome ASC
LIMIT 5;

--Questão 6
SELECT a.uf, COUNT(*) AS total_matriculas
FROM alunos AS a
INNER JOIN matriculas AS m ON a.id_aluno = m.id_aluno
WHERE 1 = 1
AND m.status = 'Concluída'
AND m.data_matricula BETWEEN '2025-01-01' AND '2025-12-31'
GROUP BY a.uf
ORDER BY total_matriculas DESC, a.uf ASC;

--Questão 7
SELECT c.titulo, ROUND(AVG(av.nota),2) AS avaliacao_media, 
COUNT(*) as avaliacoes
FROM avaliacoes AS av
INNER JOIN matriculas AS m ON av.id_matricula = m.id_matricula
INNER JOIN cursos AS c ON m.id_curso = c.id_curso
GROUP BY c.id_curso, c.titulo
HAVING COUNT(*) >= 5
ORDER BY avaliacao_media DESC, c.titulo ASC
LIMIT 5;

--Questão 8
SELECT i.nome, ROUND(AVG(av.nota), 2) AS avaliacao_media
FROM avaliacoes AS av
INNER JOIN matriculas AS m ON av.id_matricula = m.id_matricula
INNER JOIN cursos AS c ON m.id_curso = c.id_curso
INNER JOIN instrutores AS i ON c.id_instrutor = i.id_instrutor
GROUP BY i.id_instrutor, i.nome
HAVING COUNT (*) >= 10
ORDER BY avaliacao_media DESC, i.nome ASC
LIMIT 5;

--Questão 9
SELECT i.nome, c.titulo
FROM instrutores AS i
FULL JOIN cursos AS c ON i.id_instrutor = c.id_instrutor
WHERE i.id_instrutor IS NULL
OR c.id_curso IS NULL
ORDER BY i.nome ASC, c.titulo ASC;

--Questão 10
SELECT a.nome, COUNT(m.id_matricula) AS total_matriculas
FROM matriculas AS m
RIGHT JOIN alunos AS a ON m.id_aluno = a.id_aluno
WHERE a.cidade = 'Recife'
GROUP BY a.id_aluno, a.nome
ORDER BY total_matriculas DESC, a.nome ASC;

























































