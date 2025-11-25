class ProductsController < ApplicationController
  def index
    @q = params[:q].to_s.strip
    @products = if @q.present?
                   Product.where('name ILIKE ? OR description ILIKE ?', "%#{@q}%", "%#{@q}%")
                 else
                   Product.all.order(created_at: :desc)
                 end
  end

  def show
    @product = Product.find(params[:id])
  end
end
