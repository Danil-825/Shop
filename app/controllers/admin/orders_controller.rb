class Admin::OrdersController < ApplicationController
  before_action :authenticate_admin!
  
  def index
    @orders = Order.all.order(created_at: :desc)
  end
  
  def show
    @order = Order.find(params[:id])
  end
  
  def update
    @order = Order.find(params[:id])
    if @order.update(order_params)
      redirect_to admin_orders_path(admin_key: 'secret123'), notice: 'Статус заказа обновлен'
    else
      render :show, status: :unprocessable_entity
    end
  end
  
  private
  
  def authenticate_admin!
    unless params[:admin_key] == 'secret123'
      redirect_to root_path, alert: 'Доступ запрещен'
    end
  end
  
  def order_params
    params.require(:order).permit(:status)
  end
end