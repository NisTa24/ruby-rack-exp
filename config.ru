require 'rack/static'

use Rack::Static, urls: ['/images']

application = lambda do |env|
  [200, { 'content-type' => 'text/plain' }, ['Welcome to my static site!']]
end

run application
