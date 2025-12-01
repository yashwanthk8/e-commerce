class AdminController < ApplicationController
  def login
    if request.post?
      if params[:user_name] =="admin" && params[:password] == "secret"
        session[:admin] = "admin"
        redirect_to stores_url, notice: "Logged in successfully"
      else
        flash[:notice] = "Invalid credentials"
        render :action => "login", status: :unprocessable_entity
      end
    end
  end
  def logout
    session[:admin] = nil
    flash[:notice] = "Logged out successfully"
    redirect_to admin_login_path
  end
end
