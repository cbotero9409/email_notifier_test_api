require "sidekiq/web"

Sidekiq::Web.use ActionDispatch::Cookies
Sidekiq::Web.use ActionDispatch::Session::CookieStore, key: "_sidekiq_session"

Sidekiq::Web.use Rack::Auth::Basic do |username, password|
  username == "admin" && password == "password"
end

Rails.application.routes.draw do
  get "emails/create"
  
  mount Sidekiq::Web => "/sidekiq"  
  
  get "up" => "rails/health#show", as: :rails_health_check

  post '/emails', to: 'emails#create'
end
