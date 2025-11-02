CARDAPIO(
   codCardapio INT PRIMARY KEY,
   nomeCafe VARCHAR(100) UNIQUE,
   descricao VARCHAR(255),
   precoUnit DECIMAL(10,2)
);

COMANDA(
   codComanda INT PRIMARY KEY,
   dataComanda DATE,
   mesa INT,
   nomeCliente VARCHAR(100)
);

ITEM_COMANDA(
   codComanda INT,
   codCardapio INT,
   quantidade INT,
   PRIMARY KEY (codComanda, codCardapio),
   FOREIGN KEY (codComanda) REFERENCES COMANDA(codComanda),
   FOREIGN KEY (codCardapio) REFERENCES CARDAPIO(codCardapio)
);
