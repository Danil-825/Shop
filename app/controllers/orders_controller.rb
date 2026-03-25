class OrdersController < ApplicationController
  before_action :current_cart, only: [:new, :create]
  
  def new
    if @cart.cart_items.empty?
      redirect_to cart_path, alert: 'Корзина пуста'
      return
    end
    @order = Order.new
  end
  
  def create
    @order = Order.new(order_params)
    @order.status = :pending  # Эта строка должна быть
    @order.total_price = @cart.total_price
    
    if @order.save
      # Переносим товары из корзины в заказ
      @cart.cart_items.each do |item|
        @order.order_items.create(
          product: item.product,
          quantity: item.quantity,
          price: item.product.price
        )
      end
      
      # Очищаем корзину
      @cart.cart_items.destroy_all
      
      redirect_to @order, notice: 'Заказ успешно оформлен!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def show
    @order = Order.find(params[:id])
  end
  
  private
  
  def current_cart
    @cart = Cart.find_or_create_by(id: session[:cart_id])
    session[:cart_id] = @cart.id
  end
  
  def order_params
    params.require(:order).permit(:name, :address, :phone, :email)
  end
end