Rails.application.routes.draw do
  # This nests tasks inside projects, so URLs look like /projects/1/tasks
  resources :projects do
    resources :tasks
  end

  # Health check route
  get "up" => "rails/health#show", as: :rails_health_check

  # This makes your home page (http://localhost:3000/) show the projects list
  root "projects#index"
end