class HomeController < ApplicationController
  def index
    # 「知りたいもの」と「供給状況」の両方を取得
    @store_stocks = current_user.store_stocks
    @status_map = current_user.supply_statuses.each_with_object({}) do |s, hash|
      hash[s.name] = s.status
    end
  end
end