SELECT 
    c.codComanda,
    c.dataComanda,
    c.mesa,
    c.nomeCliente,
    ic.codComanda AS itemCodComanda,
    ca.nomeCafe,
    ca.descricao,
    ic.quantidade,
    ca.precoUnit,
    (ic.quantidade * ca.precoUnit) AS totalCafe
FROM COMANDA c
JOIN ITEM_COMANDA ic ON c.codComanda = ic.codComanda
JOIN CARDAPIO ca ON ic.codCardapio = ca.codCardapio
ORDER BY c.dataComanda, c.codComanda, ca.nomeCafe;
