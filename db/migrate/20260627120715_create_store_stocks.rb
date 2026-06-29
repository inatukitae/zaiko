class CreateStoreStocks < ActiveRecord::Migration[7.2]
  def change
    create_table :store_stocks do |t|
      t.string :name

      t.timestamps
    end
  end
end
