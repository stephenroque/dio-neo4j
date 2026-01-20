CREATE CONSTRAINT user_email_unique IF NOT EXISTS FOR (u:User) REQUIRE u.email IS UNIQUE;
CREATE CONSTRAINT genre_name_unique IF NOT EXISTS FOR (g:Genre) REQUIRE g.name IS UNIQUE;
CREATE CONSTRAINT person_name_unique IF NOT EXISTS FOR (p:Person) REQUIRE p.name IS UNIQUE;
CREATE INDEX media_title_index IF NOT EXISTS FOR (m:Media) ON (m.title);

MERGE (:Genre {name: "Western"});
MERGE (:Genre {name: "Drama"});
MERGE (:Genre {name: "Sci-Fi"});
MERGE (:Genre {name: "Fantasy"});
MERGE (:Genre {name: "Action"});
MERGE (:Genre {name: "Crime"});
MERGE (:Genre {name: "Adventure"});

MERGE (u1:User {email: "stephen@email.com"}) SET u1.name = "Stephen Roque", u1.birthDate = "1987-08-25";
MERGE (u2:User {email: "ana@email.com"}) SET u2.name = "Ana Silva", u2.birthDate = "1992-03-15";
MERGE (u3:User {email: "bruno@email.com"}) SET u3.name = "Bruno Costa", u3.birthDate = "1988-11-20";
MERGE (u4:User {email: "carla@email.com"}) SET u4.name = "Carla Souza", u4.birthDate = "1995-07-10";
MERGE (u5:User {email: "diego@email.com"}) SET u5.name = "Diego Lima", u5.birthDate = "1991-01-30";
MERGE (u6:User {email: "elena@email.com"}) SET u6.name = "Elena Moraes", u6.birthDate = "1993-05-22";
MERGE (u7:User {email: "fabio@email.com"}) SET u7.name = "Fabio Reis", u7.birthDate = "1987-09-12";
MERGE (u8:User {email: "gisele@email.com"}) SET u8.name = "Gisele Pires", u8.birthDate = "1994-12-05";
MERGE (u9:User {email: "hugo@email.com"}) SET u9.name = "Hugo Rocha", u9.birthDate = "1989-04-18";
MERGE (u10:User {email: "iris@email.com"}) SET u10.name = "Iris Santos", u10.birthDate = "1996-08-08";

MERGE (:Movie:Media {title: "News of the World", released: 2020, runtime: 118});
MERGE (:Movie:Media {title: "Perfect Days", released: 2023, runtime: 124});
MERGE (:Movie:Media {title: "The Ballad of Buster Scruggs", released: 2018, runtime: 133});
MERGE (:Movie:Media {title: "A Man Called Otto", released: 2022, runtime: 126});
MERGE (:Movie:Media {title: "The Pursuit of Happyness", released: 2006, runtime: 117});

MERGE (:Series:Media {title: "Heartland", released: 2007, seasons: 19});
MERGE (:Series:Media {title: "Breaking Bad", released: 2008, seasons: 5});
MERGE (:Series:Media {title: "Game of Thrones", released: 2011, seasons: 8});
MERGE (:Series:Media {title: "The Rookie", released: 2018, seasons: 8});
MERGE (:Series:Media {title: "Cursed", released: 2020, seasons: 1});

MERGE (:Person {name: "Tom Hanks"});
MERGE (:Person {name: "Amber Marshall"});
MERGE (:Person {name: "Bryan Cranston"});
MERGE (:Person {name: "Will Smith"});
MERGE (:Person {name: "Nathan Fillion"});
MERGE (:Person {name: "Koji Yakusho"});
MERGE (:Person {name: "Tim Blake Nelson"});
MERGE (:Person {name: "Emilia Clarke"});
MERGE (:Person {name: "Katherine Langford"});
MERGE (:Person {name: "Paul Greengrass"});
MERGE (:Person {name: "Wim Wenders"});
MERGE (:Person {name: "Ethan Coen"});

