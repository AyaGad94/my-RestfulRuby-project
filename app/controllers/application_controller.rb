class ApplicationController < ActionController::API
    def home
    render json: { message: "Rails API is running!" }
  end
end
