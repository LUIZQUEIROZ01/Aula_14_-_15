create DATABASE aula14;
use aula14;

create table departamento (
id INTEGER PRIMARY KEY auto_increment NOT NULL,
nome VARCHAR (255)
);

create table funcionario (
id INTEGER PRIMARY KEY auto_increment NOT NULL,
nome VARCHAR (100),
salario DECIMAL (10,2),
id_departamento INTEGER,
FOREIGN KEY (id_departamento) references departamento (id)
);

create table dependente (
id INTEGER PRIMARY KEY auto_increment NOT NULL,
nome VARCHAR (100),
id_funcionario INTEGER,
FOREIGN KEY (id_funcionario) references funcionario (id)
);

insert into departamento (nome) VALUES
('RH'),
('TI'),
('Financeiro'),
('Logístico'),
('Administrativo');

insert into funcionario (nome, salario, id_departamento) VALUES
('Alberta', 1621.00, 1),
('Boberto', 2300.00, 4),
('Cassandra', 1621.00, 5),
('Danilo', 3600.00, 3),
('Edineuza', 3500.00, 3);

insert into dependente (nome, id_funcionario) VALUES
('Zask', 3),
('Yasmin', 3),
('Xuxa', 2),
('William', 1),
('Vinicius', 1);
insert into dependente (nome, id_funcionario) VALUES
('Tiago', 3);

# EXERCÍCIOS #
# Apresente os funcionários que possuem mais do que 2 dependentes #
create VIEW vw_Fun_mais_de_dois AS 
SELECT funcionario.nome nome_func, COUNT(dependente.id) AS dependentes
FROM funcionario
INNER JOIN dependente
ON funcionario.id = dependente.id_funcionario
GROUP BY nome_func
HAVING COUNT(dependente.id) > 2;

# Mostre os departamentos e os respectivos funcionários em ordem alfabética #
CREATE VIEW vw_departamento_funcionario AS
SELECT departamento.nome Dep, funcionario.nome Fun
FROM departamento
INNER JOIN funcionario
ON departamento.id = funcionario.id_departamento
ORDER BY Fun ASC;

# Listar os funcionários que possuem dependentes e os que não possuem #
CREATE VIEW vw_funcionarios_total_dependentes AS
SELECT  funcionario.nome Fun, COUNT(dependente.id) AS Depen
FROM funcionario
LEFT JOIN dependente
ON funcionario.id = dependente.id_funcionario
GROUP BY Fun;

# Mostre a média salarial dos departamentos #
CREATE VIEW vw_media_salario_departamento AS
SELECT departamento.nome Department, AVG(funcionario.salario) AS media_salarial
FROM departamento
INNER JOIN funcionario
ON departamento.id = funcionario.id_departamento
GROUP BY Department;

# Listar os departamentos que possuem e não possuem funcionários #
CREATE VIEW vw_departamentos_e_funcionarios AS
SELECT departamento.nome Department, COUNT(funcionario.id) AS funcionarios
FROM departamento
LEFT JOIN funcionario
ON departamento.id = funcionario.id_departamento
GROUP BY Department;

# Quanto a empresa paga por mês de salários? #
CREATE VIEW vw_gasto_mensal_total AS
SELECT SUM(funcionario.salario) AS Gasto_mensal
FROM funcionario;

# Quanto custa cada setor? #
CREATE VIEW vw_custo_cada_setor AS
SELECT departamento.nome Department, SUM(funcionario.salario) AS Custo
FROM departamento
LEFT JOIN funcionario
ON departamento.id = funcionario.id_departamento
GROUP BY Department;

# AULA 15 - VIEWS #

SELECT * FROM vw_Fun_mais_de_dois;
SELECT * FROM vw_departamento_funcionario;
SELECT * FROM vw_funcionarios_total_dependentes;
SELECT * FROM vw_media_salario_departamento;
SELECT * FROM vw_departamentos_e_funcionarios;
SELECT * FROM vw_gasto_mensal_total;
SELECT * FROM vw_custo_cada_setor;



