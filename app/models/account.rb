class Account < ApplicationRecord
  belongs_to :role

  has_many :discounts, through: :role
end
