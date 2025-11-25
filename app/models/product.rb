class Product < ApplicationRecord
    validates :name, presence: true
    validates :price_cents, numericality: { greater_than_or_equal_to: 0 }
    def price
        price_cents.to_f / 100.0
    end
end
