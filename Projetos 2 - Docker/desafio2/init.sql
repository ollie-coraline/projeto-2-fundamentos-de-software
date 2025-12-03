-- init.sql
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO usuarios (nome, email) VALUES
('João Silva', 'joao@email.com'),
('Maria Souza', 'maria@email.com'),
('Carlos Santos', 'carlos@email.com')
ON CONFLICT (email) DO NOTHING;

CREATE TABLE IF NOT EXISTS pedidos (
    id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES usuarios(id),
    produto VARCHAR(100) NOT NULL,
    quantidade INTEGER DEFAULT 1,
    data_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO pedidos (usuario_id, produto, quantidade) VALUES
(1, 'Notebook', 1),
(1, 'Mouse', 2),
(2, 'Teclado', 1),
(3, 'Monitor', 1);