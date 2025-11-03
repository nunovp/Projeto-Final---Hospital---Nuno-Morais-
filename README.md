# Projeto-Final---Hospital---Nuno-Morais-

Este projeto consiste na criação de uma base de dados HospitalDB, que modela a estrutura de um sistema hospitalar. Inclui tabelas para hospitais, enfermarias, pessoas, empregados, doentes, laboratórios, análises clínicas e respetivas relações.

Estrutura do Projeto
1. Criação da Base de Dados
CREATE DATABASE HospitalDB;
\c HospitalDB;


 Hospital

Armazena informações sobre os hospitais.
| Coluna      | Tipo         | Descrição               |
| ----------- | ------------ | ----------------------- |
| id_hospital | INT (PK)     | Identificador único     |
| nome        | VARCHAR(100) | Nome do hospital        |
| cidade      | VARCHAR(100) | Localização do hospital |

Enfermaria

Contém os dados das enfermarias associadas a cada hospital.
| Coluna        | Tipo        | Descrição                  |
| ------------- | ----------- | -------------------------- |
| id_enfermaria | INT (PK)    | Identificador único        |
| sigla         | VARCHAR(10) | Código da enfermaria       |
| n_camas       | INT         | Número de camas            |
| id_hospital   | INT (FK)    | Relacionado com `Hospital` |

Pessoa

Regista as informações pessoais de indivíduos (empregados ou doentes).
| Coluna    | Tipo                 | Descrição             |
| --------- | -------------------- | --------------------- |
| id_pessoa | INT (PK)             | Identificador único   |
| nome      | VARCHAR(100)         | Nome completo         |
| morada    | VARCHAR(150)         | Endereço              |
| telefone  | VARCHAR(20)          | Contacto telefónico   |
| bi        | VARCHAR(20) (UNIQUE) | Bilhete de Identidade |


Instituicao_Seguranca_Social

Entidades da segurança social associadas a empregados e doentes.
| Coluna         | Tipo         | Descrição           |
| -------------- | ------------ | ------------------- |
| id_instituicao | INT (PK)     | Identificador único |
| nome           | VARCHAR(100) | Nome da instituição |
| morada         | VARCHAR(150) | Endereço            |


Empregado

Contém os dados dos empregados hospitalares.
| Coluna         | Tipo             | Descrição                  |
| -------------- | ---------------- | -------------------------- |
| id_empregado   | INT (PK)         | Identificador único        |
| id_pessoa      | INT (FK, UNIQUE) | Relacionado com `Pessoa`   |
| id_hospital    | INT (FK)         | Hospital onde trabalha     |
| num_ordem      | INT              | Número profissional        |
| categoria      | VARCHAR(50)      | Ex: Médico, Enfermeiro     |
| vencimento     | DECIMAL(10,2)    | Salário                    |
| data_contrato  | DATE             | Data de início             |
| id_instituicao | INT (FK)         | Segurança Social associada |

Medico

Subtipo de Empregado, com especialidade médica.
| Coluna        | Tipo         | Descrição                 |
| ------------- | ------------ | ------------------------- |
| id_medico     | INT (PK, FK) | Identificador (empregado) |
| id_pessoa     | INT (UNIQUE) | Pessoa associada          |
| especialidade | VARCHAR(50)  | Ex: Cardiologia           |
| miopia        | BOOLEAN      | Informação adicional      |

Enfermeiro

Subtipo de Empregado.
| Coluna        | Tipo         | Descrição                 |
| ------------- | ------------ | ------------------------- |
| id_enfermeiro | INT (PK, FK) | Identificador (empregado) |
| id_pessoa     | INT (UNIQUE) | Pessoa associada          |

Empregado_Enfermaria

Tabela de junção entre empregados e enfermarias.
| Coluna          | Tipo                          | Descrição            |
| --------------- | ----------------------------- | -------------------- |
| id_empregado    | INT (FK)                      | Empregado associado  |
| id_enfermaria   | INT (FK)                      | Enfermaria associada |
| funcao          | VARCHAR(50)                   | Função exercida      |
| **PRIMARY KEY** | (id_empregado, id_enfermaria) |                      |



Doente

Contém informações sobre os pacientes.
| Coluna               | Tipo             | Descrição                  |
| -------------------- | ---------------- | -------------------------- |
| id_doente            | INT (PK)         | Identificador único        |
| id_pessoa            | INT (FK, UNIQUE) | Pessoa associada           |
| id_hospital          | INT (FK)         | Hospital onde é tratado    |
| num_doente           | INT              | Número do paciente         |
| doenca_diagnosticada | VARCHAR(100)     | Diagnóstico médico         |
| id_instituicao       | INT (FK)         | Segurança Social associada |

Laboratorio

Informações sobre os laboratórios clínicos.
| Coluna         | Tipo         | Descrição           |
| -------------- | ------------ | ------------------- |
| id_laboratorio | INT (PK)     | Identificador único |
| nome           | VARCHAR(100) | Nome do laboratório |


Analise

Regista as análises laboratoriais realizadas.
| Coluna         | Tipo        | Descrição               |
| -------------- | ----------- | ----------------------- |
| id_analise     | INT (PK)    | Identificador único     |
| tipo           | VARCHAR(50) | Tipo de análise         |
| data           | DATE        | Data da realização      |
| resultado      | TEXT        | Resultado obtido        |
| id_doente      | INT (FK)    | Doente associado        |
| id_laboratorio | INT (FK)    | Laboratório responsável |



O script inclui INSERT INTO para povoar todas as tabelas com dados de exemplo, incluindo:

10 hospitais

10 enfermarias

10 pessoas

10 instituições de segurança social

10 empregados (5 médicos, 5 enfermeiros)

10 doentes

10 laboratórios

10 análises clínicas


4. Consultas SQL (Queries)


Desenvolvido por Nuno Vale & Tiago Morais 
Projeto de Base de Dados — HospitalDB

