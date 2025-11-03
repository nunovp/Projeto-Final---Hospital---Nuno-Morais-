CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Hospital (
    id_hospital INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL
);

CREATE TABLE Enfermaria (
    id_enfermaria INT PRIMARY KEY,
    sigla VARCHAR(10) NOT NULL,
    n_camas INT NOT NULL,
    id_hospital INT NOT NULL,
    FOREIGN KEY (id_hospital) REFERENCES Hospital(id_hospital)
);

CREATE TABLE Pessoa (
    id_pessoa INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    morada VARCHAR(150),
    telefone VARCHAR(20),
    bi VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Instituicao_Seguranca_Social (
    id_instituicao INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    morada VARCHAR(150)
);

CREATE TABLE Empregado (
    id_empregado INT PRIMARY KEY,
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

CREATE TABLE Medico (
    id_medico INT PRIMARY KEY,
    id_pessoa INT UNIQUE NOT NULL,
    especialidade VARCHAR(50) NOT NULL,
    miopia BOOLEAN,
    FOREIGN KEY (id_medico) REFERENCES Empregado(id_empregado)
);

CREATE TABLE Enfermeiro (
    id_enfermeiro INT PRIMARY KEY,
    id_pessoa INT UNIQUE NOT NULL,
    FOREIGN KEY (id_enfermeiro) REFERENCES Empregado(id_empregado)
);

CREATE TABLE Empregado_Enfermaria (
    id_empregado INT NOT NULL,
    id_enfermaria INT NOT NULL,
    funcao VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_empregado, id_enfermaria),
    FOREIGN KEY (id_empregado) REFERENCES Empregado(id_empregado),
    FOREIGN KEY (id_enfermaria) REFERENCES Enfermaria(id_enfermaria)
);

CREATE TABLE Doente (
    id_doente INT PRIMARY KEY,
    id_pessoa INT UNIQUE NOT NULL,
    id_hospital INT NOT NULL,
    num_doente INT NOT NULL,
    doenca_diagnosticada VARCHAR(100) NOT NULL,
    id_instituicao INT,
    FOREIGN KEY (id_pessoa) REFERENCES Pessoa(id_pessoa),
    FOREIGN KEY (id_hospital) REFERENCES Hospital(id_hospital),
    FOREIGN KEY (id_instituicao) REFERENCES Instituicao_Seguranca_Social(id_instituicao)
);

CREATE TABLE Laboratorio (
    id_laboratorio INT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE Analise (
    id_analise INT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    data DATE NOT NULL,
    resultado TEXT,
    id_doente INT NOT NULL,
    id_laboratorio INT NOT NULL,
    FOREIGN KEY (id_doente) REFERENCES Doente(id_doente),
    FOREIGN KEY (id_laboratorio) REFERENCES Laboratorio(id_laboratorio)
);

INSERT INTO Hospital (id_hospital, nome, cidade) VALUES
(1, 'Hospital da Luz', 'Lisboa'),
(2, 'Hospital de São João', 'Porto'),
(3, 'Hospital de Santa Maria', 'Lisboa'),
(4, 'Hospital de Braga', 'Braga'),
(5, 'Hospital de Coimbra', 'Coimbra'),
(6, 'Hospital de Faro', 'Faro'),
(7, 'Hospital de Évora', 'Évora'),
(8, 'Hospital de Viseu', 'Viseu'),
(9, 'Hospital de Aveiro', 'Aveiro'),
(10, 'Hospital de Leiria', 'Leiria');

INSERT INTO Enfermaria (id_enfermaria, sigla, n_camas, id_hospital) VALUES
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

INSERT INTO Pessoa (id_pessoa, nome, morada, telefone, bi) VALUES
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

INSERT INTO Instituicao_Seguranca_Social (id_instituicao, nome, morada) VALUES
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

INSERT INTO Empregado (id_empregado, id_pessoa, id_hospital, num_ordem, categoria, vencimento, data_contrato, id_instituicao) VALUES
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

INSERT INTO Medico (id_medico, id_pessoa, especialidade, miopia) VALUES
(1, 1, 'Cardiologia', FALSE),
(2, 2, 'Endocrinologia', FALSE),
(3, 3, 'Neurologia', TRUE),
(4, 4, 'Psiquiatria', TRUE),
(5, 5, 'Pediatria', FALSE),
(6, 6, 'Dermatologia', TRUE),
(7, 7, 'Oncologia', FALSE),
(8, 8, 'Ginecologia', TRUE),
(9, 9, 'Ortopedia', FALSE),
(10, 10, 'Oftalmologia', TRUE);


INSERT INTO Enfermeiro (id_enfermeiro, id_pessoa) VALUES
(2, 2),
(4, 4),
(6, 6),
(8, 8),
(10, 10),
(1, 1),
(3, 3),
(5, 5),
(7, 7),
(9, 9);

INSERT INTO Empregado_Enfermaria (id_empregado, id_enfermaria, funcao) VALUES
(2, 1, 'Cuidados Gerais'),
(4, 2, 'Cuidados Intensivos'),
(6, 3, 'Assistência ao Paciente'),
(8, 4, 'Administração de Medicamentos'),
(10, 5, 'Suporte ao Médico'),
(1, 6, 'Coordenação de Equipa'),
(3, 7, 'Monitorização de Sinais Vitais'),
(5, 8, 'Apoio em Procedimentos'),
(7, 9, 'Gestão de Equipamentos Médicos'),
(9, 10, 'Registo de Dados Clínicos');

INSERT INTO Doente (id_doente, id_pessoa, id_hospital, num_doente, doenca_diagnosticada, id_instituicao) VALUES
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

INSERT INTO Laboratorio (id_laboratorio, nome) VALUES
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

INSERT INTO Analise (id_analise, tipo, data, resultado, id_doente, id_laboratorio) VALUES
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
