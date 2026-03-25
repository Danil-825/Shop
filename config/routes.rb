Rails.application.routes.draw do
  devise_for :users, controllers: {
    registrations: 'users/registrations'
  }
  root "products#index"
  resources :products, only: [:index, :show]
  
  # Заказы
  resources :orders, only: [:new, :create, :show]
  
  # Админские маршруты
  namespace :admin do
    resources :products, except: [:show]
    resources :orders, only: [:index, :show, :update]
  end
  
  # Маршруты для корзины
  get 'cart', to: 'cart#show'
  post 'cart/add/:product_id', to: 'cart#add', as: 'add_to_cart'
  delete 'cart/remove/:product_id', to: 'cart#remove', as: 'remove_from_cart'
end