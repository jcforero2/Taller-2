-- Punto 2: Las 3 listas de reproducción más costosas
SELECT 
    lr.Nombre AS Lista,
    SUM(c.Precio_unitario) AS Precio_Total
FROM Listas_reproduccion lr
JOIN Canciones_lista cl ON lr.Id = cl.Lista_id
JOIN Canciones c ON cl.Cancion_id = c.Id
GROUP BY lr.Nombre
ORDER BY Precio_Total DESC
FETCH FIRST 3 ROWS ONLY;
--Punto 3: canciones que NO están en ninguna lista y están en formato AAC
SELECT 
  c.Id,
  c.Nombre AS Titulo_Cancion,
  tm.Nombre AS Medio,
  al.Titulo AS Album,
  ar.Nombre AS Artista
FROM Canciones c
LEFT JOIN Canciones_lista cl ON c.Id = cl.Cancion_id
JOIN Tipos_medio tm ON c.Medio_id = tm.Id
LEFT JOIN Albumes al ON c.Album_id = al.Id
LEFT JOIN Artistas ar ON al.Artista_id = ar.Id
WHERE cl.Cancion_id IS NULL
  AND tm.Nombre = 'AAC audio file'
ORDER BY c.Nombre;
-- Punto 4: Artistas con más de 5 álbumes
SELECT 
    ar.Nombre AS Artista,
    COUNT(DISTINCT al.Id) AS Num_Albumes,
    ROUND(AVG(c.Precio_unitario), 2) AS Precio_Promedio
FROM Artistas ar
JOIN Albumes al ON ar.Id = al.Artista_id
JOIN Canciones c ON al.Id = c.Album_id
GROUP BY ar.Nombre
HAVING COUNT(DISTINCT al.Id) > 5
ORDER BY Num_Albumes DESC, Precio_Promedio DESC;

