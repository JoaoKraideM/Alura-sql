SELECT NomeColaborador, Salario
FROM TabelaColaboradores WHERE Salario >= 5000

SELECT * FROM TabelaEmprestimo 
WHERE Valor > 10000

SELECT NomeColaborador, Cargo
FROM TabelaColaboradores ORDER BY NomeColaborador

SELECT TOP 5 * FROM TabelaColaboradores || SELECT * FROM TabelaColaboradores LIMIT 5

SELECT * FROM TabelaEmprestimo ORDER BY Valor DESC

SELECT TOP 2 * 
FROM TabelaColaboradores 
WHERE Salario > 5000 
ORDER BY Id_colaborador DESC
|| 
SELECT * 
FROM TabelaColaboradores
WHERE Salario >= 5000
ORDER BY id_colaborador DESC
LIMIT 2;

SELECT NomeColaborador, Salario, id_departamento
FROM TabelaColaboradores
WHERE id_departamento = 'D03' AND Salario > 4500

SELECT Nome, DataNascimento, Estado
FROM TabelaClientes 
WHERE
DataNascimento =< '1990-01-01' OR Estado = 'SP'

SELECT id_emprestimo, DataInicio, Tipo, Valor
FROM TabelaEmprestimo 
WHERE DataInicio BETWEEN '2023-12-31' AND '2023-01-01'


SELECT Nome, DataNascimento,CPF
FROM TabelaClientes
WHERE NOT(YEAR(CURDATE()) - YEAR(DataNascimento) < 18) """#Curdate -> data atual - ano de nascimento dando 18"""

SELECT id_emprestimo, Tipo, Valor
FROM TabelaEmprestimo
WHERE Tipo IN ('Pessoal', 'Imobiliário')

SELECT id_emprestimo, Tipo, Valor
FROM TabelaEmprestimo
WHERE TIPO IN ('Consignado', 'Automóvel') AND  Valor BETWEEN 10000 AND 50000

SELECT DISTINCT Estado FROM TabelaClientes

SELECT Nome, CPF, Cidade, Estado
FROM TabelaClientes
WHERE (cidade = 'RJ' OR cidade = 'Salvador') AND CPF LIKE '6%'

SELECT id_pagamento, DataPagamento, Valor, Status
FROM TabelaClientes
WHERE 
DataPagamento BETWEEN '2023-01-01' AND '2023-12-31' 
AND Valor BETWEEN 500 AND 1000

SELECT id_cliente, Pontuacao,  Fonte
FROM TabelaClientes
WHERE NOT (Pontuacao > 700)

SELECT UPPER(Nome) AS NomeMaiusculo
FROM TabelaClientes

SELECT LOWER(Nome) AS NomeMinusculo
FROM TabelaClientes

SELECT 
CONCAT(SUBSTRING(Nome,1,3), SUBSTRING(CPF, 1, 3)) AS Identificador
FROM TabelaClientes

SELECT Nome, LEN(Nome) AS Comprimento
FROM TabelaClientes

SELECT CONCAT(Nome," - ", Cargo) AS Nome_Completo_Cargo
FROM TabelaClientes

SELECT REPLACE(NomeDepartamento, 'Recursos Humanos', 'RH') AS Nome_Atualizado
FROM TabelaClientes

SELECT CONCAT(Tipo," - ", Status, " - $", Valor) AS DescricaoEmprestimo
FROM TabelaClientes

"""
SELECT LTRIM(RTRIM(Tipo)) + ' - ' + CAST(Status AS NVARCHAR) + ' - $' + CAST(Valor AS NVARCHAR) AS DescricaoEmprestimo
FROM TabelaEmprestimo; <- Exercicio em SQL Server
"""

SELECT id_pagamento, CONCAT(SUBSTRING(Status, 1, 3), id_pagamento) AS IdentificadorPagamento
FROM TabelaClientes 

"""
SELECT id_pagamento,
SUBSTRING(Status, 1, 3) + id_pagamento AS IdentificadorPagamento
FROM TabelaPagamentos; <- Exercicio em SQL Server
"""

SELECT id_score, Fonte, UPPER(REPLACE(REPLACE(Fonte,'Boa Vista','BOA'), 'Serasa', 'SER')) AS FonteAbreviada
FROM TabelaClientes

SELECT id_emprestimo, LTRIM(RTRIM(Tipo)) 
FROM TabelaClientes 