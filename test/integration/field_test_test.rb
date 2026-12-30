# frozen_string_literal: true

require "test_helper"

class FieldTestTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "the dashboard is for admins" do
    get "/admin/field_test"
    assert_redirected_to "/users/sign_in"

    %i[donor caregiver organizer].each do |role|
      sign_in users(role)
      get "/admin/field_test"
      assert_response :not_found, "#{role} reached the dashboard"
    end

    sign_in users(:admin)
    get "/admin/field_test"
    assert_response :success
  end

  test "each running test says on the dashboard what converts it" do
    FieldTest::Experiment.all.select(&:active?).each do |experiment|
      assert experiment.description.to_s.start_with?("Converts when "), experiment.id
    end
  end

  test "each running test is converted somewhere in the app" do
    app_code = Dir[Rails.root.join("app/{controllers,helpers,models}/**/*.rb")].map { |file| File.read(file) }.join

    FieldTest::Experiment.all.select(&:active?).each do |experiment|
      assert app_code.include?("field_test_converted(:#{experiment.id})"), "nothing converts #{experiment.id}"
    end
  end
end
