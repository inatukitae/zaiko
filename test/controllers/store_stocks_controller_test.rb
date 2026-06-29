require "test_helper"

class StoreStocksControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get store_stocks_index_url
    assert_response :success
  end
end
