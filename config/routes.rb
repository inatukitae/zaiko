Rails.application.routes.draw do
  devise_for :users
  get "supply_statuses/index"
  root "home#index"
  get "home/index"

  resources :store_stocks, only: [:index, :new, :create] do
    collection do
      post :import
      delete :destroy_multiple
      delete :destroy_all
    end
  end

  resources :supply_statuses do
    collection do
      post :import
      delete :destroy_all # 追加
    end
  end

  # デフォルトで生成されるルーティング
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end