class StoreStocksController < ApplicationController
  def index
    @store_stocks = current_user.store_stocks 
  end

  def new
    @store_stock = current_user.store_stocks.build 
  end

  def create
    current_user.store_stocks.create(params.require(:store_stock).permit(:name))
    redirect_to store_stocks_path
  end

  def import
    file = params[:file]
    if file.present?
      spreadsheet = Roo::Spreadsheet.open(file.path)
      spreadsheet.each_row_streaming(offset: 1) do |row|
        current_user.store_stocks.create(name: row[0])
      end
      redirect_to store_stocks_path, notice: "インポートが完了しました"
    else
      redirect_to store_stocks_path, alert: "ファイルを選択してください"
    end
  end

  def destroy_multiple
    if params[:stock_ids].present?
      current_user.store_stocks.where(id: params[:stock_ids]).destroy_all
      flash[:notice] = "選択した項目を削除しました"
    else
      flash[:alert] = "削除する項目を選択してください"
    end
    redirect_to store_stocks_path
  end

  def destroy_all
    current_user.store_stocks.destroy_all
    redirect_to store_stocks_path, notice: "すべてのデータを削除しました"
  end
end