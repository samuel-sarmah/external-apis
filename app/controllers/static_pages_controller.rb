class StaticPagesController < ApplicationController
  # GET /static_pages or /static_pages.json
  def index
    @collection_id = params[:collection_id]

    if @collection_id.present?
      api_key = ENV["pexels_api_key"] # From figaro gem

      begin
        # Direct API call since gem might not support collections
        require "net/http"
        require "json"

        uri = URI("https://api.pexels.com/v1/collections/#{@collection_id}")
        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = true

        request = Net::HTTP::Get.new(uri)
        request["Authorization"] = api_key

        response = http.request(request)

        if response.code == "200"
          data = JSON.parse(response.body)
          # Extract photos from the collection media
          @photos = data["media"]&.select { |item| item["type"] == "Photo" } || []
        else
          Rails.logger.error "Pexels API error: #{response.code} - #{response.body}"
          @photos = []
        end
      rescue => e
        Rails.logger.error "Pexels API error: #{e.message}"
        @photos = []
      end
    else
      @photos = []
    end
  end
end
