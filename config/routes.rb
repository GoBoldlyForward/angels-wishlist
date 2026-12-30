Rails.application.routes.draw do
  devise_for :users, skip: :registrations

  get "up" => "rails/health#show", as: :rails_health_check
  post "stripe/webhooks" => "stripe_webhooks#create"

  resource :current_organization, only: :update

  authenticate :user, ->(user) { user.admin? } do
    mount FieldTest::Engine, at: "/admin/field_test"
  end

  draw :admin
  draw :caregiver
  draw :public
end
