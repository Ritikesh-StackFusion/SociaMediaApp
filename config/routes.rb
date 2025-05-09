
Rails.application.routes.draw do
  resources :comments
  resources :posts
  devise_for :users
 
  #   root 'pages#index'
  # get 'pages/index'

   root 'posts#index'
   get 'posts/index'



#  resources :posts do
#   resources :comments, only: [:new, :create, :edit, :update, :destroy]
# end




  resources :posts do
    resources :comments, only: [:create]
  end
  
  post "/likes/toggle", to: "likes#toggle_like", as: :toggle_like


end
