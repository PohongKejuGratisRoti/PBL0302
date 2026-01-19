class CreateTbcars < ActiveRecord::Migration[8.1]
  def change
    create_table :tbcars do |t|
      t.string :brand
      t.string :model
      t.integer :price
      t.integer :year

      t.timestamps
    end
  end
end
