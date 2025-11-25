module NavigationHelper
  def nav_link_class(path)
    classes = "px-2 py-1 hover:underline"
    classes += " font-semibold text-indigo-600" if current_page?(path)
    classes
  end

  def cart_item_count
    # Implement a safe way to fetch count from session or current_user
    current_user&.cart_items&.count || session[:cart]&.size.to_i
  end
end
