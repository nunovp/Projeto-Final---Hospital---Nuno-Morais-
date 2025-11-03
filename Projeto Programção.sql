-- =======================================
-- CRIAÇÃO DA BASE DE DADOS
-- =======================================
CREATE DATABASE HospitalDB;
\c HospitalDB;
-- =======================================
-- TABELAS
-- =======================================
HOSPITAL
CREATE TABLE Hospital (
    id_hospital INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL
);
ENFERMARIA
CREATE TABLE Enfermaria (
    id_enfermaria PRIMARY KEY,
    sigla VARCHAR(10) NOT NULL,
    n_camas INT NOT NULL,
    id_hospital INT NOT NULL,
    FOREIGN KEY (id_hospital) REFERENCES Hospital(id_hospital)
);
PESSOA
CREATE TABLE Pessoa (
    id_pessoa PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    morada VARCHAR(150),
    telefone VARCHAR(20),
    bi VARCHAR(20) UNIQUE NOT NULL
);
INSTITUIÇÃO DE SEGURANÇA SOCIAL
CREATE TABLE Instituicao_Seguranca_Social (
    id_instituicao PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    morada VARCHAR(150)
);
EMPREGADO
CREATE TABLE Empregado (
    id_empregado PRIMARY KEY,
    id_pessoa INT UNIQUE NOT NULL,
    id_hospital INT NOT NULL,
    num_ordem INT NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    vencimento DECIMAL(10,2) NOT NULL,
    data_contrato DATE NOT NULL,
    id_instituicao INT,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    FOREIGN KEY (id_hospital) REFERENCES Hospital(id_hospital),
    FOREIGN KEY (id_instituicao) REFERENCES Instituicao_Seguranca_Social(id_instituicao)
);
MÉDICO
CREATE TABLE Medico (
    id_medico INT PRIMARY KEY,
    id_pessoa INT UNIQUE NOT NULL,
    especialidade VARCHAR(50) NOT NULL,
    miopia BOOLEAN,
    FOREIGN KEY (id_medico) REFERENCES Empregado(id_empregado)

);
ENFERMEIRO
CREATE TABLE Enfermeiro (
    id_enfermeiro INT PRIMARY KEY,
    FOREIGN KEY (id_enfermeiro) REFERENCES Empregado(id_empregado)
    id_pessoa INT UNIQUE NOT NULL,
);
EMPREGADO_ENFERMARIA 
CREATE TABLE Empregado_Enfermaria (
    id_empregado INT NOT NULL,
    id_enfermaria INT NOT NULL,
    funcao VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_empregado, id_enfermaria),
    FOREIGN KEY (id_empregado) REFERENCES Empregado(id_empregado),
    FOREIGN KEY (id_enfermaria) REFERENCES Enfermaria(id_enfermaria)
    
);
DOENTE
CREATE TABLE Doente (
    id_doente PRIMARY KEY,
    id_pessoa INT UNIQUE NOT NULL,
    id_hospital INT NOT NULL,
    nome VARCHAR(100) NOT NULL,
    num_doente INT NOT NULL,
    doenca_diagnosticada VARCHAR(100) NOT NULL,
    id_instituicao INT,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    FOREIGN KEY (id_hospital) REFERENCES Hospital(id_hospital),
    FOREIGN KEY (id_instituicao) REFERENCES Instituicao_Seguranca_Social(id_instituicao)
);
LABORATÓRIO
CREATE TABLE Laboratorio (
    id_laboratorio PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);
  ANÁLISE
CREATE TABLE Analise (
    id_analise PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    data DATE NOT NULL,
    resultado TEXT,
    id_doente INT NOT NULL,
    id_laboratorio INT NOT NULL,
    FOREIGN KEY (id_doente) REFERENCES Doente(id_doente),
    FOREIGN KEY (id_laboratorio) REFERENCES Laboratorio(id_laboratorio)
);


Insert Into HOSPITAL (id_hospital, nome, cidade) Values
(1, 'Hospital da Luz', 'Lisboa'),
(2, 'Hospital de São João', 'Porto');
(3, 'Hospital de Santa Maria', 'Lisboa');
(4, 'Hospital de Braga', 'Braga');
(5, 'Hospital de Coimbra', 'Coimbra');
(6, 'Hospital de Faro', 'Faro');
(7, 'Hospital de Évora', 'Évora');
(8, 'Hospital de Viseu', 'Viseu');
(9, 'Hospital de Aveiro', 'Aveiro');
(10, 'Hospital de Leiria', 'Leiria');

Insert Into Enfermaria (id_enfermaria, sigla, n_camas, id_hospital) Values
(1, 'A1', 20, 1),
(2, 'B1', 15, 1),
(3, 'C1', 25, 2),
(4, 'D1', 30, 2),
(5, 'E1', 10, 3),
(6, 'F1', 18, 3),
(7, 'G1', 22, 4),
(8, 'H1', 16, 4),
(9, 'I1', 14, 5),
(10, 'J1', 12, 5);

