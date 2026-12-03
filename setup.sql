CREATE DATABASE IF NOT EXISTS bancoTrabalhoPa;
USE bancoTrabalhoPa;
CREATE TABLE IF NOT EXISTS Asteroides (
  date DATE,
  id VARCHAR(255),
  id_neo_referencia VARCHAR(255),
  nome VARCHAR(255),
  data_aproximacao_maxima DATE,
  velocidade_relativa_em_kms DOUBLE,
  distancia_min_da_terra_em_km DOUBLE,
  diametro_estimado_em_km DOUBLE,
  corpo_orbitante VARCHAR(255),
  potencialmente_perigoso BOOL,
  nivel_ameaca VARCHAR(255),
  PRIMARY KEY (id, date)
);
CREATE TABLE IF NOT EXISTS configuracoes (configuracao VARCHAR(20) NOT NULL, valor VARCHAR(50) NOT NULL);
INSERT INTO configuracoes (configuracao, valor) VALUES ('periodo_grafico', 'mes');
-- Cadastre sua chave NASA separadamente: INSERT INTO configuracoes VALUES ('api_key', 'SUA_CHAVE');
CREATE TABLE IF NOT EXISTS opcoesDeOrdenacao (id INT AUTO_INCREMENT PRIMARY KEY, ordenacao VARCHAR(255) NOT NULL, texto VARCHAR(255) NOT NULL);
INSERT INTO opcoesDeOrdenacao (ordenacao, texto) VALUES
('diametro_estimado_em_km', 'Diâmetro estimado'), ('distancia_min_da_terra_em_km', 'Distância mínima'),
('data_aproximacao_maxima', 'Data de aproximação'), ('nivel_ameaca', 'Nível de ameaça'),
('nome', 'Nome'), ('potencialmente_perigoso', 'Perigoso'), ('velocidade_relativa_em_kms', 'Velocidade relativa');
CREATE TABLE IF NOT EXISTS opcoesDeFitro (id INT AUTO_INCREMENT PRIMARY KEY, filtro VARCHAR(255) NOT NULL, texto VARCHAR(255) NOT NULL);
INSERT INTO opcoesDeFitro (filtro, texto) VALUES
('diametro_estimado_em_km', 'Diâmetro estimado'), ('distancia_min_da_terra_em_km', 'Distância mínima'),
('nivel_ameaca', 'Nível de ameaça'), ('potencialmente_perigoso', 'Perigoso'), ('velocidade_relativa_em_kms', 'Velocidade relativa');
