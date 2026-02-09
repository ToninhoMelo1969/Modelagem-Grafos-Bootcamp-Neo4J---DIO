// =========================
// Constraints (Neo4j 5+)
// =========================
CREATE CONSTRAINT user_id_unique IF NOT EXISTS
FOR (u:User) REQUIRE u.id IS UNIQUE;

CREATE CONSTRAINT movie_id_unique IF NOT EXISTS
FOR (m:Movie) REQUIRE m.id IS UNIQUE;

CREATE CONSTRAINT series_id_unique IF NOT EXISTS
FOR (s:Series) REQUIRE s.id IS UNIQUE;

CREATE CONSTRAINT actor_id_unique IF NOT EXISTS
FOR (a:Actor) REQUIRE a.id IS UNIQUE;

CREATE CONSTRAINT director_id_unique IF NOT EXISTS
FOR (d:Director) REQUIRE d.id IS UNIQUE;

CREATE CONSTRAINT genre_name_unique IF NOT EXISTS
FOR (g:Genre) REQUIRE g.name IS UNIQUE;

// =========================
// Seed: Users (10)
// =========================
UNWIND [
  {id:'U001', name:'Ana'},
  {id:'U002', name:'Bruno'},
  {id:'U003', name:'Carla'},
  {id:'U004', name:'Diego'},
  {id:'U005', name:'Evelyn'},
  {id:'U006', name:'Felipe'},
  {id:'U007', name:'Gabi'},
  {id:'U008', name:'Henrique'},
  {id:'U009', name:'Iris'},
  {id:'U010', name:'João'}
] AS row
MERGE (u:User {id: row.id})
SET u.name = row.name;

// =========================
// Seed: Genres
// =========================
UNWIND [
  {name:'Sci-Fi'},
  {name:'Drama'},
  {name:'Action'},
  {name:'Comedy'},
  {name:'Thriller'},
  {name:'Fantasy'}
] AS row
MERGE (g:Genre {name: row.name});

// =========================
// Seed: Movies (10)
// =========================
UNWIND [
  {id:'M001', title:'Nebula Run',         year:2020},
  {id:'M002', title:'Silent Harbor',      year:2019},
  {id:'M003', title:'Crimson Circuit',    year:2021},
  {id:'M004', title:'Paper Moons',        year:2018},
  {id:'M005', title:'Glass Horizon',      year:2022},
  {id:'M006', title:'Midnight Courier',   year:2017},
  {id:'M007', title:'Iron Orchard',       year:2016},
  {id:'M008', title:'Lunar Drift',        year:2023},
  {id:'M009', title:'Echoes of Monday',   year:2015},
  {id:'M010', title:'Velvet Thunder',     year:2024}
] AS row
MERGE (m:Movie {id: row.id})
SET m.title = row.title, m.year = row.year;

// =========================
// Seed: Series (10)
// =========================
UNWIND [
  {id:'S001', title:'Northbridge',        startYear:2021},
  {id:'S002', title:'Signal & Smoke',     startYear:2020},
  {id:'S003', title:'The Last Archive',   startYear:2019},
  {id:'S004', title:'City of Kites',      startYear:2018},
  {id:'S005', title:'Redwood Nights',     startYear:2022},
  {id:'S006', title:'Blue Frequency',     startYear:2023},
  {id:'S007', title:'Quantum Alley',      startYear:2024},
  {id:'S008', title:'The Hush Protocol',  startYear:2017},
  {id:'S009', title:'Marble & Ash',       startYear:2016},
  {id:'S010', title:'Sunken Atlas',       startYear:2015}
] AS row
MERGE (s:Series {id: row.id})
SET s.title = row.title, s.startYear = row.startYear;

// =========================
// Seed: Actors (8)
// =========================
UNWIND [
  {id:'A001', name:'Lia Costa'},
  {id:'A002', name:'Rafael Nunes'},
  {id:'A003', name:'Bianca Lima'},
  {id:'A004', name:'Tiago Rocha'},
  {id:'A005', name:'Marina Alves'},
  {id:'A006', name:'Caio Ribeiro'},
  {id:'A007', name:'Sofia Martins'},
  {id:'A008', name:'Pedro Melo'}
] AS row
MERGE (a:Actor {id: row.id})
SET a.name = row.name;

// =========================
// Seed: Directors (6)
// =========================
UNWIND [
  {id:'D001', name:'Helena Duarte'},
  {id:'D002', name:'Victor Sampaio'},
  {id:'D003', name:'Renata Campos'},
  {id:'D004', name:'Lucas Andrade'},
  {id:'D005', name:'Camila Borges'},
  {id:'D006', name:'Eduardo Freitas'}
] AS row
MERGE (d:Director {id: row.id})
SET d.name = row.name;

// =========================
// IN_GENRE (Movies)
// =========================
UNWIND [
  {titleId:'M001', genre:'Sci-Fi'},
  {titleId:'M002', genre:'Thriller'},
  {titleId:'M003', genre:'Action'},
  {titleId:'M004', genre:'Drama'},
  {titleId:'M005', genre:'Sci-Fi'},
  {titleId:'M006', genre:'Thriller'},
  {titleId:'M007', genre:'Action'},
  {titleId:'M008', genre:'Fantasy'},
  {titleId:'M009', genre:'Comedy'},
  {titleId:'M010', genre:'Drama'}
] AS row
MATCH (m:Movie {id: row.titleId})
MATCH (g:Genre {name: row.genre})
MERGE (m)-[:IN_GENRE]->(g);

