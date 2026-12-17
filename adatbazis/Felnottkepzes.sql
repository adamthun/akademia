-- Felnőttképző központ. A 4. lecke utáni állapot. Futtasd új, üres SQLite-adatbázisban.
PRAGMA foreign_keys=ON;
CREATE TABLE Resztvevok(ResztvevoID TEXT PRIMARY KEY NOT NULL,Nev TEXT NOT NULL,Varos TEXT);
CREATE TABLE Oktatok(OktatoID TEXT PRIMARY KEY NOT NULL,OktatoNev TEXT NOT NULL);
CREATE TABLE Kurzusok(Kod TEXT PRIMARY KEY NOT NULL,Cim TEXT NOT NULL,OktatoID TEXT NOT NULL REFERENCES Oktatok(OktatoID),Terem TEXT NOT NULL,Ferohely INTEGER NOT NULL CHECK(Ferohely>0),DijFt INTEGER NOT NULL CHECK(DijFt>=0));
CREATE TABLE Jelentkezesek(Sorszam TEXT PRIMARY KEY NOT NULL,ResztvevoID TEXT NOT NULL REFERENCES Resztvevok(ResztvevoID),Kod TEXT NOT NULL REFERENCES Kurzusok(Kod),Allapot TEXT NOT NULL CHECK(Allapot IN('Felvéve','Várólista','Lemondta')),UNIQUE(ResztvevoID,Kod));
INSERT INTO Resztvevok VALUES
('R01', 'Barta Anna', 'Szeged'),
('R02', 'Dávid Péter', 'Budapest'),
('R03', 'Fodor Kata', 'Pécs'),
('R04', 'Kiss Márk', 'Budapest'),
('R05', 'Varga Lili', 'Pécs'),
('R06', 'Simon Dóra', 'Szeged'),
('R07', 'Balogh Áron', 'Vác'),
('R08', 'Kelemen Nóra', 'Budapest');
INSERT INTO Oktatok VALUES
('O01', 'Szabó Júlia'),
('O02', 'Fekete Bence'),
('O03', 'Takács Éva');
INSERT INTO Kurzusok VALUES
('K01', 'Portréfotózás', 'O01', 'Stúdió', 4, 18000),
('K02', 'Olasz főzőkurzus', 'O02', 'Tankonyha', 3, 24000),
('K03', 'Kenyérsütés', 'O02', 'Pékműhely', 5, 12000),
('K04', 'Kerámia', 'O03', 'Alkotóterem', 4, 14000);
INSERT INTO Jelentkezesek VALUES
('J01', 'R01', 'K01', 'Felvéve'),
('J02', 'R01', 'K02', 'Felvéve'),
('J03', 'R02', 'K01', 'Felvéve'),
('J04', 'R02', 'K03', 'Felvéve'),
('J05', 'R03', 'K01', 'Felvéve'),
('J06', 'R04', 'K02', 'Felvéve'),
('J07', 'R04', 'K03', 'Lemondta'),
('J08', 'R05', 'K02', 'Felvéve'),
('J09', 'R06', 'K02', 'Várólista'),
('J10', 'R06', 'K03', 'Felvéve'),
('J11', 'R07', 'K01', 'Lemondta'),
('J12', 'R07', 'K02', 'Várólista'),
('J13', 'R08', 'K01', 'Felvéve');
