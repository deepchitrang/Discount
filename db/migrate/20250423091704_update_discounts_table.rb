class UpdateDiscountsTable < ActiveRecord::Migration[7.1] # Adjust [7.1] to your Rails version
  def change
    change_table :discounts do |t|
      unless column_exists?(:discounts, :title)
        t.string :title
      end
      unless column_exists?(:discounts, :discount_code)
        t.string :discount_code
      end
      unless column_exists?(:discounts, :discount_value)
        t.decimal :discount_value
      end
      if column_exists?(:discounts, :min_per_req)
        t.rename :min_per_req, :min_quantity
      else
        t.integer :min_quantity
      end
      unless column_exists?(:discounts, :eligibility_type)
        t.integer :eligibility_type
      end
      unless column_exists?(:discounts, :eligibility_value)
        t.integer :eligibility_value
      end
      if column_exists?(:discounts, :max_dis_use)
        t.rename :max_dis_use, :max_uses
      else
        t.integer :max_uses
      end
      unless column_exists?(:discounts, :combinable)
        t.boolean :combinable, default: false
      end
      unless column_exists?(:discounts, :discount_type)
        t.integer :discount_type
      end
      unless column_exists?(:discounts, :product_id)
        t.references :product, foreign_key: true, null: true
      end
      unless column_exists?(:discounts, :category_id)
        t.references :category, foreign_key: true, null: true
      end
      unless column_exists?(:discounts, :role_id)
        t.references :role, foreign_key: true, null: true
      end
      unless column_exists?(:discounts, :starts_at)
        t.datetime :starts_at
      end
      unless column_exists?(:discounts, :ends_at)
        t.datetime :ends_at
      end
      unless index_exists?(:discounts, :discount_code)
        t.index :discount_code, unique: true
      end
    end
    if column_exists?(:discounts, :eligiblity)
      remove_column :discounts, :eligiblity, :string
    end
    if column_exists?(:discounts, :combination)
      remove_column :discounts, :combination, :string
    end
  end
end