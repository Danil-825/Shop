class Product < ApplicationRecord
  has_many :cart_items, dependent: :destroy
  has_many :order_items, dependent: :destroy
  has_one_attached :image
  
  validates :name, :price, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
end