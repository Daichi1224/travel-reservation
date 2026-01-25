Rails.application.routes.draw do
  root "rooms#index"
  devise_for :users

  resources :users, only: [:show]

  resources :rooms do
    collection do
      get 'own' => 'rooms#own_rooms' # /rooms/own というURLになる
    end
    resources :reservations, only: [:create]
  end

  resources :reservations, only: [:index, :show]

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
