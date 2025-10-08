Rails.application.routes.draw do
  resources :static_pages
  root "static_pages#index"
  post "fetch_images", to: "static_pages#fetch_images"
  get "up" => "rails/health#show", as: :rails_health_check
end
