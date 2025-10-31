class MiddleTimer
  def initialize(app)
    @app = app
  end

  def call(env)
    start = Time.now
    status, headers, body = @app.call(env)
    duration = ((Time.now - start) * 1000).round

    duration_message = "\n[#{env['PATH_INFO']}] took #{duration}ms"

    [status, headers, body << duration_message]
  end
end

use MiddleTimer

run lambda { |env|
  sleep(rand(0.1..0.5)) # Simulate some processing time

  [200, { 'content-type' => 'text/plain' }, ['A random sleep was performed.']]
}
