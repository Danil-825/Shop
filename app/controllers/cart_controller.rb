class CartController < ApplicationController
  before_action :current_cart
  
  def show
    @cart_items = @cart.cart_items.includes(:product)
  end
  
  def add
    product = Product.find(params[:product_id])
    @cart.add_product(product.id)
    redirect_to cart_path, notice: "#{product.name} добавлен в корзину"
  end
  
  def remove
    product = Product.find(params[:product_id])
    @cart.remove_product(product.id)
    redirect_to cart_path, notice: "#{product.name} удален из корзины"
  end
  
  private
  
  def current_cart
    @cart = Cart.find_or_create_by(id: session[:cart_id])
    session[:cart_id] = @cart.id
  end
end