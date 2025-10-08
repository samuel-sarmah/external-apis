Rails.application.routes.draw do
  resources :static_pages
  root "static_pages#index"
  get "up" => "rails/health#show", as: :rails_health_check
end
