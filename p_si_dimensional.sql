CREATE TABLE Dim_Tempo (
    sk_tempo INT PRIMARY KEY,
    data_registro DATE NOT NULL,
    ano INT,
    mes INT,
    dia INT,
    hora TIME,
    turno VARCHAR(20) -- Ex: Manhã, Tarde, Noite, Madrugada
);

CREATE TABLE Dim_Unidade (
    sk_unidade INT PRIMARY KEY,
    nome_unidade VARCHAR(150) NOT NULL
);

CREATE TABLE Dim_Natureza (
    sk_natureza INT PRIMARY KEY,
    codigo_crime VARCHAR(20),
    descricao_crime VARCHAR(255),
    nivel_gravidade VARCHAR(20), -- Ex: Leve, Moderado, Grave
    indicador_urgencia VARCHAR(20) -- Ex: Normal, Urgente (Maria da Penha, Flagrante)
);


CREATE TABLE Dim_Situacao (
    sk_situacao INT PRIMARY KEY,
    descricao_situacao VARCHAR(150),
    nivel_atencao VARCHAR(50) -- Ex: Atenção Plena, Arquivado, Aguardando Juiz
);

CREATE TABLE Dim_Servidor (
    sk_servidor INT PRIMARY KEY,
    nome_servidor VARCHAR(150),
    cargo VARCHAR(50) -- Ex: Delegado, Escrivão, Agente
);

CREATE TABLE Dim_Envolvido (
    sk_envolvido INT PRIMARY KEY,
    nome_envolvido VARCHAR(150),
    papel_no_procedimento VARCHAR(50) -- Ex: Vítima, Autor, Testemunha, Envolvido
);

CREATE TABLE Dim_Instauracao (
    sk_instauracao INT PRIMARY KEY,
    tipo_instauracao VARCHAR(100) -- Ex: Portaria, APF, Requisição do Juiz
);


CREATE TABLE Fato_BO (
    sk_fato_bo INT PRIMARY KEY,
    numero_procedimento VARCHAR(50) NOT NULL,
    
    fk_tempo INT,
    fk_unidade_registro INT,
    fk_natureza INT,
    fk_situacao INT,
    fk_delegado INT,
    fk_envolvido INT, 
    
    quantidade INT DEFAULT 1,
    
    CONSTRAINT fk_bo_tempo FOREIGN KEY (fk_tempo) REFERENCES Dim_Tempo(sk_tempo),
    CONSTRAINT fk_bo_unidade_reg FOREIGN KEY (fk_unidade_registro) REFERENCES Dim_Unidade(sk_unidade),
    CONSTRAINT fk_bo_natureza FOREIGN KEY (fk_natureza) REFERENCES Dim_Natureza(sk_natureza),
    CONSTRAINT fk_bo_situacao FOREIGN KEY (fk_situacao) REFERENCES Dim_Situacao(sk_situacao),
    CONSTRAINT fk_bo_delegado FOREIGN KEY (fk_delegado) REFERENCES Dim_Servidor(sk_servidor),
    CONSTRAINT fk_bo_envolvido FOREIGN KEY (fk_envolvido) REFERENCES Dim_Envolvido(sk_envolvido)
);

CREATE TABLE Fato_Inquerito (
    sk_fato_ip INT PRIMARY KEY,
    numero_procedimento VARCHAR(50) NOT NULL,
    tipo_inquerito VARCHAR(50),
    
    fk_tempo INT,
    fk_unidade_registro INT,   
    fk_unidade_apuracao INT,  
    fk_natureza INT,
    fk_situacao INT,
    fk_instauracao INT,       
    fk_delegado INT,          
    fk_escrivao INT,           
    fk_envolvido INT,
    
    
   	quantidade INT DEFAULT 1,
    
    CONSTRAINT fk_ip_tempo FOREIGN KEY (fk_tempo) REFERENCES Dim_Tempo(sk_tempo),
    CONSTRAINT fk_ip_unidade_reg FOREIGN KEY (fk_unidade_registro) REFERENCES Dim_Unidade(sk_unidade),
    CONSTRAINT fk_ip_unidade_apur FOREIGN KEY (fk_unidade_apuracao) REFERENCES Dim_Unidade(sk_unidade),
    CONSTRAINT fk_ip_natureza FOREIGN KEY (fk_natureza) REFERENCES Dim_Natureza(sk_natureza),
    CONSTRAINT fk_ip_situacao FOREIGN KEY (fk_situacao) REFERENCES Dim_Situacao(sk_situacao),
    CONSTRAINT fk_ip_instauracao FOREIGN KEY (fk_instauracao) REFERENCES Dim_Instauracao(sk_instauracao),
    CONSTRAINT fk_ip_delegado FOREIGN KEY (fk_delegado) REFERENCES Dim_Servidor(sk_servidor),
    CONSTRAINT fk_ip_escrivao FOREIGN KEY (fk_escrivao) REFERENCES Dim_Servidor(sk_servidor),
    CONSTRAINT fk_ip_envolvido FOREIGN KEY (fk_envolvido) REFERENCES Dim_Envolvido(sk_envolvido)
);