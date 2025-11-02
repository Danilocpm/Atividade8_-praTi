SELECT 
    c.codComanda,
    c.dataComanda,
    c.mesa,
    c.nomeCliente,
    SUM(ic.quantidade * ca.precoUnit) AS totalComanda
FROM COMANDA c
JOIN ITEM_COMANDA ic ON c.codComanda = ic.codComanda
JOIN CARDAPIO ca ON ic.codCardapio = ca.codCardapio
GROUP BY c.codComanda, c.dataComanda, c.mesa, c.nomeCliente
HAVING COUNT(ic.codCardapio) > 1
ORDER BY c.dataComanda;
