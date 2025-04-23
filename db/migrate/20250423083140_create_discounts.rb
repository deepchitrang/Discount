class CreateDiscounts < ActiveRecord::Migration[8.0]
  def change
    create_table :discounts do |t|
      t.string :title
      t.string :discount_code
      t.string :discount_value
      t.integer :min_per_req
      t.integer :eligiblity
      t.string :max_dis_use
      t.string :combination
      t.integer :discount_type
      t.references :product, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.references :role, null: false, foreign_key: true
      t.datetime :starts_at
      t.datetime :ends_at

      t.timestamps
    end
  end
end
