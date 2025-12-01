Rails.application.routes.draw do
  get "gallery/index"
  resources :line_items
  resources :carts
  resources :stores
  get "admin/login"
  devise_for :users
  get "products/index"
  get "products/show"
  get "home/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
  root "products#index"
  post "admin/login"
  get "admin/logout"


  resources :products, only: %i[index show] do
    collection do
      get :search
    end
  end

  resource :cart, only: %i[show update destroy]
  resources :orders, only: %i[create show]

  namespace :admin do
    root to: "products#index"
    resources :products
    # protect with admin constraints in controllers
  end
end
