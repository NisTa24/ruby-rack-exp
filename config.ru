require 'rack/deflater'

use Rack::Deflater

application = lambda do |env|
  text = 'Hello from Rack. ' * 50
  [200, { 'content-type' => 'text/plain' }, [text]]
end

run application
