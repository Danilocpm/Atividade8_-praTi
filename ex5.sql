SELECT 
    c.dataComanda,
    SUM(ic.quantidade * ca.precoUnit) AS faturamentoDia
FROM COMANDA c
JOIN ITEM_COMANDA ic ON c.codComanda = ic.codComanda
JOIN CARDAPIO ca ON ic.codCardapio = ca.codCardapio
GROUP BY c.dataComanda
ORDER BY c.dataComanda;
