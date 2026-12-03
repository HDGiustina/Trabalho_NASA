# Nasa dos Pampas — Trabalho NASA

Aplicação desktop em Java Swing, feita em grupo para a faculdade, para consultar dados de aproximação de asteroides da API NeoWs da NASA. A interface permite atualizar dados, filtrar e ordenar resultados e visualizar gráficos; o projeto também apresenta uma classificação própria de ameaça baseada em diâmetro, velocidade e distância da Terra. A disciplina específica não está documentada no repositório.

## Tecnologias e estrutura

Java Swing, MySQL, API REST da NASA, Gson, MySQL Connector/J e JFreeChart. O projeto NetBeans está em `Trabalho_NASA/`; as bibliotecas usadas estão em `bibliotecas/`. A camada `Controller` consulta dados e coordena as telas, `DAL` acessa o banco, `Model` guarda modelos e regras, e `view` contém os formulários Swing.

## Como executar

1. Instale JDK 21, NetBeans e MySQL. O código usa APIs indisponíveis em Java 8, como `java.net.http` e `List.addFirst`.
2. Crie o banco e as tabelas necessárias a partir de `setup.sql`.
3. Abra `Trabalho_NASA/` como projeto NetBeans e, se o IDE pedir, associe os três JARs da pasta `bibliotecas/`. O arquivo de propriedades contém caminhos absolutos do computador usado no desenvolvimento e pode exigir esse ajuste local.
4. Configure a conexão de desenvolvimento em `Trabalho_NASA/src/Bd/BdConexao.java`. O código atual espera MySQL local, usuário `root` e senha vazia; não use esses dados fora de um ambiente isolado de teste.
5. Configure uma chave pessoal da API NASA na tabela `configuracoes`, em vez de reutilizar uma chave publicada no histórico do projeto.
6. Execute a classe principal `view.FrmHome` pelo NetBeans.

Este projeto depende de MySQL e da API externa. Compilar a interface não basta para usar a atualização de asteroides; a conexão e a chave precisam funcionar. As telas creditam os integrantes do grupo, e a contribuição individual de cada pessoa não está detalhada no código.
