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

    get '/' do        
      @todos = db.execute('SELECT * FROM todos')
      @private = db.execute('SELECT * FROM private')
      ap @todos
      ap @private
      erb(:'todos/index')
    end

    get '/todos/:id' do |id|
      @todo = db.execute('SELECT * FROM todos WHERE id=?', id).first
      @private = db.execute('SELECT * FROM private WHERE id=?', id).first
        erb :'todos/show'
    end
end
