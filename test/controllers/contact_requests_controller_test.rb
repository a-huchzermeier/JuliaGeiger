require "test_helper"

class ContactRequestsControllerTest < ActionDispatch::IntegrationTest
  include ActionMailer::TestHelper

  def valid_params
    { contact_request: { first_name: "Anna", last_name: "Muster", email: "anna@example.com",
                         email_confirmation: "anna@example.com", category: "Paarfotografie", event_date: "2027-06-12", location: "München", message: "Hallo!" } }
  end

  test "shows the form" do
    get contact_path
    assert_response :success
    assert_select "select#contact_request_category option", ContactRequest::CATEGORIES.size + 1
  end

  test "saves the request and sends an email" do
    assert_difference "ContactRequest.count", 1 do
      assert_enqueued_emails 1 do
        post contact_path, params: valid_params
      end
    end
    assert_redirected_to contact_path
  end

  test "rejects mismatched email confirmation" do
    params = valid_params
    params[:contact_request][:email_confirmation] = "other@example.com"
    assert_no_difference "ContactRequest.count" do
      post contact_path, params: params
    end
    assert_response :unprocessable_entity
  end
end
