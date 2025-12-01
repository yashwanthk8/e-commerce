class GalleryController < ApplicationController
  def index
    @sports_gallery = Store.all
  end
end
