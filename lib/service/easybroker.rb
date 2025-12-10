module Easybroker

  class << self
    attr_reader :api_base, :api_key
  end

  @api_base = ''
  @api_key = ''
  API_URL_LIVE = "https://api.easybroker.com/v1";
  API_URL_SANDBOX = "https://api.stagingeb.com/v1";
  HEADERS = {
    'Content-Type' => 'application/json',
    'Accept' => 'application/json'
  }

  def self.init(mode = false, api_key)
    @api_base = mode == '1' ? API_URL_SANDBOX : API_URL_LIVE
    @api_key = api_key
  end

end