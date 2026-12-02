require 'sqlite3'
require_relative '../config'

db = SQLite3::Database.new(DB_PATH)

puts "Använder databasen: #{DB_PATH}"
puts "🧹 Tar bort gamla tabeller..."
db.execute('DROP TABLE IF EXISTS todos')
db.execute('DROP TABLE IF EXISTS private')

puts "🧱 Skapar tabeller..."

db.execute('CREATE TABLE private (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            type TEXT NOT NULL)')

db.execute('CREATE TABLE todos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL, 
            description TEXT,
            completed INTEGER DEFAULT 0,
            private_id INTEGER,
            FOREIGN KEY (private_id) REFERENCES private(id))')

puts "🍎 Fyller på med data..."
db.execute('INSERT INTO private (type) VALUES ("Köp")')
db.execute('INSERT INTO private (type) VALUES ("Jobb")')
db.execute('INSERT INTO private (type) VALUES ("Privat")')

db.execute('INSERT INTO todos (name, description, completed, private_id) VALUES ("Köp mjölk", "3 lite mellanmjölk, eko", 1,1)')
db.execute('INSERT INTO todos (name, description, completed, private_id) VALUES ("Köp julgran", "En rödgran", 0,1)')
db.execute('INSERT INTO todos (name, description, completed, private_id) VALUES ("Pynta gran", "Glöm inte lamporna i granen och tomten", 0,3)')


puts "✅ Databasen är seedad!"