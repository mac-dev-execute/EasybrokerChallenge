class Property
  
  ENDPOINT = '/properties'

  def self.list(params = {})
    query_string = URI.encode_www_form(params)
    Client.get(ENDPOINT + '?' + query_string)
  end

  def self.find(property_id = '')
    Client.get(ENDPOINT + '/' + property_id)
  end

end