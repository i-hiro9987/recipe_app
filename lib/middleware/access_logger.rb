module Middleware
  class AccessLogger
    def initialize(app)
      @app = app
    end
    
    def call(env)
      request_path = env["REQUEST_PATH"]
      request_method = env["REQUEST_METHOD"]

      puts "[AccessLogger] #{request_method} #{request_path} at #{Time.now}"

      @app.call(env)
    end
  end
end