Insert Into PESSOA (id_pessoa, nome, morada, telefone, bi) Values
(1, 'João Silva', 'Rua A, 123, Lisboa', '912345678', '12345678A'),
(2, 'Maria Fernandes', 'Avenida B, 456, Porto', '923456789', '23456789B'),
(3, 'Carlos Oliveira', 'Travessa C, 789, Coimbra', '934567890', '34567890C'),
(4, 'Ana Costa', 'Largo D, 101, Faro', '945678901', '45678901D'),
(5, 'Pedro Santos', 'Rua E, 202, Braga', '956789012', '56789012E'),
(6, 'Sofia Almeida', 'Avenida F, 303, Évora', '967890123', '67890123F'),
(7, 'Rui Gomes', 'Travessa G, 404, Viseu', '978901234', '78901234G'),
(8, 'Inês Ribeiro', 'Largo H, 505, Aveiro', '989012345', '89012345H'),
(9, 'Miguel Carvalho', 'Rua I, 606, Leiria', '990123456', '90123456I'),
(10, 'Carla Martins', 'Avenida J, 707, Lisboa', '901234567', '01234567J');

Insert Into INSTITUIÇÃO DE SEGURANÇA SOCIAL (id_instituicao, nome, morada) Values
(1, 'Segurança Social Lisboa', 'Rua SS1, Lisboa'),
(2, 'Segurança Social Porto', 'Avenida SS2, Porto'),
(3, 'Segurança Social Coimbra', 'Travessa SS3, Coimbra'),
(4, 'Segurança Social Faro', 'Largo SS4, Faro'),
(5, 'Segurança Social Braga', 'Rua SS5, Braga'),
(6, 'Segurança Social Évora', 'Avenida SS6, Évora'),
(7, 'Segurança Social Viseu', 'Travessa SS7, Viseu'),
(8, 'Segurança Social Aveiro', 'Largo SS8, Aveiro'),
(9, 'Segurança Social Leiria', 'Rua SS9, Leiria'),
(10, 'Segurança Social Nacional', 'Avenida SS10, Lisboa');

Insert Into EMPREGADO (id_empregado, id_pessoa, id_hospital, num_ordem, categoria, vencimento, data_contrato, id_instituicao) Values
(1, 1, 1, 1001, 'Médico', 5000.00, '2020-01-15', 1),
(2, 2, 1, 1002, 'Enfermeiro', 3000.00, '2019-03-22', 1),
(3, 3, 2, 2001, 'Médico', 5200.00, '2018-07-30', 2),
(4, 4, 2, 2002, 'Enfermeiro', 3100.00, '2021-11-05', 2),
(5, 5, 3, 3001, 'Médico', 4800.00, '2017-05-18', 3),
(6, 6, 3, 3002, 'Enfermeiro', 2900.00, '2020-09-12', 3),
(7, 7, 4, 4001, 'Médico', 5100.00, '2016-02-25', 4),
(8, 8, 4, 4002, 'Enfermeiro', 3200.00, '2019-12-19', 4),
(9, 9, 5, 5001, 'Médico', 4950.00, '2018-08-14', 5),
(10, 10, 5, 5002, 'Enfermeiro', 3050.00, '2021-04-27', 5);

Insert Into MÉDICO (id_medico, especialidade, miopia) Values
(1, 'Cardiologia', FALSE),
(3, 'Neurologia', TRUE),
(5, 'Pediatria', FALSE),
(7, 'Ortopedia', TRUE),
(9, 'Dermatologia', FALSE); 
(10, 'Ginecologia', TRUE);
(2, 'Endocrinologia', FALSE);
(4, 'Psiquiatria', TRUE);
(6, 'Oncologia', FALSE);
(8, 'Gastroenterologia', TRUE);

Insert Into ENFERMEIRO (id_enfermeiro) Values
(2),
(4),
(6),
(8),
(10),
(1),
(3),
(5),
(7),
(9);

Insert Into EMPREGADO_ENFERMARIA (id_empregado, id_enfermaria, funcao) Values
(2, 1, 'Cuidados Gerais'),
(4, 2, 'Cuidados Intensivos'),
(6, 3, 'Assistência ao Paciente'),
(8, 4, 'Administração de Medicamentos'),
(10, 5, 'Suporte ao Médico');
(1, 6, 'Coordenação de Equipa'),
(3, 7, 'Monitorização de Sinais Vitais'),
(5, 8, 'Apoio em Procedimentos'),
(7, 9, 'Gestão de Equipamentos Médicos'),
(9, 10, 'Registo de Dados Clínicos');


