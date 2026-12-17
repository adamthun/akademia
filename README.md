# Akadémiák

**[Közös nyitóoldal](https://adamthun.github.io/akademia/)**

A tananyagok bejelentkezés nélkül megnyithatók. Az egyes akadémiák a saját címükön is megoszthatók.

## Elérhető tananyagok

- [Adatbázis-akadémia – Access és SQL kezdőknek](https://adamthun.github.io/akademia/adatbazis/) · 12 lecke, 20 gyakorlófeladat és 48 forrás. [Mintaadatok és használati útmutató](adatbazis/README.md)

## Új akadémia hozzáadása

1. Hozz létre az `adatbazis` mellett egy rövid, ékezet nélküli nevű mappát, benne az új tananyag `index.html` fájljával és a hozzá tartozó állományokkal.
2. A gyökérben lévő `index.html` fájlban másold le a teljes `<article class="academy" …>…</article>` elemet a következő tananyaghoz. Adj neki egyedi azonosítót, írd át a szöveget, a képet, a linkeket és a gyorshivatkozásokat. A megosztás listája ebből épül fel.
3. Ha a tananyag menti a haladást, adj neki külön `data-storage` kulcsot, állítsd be a leckeszámot a `data-total` mezőben, és igazítsd a `data-lesson` útvonalat az új tananyaghoz. A nyitóoldal a `done` tömböt és a `last` sorszámot olvassa. Más felépítés esetén hagyd el a `data-storage` attribútumot.
4. Az új tananyag fejlécében legyen visszalépési lehetőség a `../` címre. Ellenőrizd a nyitóoldalt, a közvetlen hivatkozásokat és a visszautat mobilon is.

A nyitóoldal statikus HTML, CSS és JavaScript. Külön fordítási lépés nincs. A közös fájlok az `assets` mappában vannak, a DM Sans betűtípus licence az [OFL.txt](assets/OFL.txt) fájlban olvasható.
