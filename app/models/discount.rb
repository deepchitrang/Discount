class Discount < ApplicationRecord

  enum :discount_type, { percentage: 0, fixed_amount: 1, buy_x_get_y: 2, free_shipping: 3}

  belongs_to :product
  belongs_to :category
  belongs_to :role

  validates :title, :discount_code, :discount_value, :discount_type, presence: true
  validates :discount_code, uniqueness: true
  validates :min_quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  validates :discount_type, inclusion: { in: discount_types.keys }
  validate :only_one_discount_type

  def only_one_discount_type
    unless Discount.discount_types.keys.include?(discount_type)
      errors.add(:discount_type, "must be one of #{Discount.discount_types.keys.join(', ')}")
    end
  end
end
