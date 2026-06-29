class CreateSupplyStatuses < ActiveRecord::Migration[7.2]
  def change
    create_table :supply_statuses do |t|
      t.string :name
      t.string :status

      t.timestamps
    end
  end
end