// =========================
// IN_GENRE (Series)
// =========================
UNWIND [
  {titleId:'S001', genre:'Drama'},
  {titleId:'S002', genre:'Comedy'},
  {titleId:'S003', genre:'Thriller'},
  {titleId:'S004', genre:'Fantasy'},
  {titleId:'S005', genre:'Drama'},
  {titleId:'S006', genre:'Sci-Fi'},
  {titleId:'S007', genre:'Sci-Fi'},
  {titleId:'S008', genre:'Thriller'},
  {titleId:'S009', genre:'Comedy'},
  {titleId:'S010', genre:'Action'}
] AS row
MATCH (s:Series {id: row.titleId})
MATCH (g:Genre {name: row.genre})
MERGE (s)-[:IN_GENRE]->(g);

// =========================
// ACTED_IN (Actors -> Movies)
// =========================
UNWIND [
  {actorId:'A001', titleId:'M001'},
  {actorId:'A002', titleId:'M001'},
  {actorId:'A003', titleId:'M003'},
  {actorId:'A004', titleId:'M003'},
  {actorId:'A005', titleId:'M004'},
  {actorId:'A006', titleId:'M006'},
  {actorId:'A007', titleId:'M008'},
  {actorId:'A008', titleId:'M010'},
  {actorId:'A001', titleId:'M005'},
  {actorId:'A002', titleId:'M007'}
] AS row
MATCH (a:Actor {id: row.actorId})
MATCH (m:Movie {id: row.titleId})
MERGE (a)-[:ACTED_IN]->(m);

// =========================
// ACTED_IN (Actors -> Series)
// =========================
UNWIND [
  {actorId:'A001', titleId:'S006'},
  {actorId:'A003', titleId:'S001'},
  {actorId:'A004', titleId:'S003'},
  {actorId:'A005', titleId:'S005'},
  {actorId:'A006', titleId:'S002'},
  {actorId:'A007', titleId:'S007'},
  {actorId:'A008', titleId:'S004'},
  {actorId:'A002', titleId:'S008'},
  {actorId:'A006', titleId:'S009'},
  {actorId:'A003', titleId:'S010'}
] AS row
MATCH (a:Actor {id: row.actorId})
MATCH (s:Series {id: row.titleId})
MERGE (a)-[:ACTED_IN]->(s);

// =========================
// DIRECTED (Directors -> Movies)
// =========================
UNWIND [
  {directorId:'D001', titleId:'M001'},
  {directorId:'D002', titleId:'M002'},
  {directorId:'D003', titleId:'M003'},
  {directorId:'D004', titleId:'M004'},
  {directorId:'D005', titleId:'M005'},
  {directorId:'D006', titleId:'M006'},
  {directorId:'D001', titleId:'M007'},
  {directorId:'D002', titleId:'M008'},
  {directorId:'D003', titleId:'M009'},
  {directorId:'D004', titleId:'M010'}
] AS row
MATCH (d:Director {id: row.directorId})
MATCH (m:Movie {id: row.titleId})
MERGE (d)-[:DIRECTED]->(m);

// =========================
// DIRECTED (Directors -> Series)
// =========================
UNWIND [
  {directorId:'D005', titleId:'S001'},
  {directorId:'D006', titleId:'S002'},
  {directorId:'D001', titleId:'S003'},
  {directorId:'D002', titleId:'S004'},
  {directorId:'D003', titleId:'S005'},
  {directorId:'D004', titleId:'S006'},
  {directorId:'D005', titleId:'S007'},
  {directorId:'D006', titleId:'S008'},
  {directorId:'D002', titleId:'S009'},
  {directorId:'D003', titleId:'S010'}
] AS row
MATCH (d:Director {id: row.directorId})
MATCH (s:Series {id: row.titleId})
MERGE (d)-[:DIRECTED]->(s);

// =========================
// WATCHED (Users -> Movies) com rating
// =========================
UNWIND [
  {userId:'U001', titleId:'M001', rating:4.5},
  {userId:'U001', titleId:'M004', rating:3.5},
  {userId:'U002', titleId:'M003', rating:4.0},
  {userId:'U003', titleId:'M006', rating:4.2},
  {userId:'U004', titleId:'M002', rating:3.8},
  {userId:'U005', titleId:'M005', rating:4.9},
  {userId:'U006', titleId:'M008', rating:4.1},
  {userId:'U007', titleId:'M010', rating:3.9},
  {userId:'U008', titleId:'M007', rating:4.0},
  {userId:'U009', titleId:'M009', rating:3.2},
  {userId:'U010', titleId:'M001', rating:4.7},
  {userId:'U010', titleId:'M003', rating:4.3}
] AS row
MATCH (u:User {id: row.userId})
MATCH (m:Movie {id: row.titleId})
MERGE (u)-[w:WATCHED]->(m)
SET w.rating = row.rating;

// =========================
// WATCHED (Users -> Series) com rating
// =========================
UNWIND [
  {userId:'U001', titleId:'S006', rating:4.0},
  {userId:'U002', titleId:'S003', rating:4.6},
  {userId:'U003', titleId:'S001', rating:3.7},
  {userId:'U004', titleId:'S002', rating:3.9},
  {userId:'U005', titleId:'S007', rating:4.8},
  {userId:'U006', titleId:'S008', rating:4.1},
  {userId:'U007', titleId:'S004', rating:3.4},
  {userId:'U008', titleId:'S005', rating:4.2},
  {userId:'U009', titleId:'S010', rating:3.6},
  {userId:'U010', titleId:'S009', rating:3.1}
] AS row
MATCH (u:User {id: row.userId})
MATCH (s:Series {id: row.titleId})
MERGE (u)-[w:WATCHED]->(s)
SET w.rating = row.rating;
``
