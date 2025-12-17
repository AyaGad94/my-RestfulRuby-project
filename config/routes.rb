Rails.application.routes.draw do
  # Swagger
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'

  namespace :api do
    namespace :v1 do
      resources :users do
        resources :projects, only: [:index, :create]
      end

      resources :projects, only: [:show, :update, :destroy] do
        resources :tasks, only: [:index, :create]
      end

      resources :tasks, only: [:show, :update, :destroy]
    end
  end

  # Root route
  root to: "application#home"
end
