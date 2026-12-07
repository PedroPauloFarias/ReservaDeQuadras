-- Executar no mesmo schema em que a tabela PESSOA já existe.
-- Este script foi escrito para MySQL com suporte a CHECK constraints.

CREATE TABLE IF NOT EXISTS PESSOA (
    id BIGINT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    CONSTRAINT pk_pessoa PRIMARY KEY (id)
) ENGINE = InnoDB;

CREATE TABLE QUADRA (
    id BIGINT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    tipo_piso VARCHAR(50) NOT NULL,
    modalidade VARCHAR(50) NOT NULL,
    valor_por_hora DECIMAL(10, 2) NOT NULL,
    ativa BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT pk_quadra PRIMARY KEY (id)
) ENGINE = InnoDB;

CREATE TABLE RESERVA (
    id BIGINT NOT NULL AUTO_INCREMENT,
    pessoa_id BIGINT NOT NULL,
    quadra_id BIGINT NOT NULL,
    data_hora_inicio TIMESTAMP NOT NULL,
    data_hora_fim TIMESTAMP NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT pk_reserva PRIMARY KEY (id),
    CONSTRAINT fk_reserva_pessoa
        FOREIGN KEY (pessoa_id) REFERENCES PESSOA (id),
    CONSTRAINT fk_reserva_quadra
        FOREIGN KEY (quadra_id) REFERENCES QUADRA (id),
    CONSTRAINT chk_reserva_status
        CHECK (status IN ('PENDENTE', 'CONFIRMADA', 'CANCELADA'))
) ENGINE = InnoDB;

CREATE INDEX idx_reserva_quadra_horario
    ON RESERVA (quadra_id, data_hora_inicio, data_hora_fim);
