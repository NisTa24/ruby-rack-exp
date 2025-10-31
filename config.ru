class PrefixingMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    status, headers, body = @app.call(env)
    body = ['<p>This is a prefix</p>'] + body

    [status, headers, body]
  end
end

class PostfixingMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    status, headers, body = @app.call(env)
    body += ['<p>This is a postfix</p>']

    [status, headers, body]
  end
end

use PrefixingMiddleware
use PostfixingMiddleware

run lambda { |env|
  [200, { 'content-type' => 'text/html' }, ['<p>This is a Rack app</p>']]
}

# whats funny here is that we start from bottom-up OMEGALUL
