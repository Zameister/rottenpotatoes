Rails.application.routes.draw do
  resources :movies
  post 'movies/search_tmdb', to: 'movies#search_tmdb', as: :search_tmdb

  root 'movies#index'

  get "up" => "rails/health#show", as: :rails_health_check
end
