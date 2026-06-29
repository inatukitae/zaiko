require "test_helper"

class SupplyStatusesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get supply_statuses_index_url
    assert_response :success
  end
end
