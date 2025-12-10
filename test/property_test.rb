require 'minitest/autorun'
require 'webmock/minitest'
require_relative '../lib/service/easybroker'
require_relative '../lib/service/client'
require_relative '../lib/service/property'

class PropertyTest < Minitest::Test
  def test_property_returns_property_list
    Easybroker.init('1', 'test')
    stub_request(:get, Easybroker.api_base + "/properties")
      .to_return(status: 200, body: mock_property_list.to_json, headers: { 'Content-Type' => 'application/json' })
    property_list = Property.list()
    assert_equal 'Beautiful property 1.', property_list['content'].first['title']
  end

  def mock_property_list
    {
      pagination: {
        limit: 20,
        page: 1,
        total: 1500
      }, 
      content: [{title: 'Beautiful property 1.'}, {title: 'Beautiful property 2.'}]
    }
  end
end