require 'test_helper'

class RacipesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get racipes_index_url
    assert_response :success
  end

  test "should get show" do
    get racipes_show_url
    assert_response :success
  end

  test "should get new" do
    get racipes_new_url
    assert_response :success
  end

  test "should get create" do
    get racipes_create_url
    assert_response :success
  end

  test "should get edit" do
    get racipes_edit_url
    assert_response :success
  end

  test "should get update" do
    get racipes_update_url
    assert_response :success
  end

  test "should get destroy" do
    get racipes_destroy_url
    assert_response :success
  end

end
