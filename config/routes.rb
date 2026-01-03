Rails.application.routes.draw do
  get "messages/new"
  get "messages/create"
  resources :posts
  devise_for :admins, skip: [:registrations]
  devise_for :installs
  resources :photos
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "photos#index"

  get "posts", to: "posts#index"
  get "menu", to: "menu#index"

  get 'contact', to: 'messages#new'
  post 'contact', to: 'messages#create'
end
