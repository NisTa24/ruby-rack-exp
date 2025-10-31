require 'json'

class Application
  def call(env)
    method = env['REQUEST_METHOD']
    path   = env['PATH_INFO']

    return method_not_allowed(method) unless method == 'GET'

    case path
    when '/'
      ok('<h1>Main page</h1>')
    when '/about'
      ok('<h1>About</h1>')
    when '/time'
      ok_json({ time: Time.now.strftime('%H:%M:%S') }.to_json)
    else
      not_found
    end
  end

  private

  def ok(body)
    [200, { 'content-type' => 'text/html' }, [body]]
  end

  def ok_json(body)
    [200, { 'content-type' => 'application/json' }, [body]]
  end

  def not_found
    [404, { 'content-type' => 'text/plain' }, ['The page does not exist']]
  end

  def method_not_allowed(method)
    [405, { 'content-type' => 'text/plain' }, ["Unsupported method: #{method}"]]
  end
end

run Application.new
