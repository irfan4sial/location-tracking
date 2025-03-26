Rails.application.routes.draw do
  resources :locations do
    collection do
      get "live_location/:user_id", to: "locations#live_location", as: "live_location"
      get "history/:user_id", to: "locations#history_location", as: "history"
    end
  end
  resources :location_shares do
    collection do
      post "share_location"
      get "stop_location/:shared_with_id", to: "location_shares#stop_location", as: "stop_location"
    end
  end
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  devise_for :users, controllers: { registrations: "registrations" }
  # Defines the root path route ("/")
  resources :users
  root "locations#index"
end
