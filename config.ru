require 'rack/session'

use Rack::Session::Cookie,
    key: 'my.session',
    secret: ENV.fetch('SESSION_SECRET') { '1234567890' * 8 },
    expire_after: 86_400 # 24h

class Application
  def call(env)
    req = Rack::Request.new(env)

    # Ignore favicon.ico requests
    return [204, {}, []] if req.path == '/favicon.ico'

    session = env['rack.session']
    session[:visits] = (session[:visits] || 0) + 1

    status  = 200
    headers = { 'content-type' => 'text/html' }
    body    = ["Visits: #{session[:visits]}"]

    [status, headers, body]
  end
end

run Application.new
