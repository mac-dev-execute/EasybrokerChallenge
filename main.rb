require 'dotenv'
require 'json'
require 'net/http'
require 'uri'
require_relative 'lib/service/easybroker'
require_relative 'lib/service/client'
require_relative 'lib/service/property'
Dotenv.load

params = {
  page: ARGV[0] || 1,
  limit: 20
}

begin
  Easybroker.init(ENV['EASYBROKER_SANDBOX_MODE'], ENV['EASYBROKER_API_KEY'])
  property_list = Property.list(params)
  property_list['content'].each do |property|
    puts property['title']
  end
rescue => e  
  puts "Error message: #{e.message}"
end
