require "test_helper"

class TbcarsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @tbcar = tbcars(:one)
  end

  test "should get index" do
    get tbcars_url
    assert_response :success
  end

  test "should get new" do
    get new_tbcar_url
    assert_response :success
  end

  test "should create tbcar" do
    assert_difference("Tbcar.count") do
      post tbcars_url, params: { tbcar: { brand: @tbcar.brand, model: @tbcar.model, price: @tbcar.price, year: @tbcar.year } }
    end

    assert_redirected_to tbcar_url(Tbcar.last)
  end

  test "should show tbcar" do
    get tbcar_url(@tbcar)
    assert_response :success
  end

  test "should get edit" do
    get edit_tbcar_url(@tbcar)
    assert_response :success
  end

  test "should update tbcar" do
    patch tbcar_url(@tbcar), params: { tbcar: { brand: @tbcar.brand, model: @tbcar.model, price: @tbcar.price, year: @tbcar.year } }
    assert_redirected_to tbcar_url(@tbcar)
  end

  test "should destroy tbcar" do
    assert_difference("Tbcar.count", -1) do
      delete tbcar_url(@tbcar)
    end

    assert_redirected_to tbcars_url
  end
end
