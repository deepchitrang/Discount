class Role < ApplicationRecord
    has_many :accounts
    has_many :discounts
  end
  