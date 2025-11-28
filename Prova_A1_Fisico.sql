CREATE DATABASE clinica;
USE clinica;

CREATE TABLE plano (
    id_plano INT PRIMARY KEY AUTO_INCREMENT,
    nome_plano VARCHAR(100) NOT NULL,
    tipo_plano VARCHAR(50),
    cobertura VARCHAR(200)
);

CREATE TABLE paciente (
    id_paciente INT PRIMARY KEY AUTO_INCREMENT,
    nome_paciente VARCHAR(100) NOT NULL,
    cpf_paciente VARCHAR(14) NOT NULL UNIQUE,
    telefone_paciente VARCHAR(20),
    data_nascimento_paciente DATE,
    plano_id INT,
    FOREIGN KEY (plano_id) REFERENCES plano(id_plano)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE medico (
    id_medico INT PRIMARY KEY AUTO_INCREMENT,
    nome_medico VARCHAR(100) NOT NULL,
    crm_medico VARCHAR(20) NOT NULL UNIQUE,
    especialidade VARCHAR(100),
    telefone_medico VARCHAR(20)
);

CREATE TABLE consulta (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    data_consulta DATE NOT NULL,
    hora_consulta TIME NOT NULL,
    medico_id INT NOT NULL,
    paciente_id INT NOT NULL,
    FOREIGN KEY (medico_id) REFERENCES medico(id_medico)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (paciente_id) REFERENCES paciente(id_paciente)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE exame (
    id_exame INT PRIMARY KEY AUTO_INCREMENT,
    nome_exame VARCHAR(100) NOT NULL,
    resultado_exame TEXT,
    consulta_id INT NOT NULL,
    FOREIGN KEY (consulta_id) REFERENCES consulta(id_consulta)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
