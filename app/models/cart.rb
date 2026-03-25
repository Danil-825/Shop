class Cart < ApplicationRecord
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items
  
  def total_price
    cart_items.sum { |item| item.total_price }
  end
  
  def add_product(product_id)
    product = Product.find(product_id)
    cart_item = cart_items.find_by(product_id: product_id)
    
    if cart_item
      cart_item.quantity += 1
      cart_item.save
    else
      cart_items.create(product: product, quantity: 1)
    end
  end
  
  def remove_product(product_id)
    cart_item = cart_items.find_by(product_id: product_id)
    if cart_item
      cart_item.destroy
    end
  end
end