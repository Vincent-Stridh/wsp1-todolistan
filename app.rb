require 'debug'
require "awesome_print"

class App < Sinatra::Base
    register Sinatra::Reloader

    def db
      return @db if @db

      @db = SQLite3::Database.new(DB_PATH)
      @db.results_as_hash = true

      return @db
    end

    get '/todos' do        
      @todos = db.execute('SELECT todos.*, private.type AS type 
      FROM todos
      INNER JOIN private ON private_id = private.id')
      @private = db.execute('SELECT * FROM private')
      ap @todos
      ap @private
      erb(:'todos/index')
    end

    get '/todos/:id/edit' do |id|
      @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
        erb :'todos/edit'
    end

    post '/todos/:id/update' do |id|
      @todo = db.execute('UPDATE * FROM todos WHERE id=?', id).first
      @private = db.execute('UPDATE * FROM private WHERE id=?', id).first
        erb :'todos/show'
    end

    post 'todos/:id/delete' do |id|
      db.execute('DELETE * FROM todos WHERE id=?', id).first
        erb :'todos/show'
    end
    
    post '/todos/new' do 
      db.execute('INSERT INTO todos (name, description, private_id) VALUES (?,?,?)', 
      [params['todo_name'], params['todo_description'], params['private_type']])
      redirect '/todos'
    end

    get '/todos/new' do
      @todo = db.execute('SELECT * FROM todos')
      @private = db.execute('SELECT * FROM private')
      erb :'todos/new'
    end

    get '/todos/:id' do |id|
      @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
      @private = db.execute('SELECT * FROM private WHERE id=?', id).first
      erb :'todos/show'
    end
end
