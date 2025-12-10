class Client

  def self.get(url = '')
    send('GET', url)
  end

  def self.send(method = 'get', url = '', payload = {})
    if Easybroker.api_base.empty?
      raise "The API URL is empty."
    end
    if Easybroker.api_key.empty?
      raise "The API KEY is empty."
    end

    path = Easybroker.api_base + url
    #puts method + ' : ' + url + ' :: ' + Easybroker.api_key
    uri = URI(path)
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    request = Net::HTTP::Get.new(uri)
    headers = Easybroker::HEADERS.merge(
      "X-Authorization" => Easybroker.api_key
    )
    headers.each do |key, value|
      request[key] = value
    end
    response = http.request(request)
    responseJson = JSON.parse(response.read_body)
    if (responseJson['error'])
      raise responseJson['error']
    end
    return responseJson
  end

end