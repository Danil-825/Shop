class Admin::ProductsController < ApplicationController
  before_action :authenticate_admin!, only: [:new, :create, :edit, :update, :destroy]
  
  def index
    @products = Product.all
  end
  
  def new
    @product = Product.new
  end
  
  def create
    @product = Product.new(product_params)
    
    if @product.save
      redirect_to admin_products_path, notice: 'Товар успешно создан'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
    @product = Product.find(params[:id])
  end
  
  def update
    @product = Product.find(params[:id])
    
    if @product.update(product_params)
      redirect_to admin_products_path, notice: 'Товар успешно обновлен'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    redirect_to admin_products_path, notice: 'Товар удален'
  end
  
  private
  
  def authenticate_admin!
    # Временная простая проверка (пароль в URL)
    unless params[:admin_key] == 'secret123'
      redirect_to root_path, alert: 'Доступ запрещен'
    end
  end
  
  private
  
  def product_params
  params.require(:product).permit(:name, :price, :description, :image)
  end
end