Insert Into DOENTE (id_doente, id_pessoa, id_hospital, num_doente, doenca_diagnosticada, id_instituicao) Values
(1, 1, 1, 5001, 'Diabetes', 1),
(2, 2, 1, 5002, 'Hipertensão', 1),
(3, 3, 2, 6001, 'Asma', 2),
(4, 4, 2, 6002, 'Artrite', 2),
(5, 5, 3, 7001, 'Depressão', 3),
(6, 6, 3, 7002, 'Anemia', 3),
(7, 7, 4, 8001, 'Gripe', 4),
(8, 8, 4, 8002, 'Bronquite', 4),
(9, 9, 5, 9001, 'Obesidade', 5),
(10, 10, 5, 9002, 'Osteoporose', 5);

Insert Into LABORATÓRIO (id_laboratorio, nome) Values
(1, 'LabClin Lisboa'),
(2, 'LabSaúde Porto'),
(3, 'LabVida Coimbra'),
(4, 'LabBem Faro'),
(5, 'LabCura Braga'),
(6, 'LabTeste Évora'),
(7, 'LabAnálise Viseu'),
(8, 'LabCheck Aveiro'),
(9, 'LabDiagnóstico Leiria'),
(10, 'LabExames Nacional');

Insert Into ANÁLISE (id_analise, tipo, data, resultado, id_doente, id_laboratorio) Values
(1, 'Sangue', '2023-01-15', 'Normal', 1, 1),
(2, 'Urina', '2023-02-20', 'Infecção', 2, 2),
(3, 'Fezes', '2023-03-10', 'Parasitas', 3, 3),
(4, 'Colesterol', '2023-04-05', 'Elevado', 4, 4),
(5, 'Glicose', '2023-05-12', 'Normal', 5, 5),
(6, 'Hemograma', '2023-06-18', 'Anemia Leve', 6, 6),
(7, 'TSH', '2023-07-22', 'Normal', 7, 7),
(8, 'Creatinina', '2023-08-30', 'Elevada', 8, 8),
(9, 'Ácido Úrico', '2023-09-14', 'Normal', 9, 9),
(10, 'PCR', '2023-10-25', 'Inflamação Moderada', 10, 10);



SELECT nome, categoria, vencimento
FROM Empregado
ORDER BY vencimento DESC;
Lista os empregados por ordem decrescente de salário.

SELECT d.id_doente, p.nome, d.doenca_diagnosticada
FROM Doente d
INNER JOIN Pessoa p ON d.id_pessoa = p.id_pessoa;
Junta os dados dos doentes com os nomes das pessoas.


SELECT nome, telefone
FROM Pessoa
WHERE nome LIKE 'Maria';
Encontra pessoas cujo nome começa por "Maria".


SELECT e.sigla, e.n_camas, h.nome AS hospital
FROM Enfermaria e
INNER JOIN Hospital h ON e.id_hospital = h.id_hospital;
Mostra as enfermarias com o nome do hospital correspondente.



SELECT nome, categoria, data_contrato
FROM Empregado
ORDER BY data_contrato DESC;
Lista os empregados por ordem de contratação mais recente.


SELECT p.nome, m.especialidade
FROM Medico m
INNER JOIN Empregado e ON m.id_medico = e.id_empregado
INNER JOIN Pessoa p ON e.id_pessoa = p.id_pessoa;
Junta médico, empregado e pessoa para mostrar nome e especialidade.



SELECT a.tipo, a.data, p.nome AS doente
FROM Analise a
INNER JOIN Doente d ON a.id_doente = d.id_doente
INNER JOIN Pessoa p ON d.id_pessoa = p.id_pessoa
WHERE a.resultado LIKE 'Normal';
Mostra análises com resultado "Normal" e o nome do doente.


SELECT h.nome AS hospital, COUNT(e.id_empregado) AS total_empregados
FROM Empregado e
INNER JOIN Hospital h ON e.id_hospital = h.id_hospital
GROUP BY h.nome;


SELECT 
    MAX(vencimento) AS maior_vencimento,
    MIN(vencimento) AS menor_vencimento,
    AVG(vencimento) AS media_vencimento,
    SUM(vencimento) AS total_vencimento,
    COUNT(*) AS total_empregados
FROM Empregado;


SELECT nome, categoria, vencimento
FROM Empregado
WHERE vencimento > (
    SELECT AVG(vencimento)
    FROM Empregado
);


SELECT 
    p.nome AS doente,
    a.tipo AS tipo_analise,
    a.data,
    a.resultado,
    l.nome AS laboratorio,
    h.nome AS hospital
FROM Analise a
INNER JOIN Doente d ON a.id_doente = d.id_doente
INNER JOIN Pessoa p ON d.id_pessoa = p.id_pessoa
INNER JOIN Laboratorio l ON a.id_laboratorio = l.id_laboratorio
INNER JOIN Hospital h ON d.id_hospital = h.id_hospital
WHERE a.resultado LIKE 'Normal' AND a.data >= '2023-01-01';
