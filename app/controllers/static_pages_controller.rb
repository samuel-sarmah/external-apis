class StaticPagesController < ApplicationController
  # GET /static_pages or /static_pages.json
  def index
    @static_pages = StaticPage.all
  end

  def fetch_user
    @user_id = params[:user_id]

    if @user_id.blank?
      @error = "Please enter a User Id"
      render :index
      nil
    end
  end


  private

    # Only allow a list of trusted parameters through.
    def static_page_params
      params.expect(static_page: [ :collection_id ])
    end
end
