require 'test_helper'

class PayBillControllerTest < ActionDispatch::IntegrationTest
  test "requires login" do
    get pay_bill_path
    assert_redirected_to login_path
  end

  test "renders payment instructions when logged in" do
    post login_path, params: { email: users(:one).email, password: 'password' }

    get pay_bill_path

    assert_response :success
    assert_match 'PayPal', response.body
    assert_match 'Wise', response.body
    assert_match 'manager@icfc.net', response.body
  end
end