MATCH (m:Media {title: "News of the World"}), (g:Genre {name: "Western"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "Perfect Days"}), (g:Genre {name: "Drama"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "The Ballad of Buster Scruggs"}), (g:Genre {name: "Western"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "A Man Called Otto"}), (g:Genre {name: "Drama"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "The Pursuit of Happyness"}), (g:Genre {name: "Drama"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "Heartland"}), (g:Genre {name: "Drama"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "Breaking Bad"}), (g:Genre {name: "Crime"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "Game of Thrones"}), (g:Genre {name: "Fantasy"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "The Rookie"}), (g:Genre {name: "Crime"}) MERGE (m)-[:IN_GENRE]->(g);
MATCH (m:Media {title: "Cursed"}), (g:Genre {name: "Fantasy"}) MERGE (m)-[:IN_GENRE]->(g);

MATCH (p:Person {name: "Tom Hanks"}), (m:Media {title: "News of the World"}) MERGE (p)-[:ACTED_IN {role: "Captain Kidd"}]->(m);
MATCH (p:Person {name: "Paul Greengrass"}), (m:Media {title: "News of the World"}) MERGE (p)-[:DIRECTED]->(m);
MATCH (p:Person {name: "Koji Yakusho"}), (m:Media {title: "Perfect Days"}) MERGE (p)-[:ACTED_IN {role: "Hirayama"}]->(m);
MATCH (p:Person {name: "Wim Wenders"}), (m:Media {title: "Perfect Days"}) MERGE (p)-[:DIRECTED]->(m);
MATCH (p:Person {name: "Tim Blake Nelson"}), (m:Media {title: "The Ballad of Buster Scruggs"}) MERGE (p)-[:ACTED_IN {role: "Buster Scruggs"}]->(m);
MATCH (p:Person {name: "Ethan Coen"}), (m:Media {title: "The Ballad of Buster Scruggs"}) MERGE (p)-[:DIRECTED]->(m);
MATCH (p:Person {name: "Tom Hanks"}), (m:Media {title: "A Man Called Otto"}) MERGE (p)-[:ACTED_IN {role: "Otto Anderson"}]->(m);
MATCH (p:Person {name: "Will Smith"}), (m:Media {title: "The Pursuit of Happyness"}) MERGE (p)-[:ACTED_IN {role: "Chris Gardner"}]->(m);
MATCH (p:Person {name: "Amber Marshall"}), (m:Media {title: "Heartland"}) MERGE (p)-[:ACTED_IN {role: "Amy Fleming"}]->(m);
MATCH (p:Person {name: "Bryan Cranston"}), (m:Media {title: "Breaking Bad"}) MERGE (p)-[:ACTED_IN {role: "Walter White"}]->(m);
MATCH (p:Person {name: "Emilia Clarke"}), (m:Media {title: "Game of Thrones"}) MERGE (p)-[:ACTED_IN {role: "Daenerys Targaryen"}]->(m);
MATCH (p:Person {name: "Nathan Fillion"}), (m:Media {title: "The Rookie"}) MERGE (p)-[:ACTED_IN {role: "John Nolan"}]->(m);
MATCH (p:Person {name: "Katherine Langford"}), (m:Media {title: "Cursed"}) MERGE (p)-[:ACTED_IN {role: "Nimue"}]->(m);

MATCH (u:User {email: "stephen@email.com"}), (m:Media {title: "Heartland"}) MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {email: "stephen@email.com"}), (m:Media {title: "The Rookie"}) MERGE (u)-[:WATCHED {rating: 4}]->(m);
MATCH (u:User {email: "stephen@email.com"}), (m:Media {title: "Breaking Bad"}) MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {email: "stephen@email.com"}), (m:Media {title: "A Man Called Otto"}) MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {email: "ana@email.com"}), (m:Media {title: "Perfect Days"}) MERGE (u)-[:WATCHED {rating: 5}]->(m);
MATCH (u:User {email: "bruno@email.com"}), (m:Media {title: "The Ballad of Buster Scruggs"}) MERGE (u)-[:WATCHED {rating: 4}]->(m);
