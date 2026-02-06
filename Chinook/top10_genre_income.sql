SELECT g.Name, SUM(i.Total) AS total
FROM Invoice i
JOIN InvoiceLine il ON i.InvoiceId=il.InvoiceId 
JOIN Track t ON il.TrackId = t.TrackId 
JOIN Genre g ON g.GenreId =t.GenreId 
GROUP BY g.Name
ORDER BY total DESC
LIMIT 10;