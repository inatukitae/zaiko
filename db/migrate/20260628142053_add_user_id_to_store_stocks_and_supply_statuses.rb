class AddUserIdToStoreStocksAndSupplyStatuses < ActiveRecord::Migration[7.2]
  def change
    add_column :store_stocks, :user_id, :integer
    add_index :store_stocks, :user_id

    add_column :supply_statuses, :user_id, :integer
    add_index :supply_statuses, :user_id
  end
end