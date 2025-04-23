class Discount < ApplicationRecord
  belongs_to :product, optional: true
  belongs_to :category, optional: true
  belongs_to :account, optional: true

  enum :discount_type, { percentage: "percentage", fixed: "fixed" }

  validates :amount, presence: true
end
