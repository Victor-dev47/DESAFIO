/* mostra tabelas existentes NO BD*/
SHOW TABLES;

/*buscar dados em determinada tabela*/
SELECT * FROM cliente;

SELECT nomeCliente,email,celular FROM cliente;

/* inserir dados em determinada tabela*/
INSERT INTO cliente
(nomeCliente,cpf,email,cidade,estado,cep,tipoLogradouro,nomeLogradouro,numero,complemento)
VALUES 
('Juquinha Simões','88845654125','jucasimoes@uol.com.br',
'Santos','SP','11077888','Rua','das Margaridas','50','ap.51'),
('Mariazinha Simões','25874158263','mariasimoes@bol.com.br',
'Santos','SP','110778886',' rua','das margaridas','50','ap.51'),

INSERT INTO cliente
(nomeCliente,cpf,email,cidade,estado,cep,tipoLogradouro,nomeLogradouro,numero,complemento)
VALUES 
('juquinha filho','74185296541','jucafilho@bol.com.br',
'Cubatao','SP','11077856',' rua','das graças','14','ap.27'),

INSERT INTO cliente
(nomeCliente,cpf,email,cidade,estado,cep,tipoLogradouro,nomeLogradouro,numero,complemento)
VALUES 
('juquinha pai','85236987465','jucapai@bol.com.br',
'niteroi','RJ','11085202',' rua','das flores','31','ap.30');



/*Atualizar dados em determinada tabela*/

UPDATE cliente
SET celular = '13981048554'
WHERE idcliente = 1;

UPDATE cliente
SET celular = '13974606334'
WHERE idcliente = 2;

UPDATE cliente
SET celular = '13974606321'
WHERE idcliente = 7;

UPDATE cliente
SET celular = '13974606300'
WHERE idcliente = 8;

/*alterando email e celular*/
UPDATE cliente
SET celular='1299720099',
	email='amigos@gmail.com'
	WHERE idcliente=7
	
/*busca com filtro*/
SELECT nomeCliente,email,cidade,estado  FROM cliente
WHERE Estado='SP'
SELECT nomeCliente,email,cidade,estado  FROM cliente
WHERE CIDADE='Santos'
SELECT nomeCliente,email,cidade,estado  FROM cliente
WHERE cidade='Santos' OR cidade='cubatão'

/*BUSCAR ORDENADA*/
SELECT nomeCliente,cidade FROM cliente
ORDER BY nomeCLiente DESC

/*BUSCAR ORDENADA*/
SELECT nomeCliente,cidade FROM cliente
ORDER BY nomeCLiente ASC

/*trazer os clientes de sp em ordem alfabetica por nome de A a Z*/
/*BUSCAR ORDENADA*/
SELECT nomeCliente,estado FROM cliente
WHERE estado ='SP' 
ORDER BY nomeCliente ASC

/*excluir dados de determinada tabela */
DELETE FROM cliente 
WHERE cidade='santos' AND 'cubatao'
DELETE FROM cliente 
WHERE idCliente>6 AND idCliente<10
DELETE FROM cliente 
WHERE idCliente=6

INSERT INTO contatotelefonico (idcliente, ddi,ddd, numero)
VALUES 
(1,'55','13','988776655'),
(2,'55','13','988020255'),
(7,'55','21','922156655');

ALTER TABLE contatotelefonico 

MODIFY idcontatotelefonico 

INT NOT NULL AUTO_INCREMENT;
 
SELECT nomeCLiente,ddi,ddd,contatotelefonico.numero
FROM cliente
INNER JOIN contatotelefonico 
ON cliente.idcliente = contatotelefonico.idCliente
 
 
 /* LISTAR nomedocliente,cidade,estado,telefone,nomePet*/
 
INSERT INTO animal
  (idCliente,nomeAnimal, especie, raca, peso, porte, sexo, anoNascimento, idCliente)
VALUES
  ('Juquinha pet','cachorro','vira-lata','3kg','medio','macho',2014, 1),
  ('Angela','gato','tricolor','4kg','medio','femea',2023, 2),
  ('bob','rato','nao consta','1kg','pequeno','macho',2024, 7);
SELECT nomeCliente, ddi, ddd, contatotelefonico.numero, cidade, estado, nomeAnimal
FROM cliente
INNER JOIN contatotelefonico
ON cliente.idcliente = contatotelefonico.idcliente
INNER JOIN animal
ON cliente.idcliente = animal.idCliente
veterinário




