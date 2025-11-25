module ApplicationHelper
  def nav_link_class(path)
    classes = "px-2 py-1 hover:underline"
    classes += " font-semibold text-indigo-600" if current_page?(path)
    classes
  end

  def cart_item_count
    # Implement a safe way to fetch count from session or current_user
    current_user&.cart_items&.count || session[:cart]&.size.to_i
  end

  def show_hero?
    # Show hero section only on home page and products index
    # Hide on authentication pages, product show page, and admin pages
    !(devise_controller? || params[:controller].include?('admin') || (params[:controller] == 'products' && params[:action] == 'show'))
  end
end
