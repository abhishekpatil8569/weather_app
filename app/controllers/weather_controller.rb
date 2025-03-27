class WeatherController < ApplicationController
  include HTTParty

  def fetch
  	city = params[:city] || 'Tokyo'
  	api_key = ENV['WEATHER_API_KEY']
  	response = HTTParty.get("#{BASE_URL}?q=#{city}&appid=#{api_key}&units=metric")
  	binding.pry
  	if response.success?
      success_response({data: response, message: 'success'})
    else
      render json: { error: "City not found" }, status: :not_found
    end
  end

  def success_response(options)
  	response = {
      status_code: options[:status_code] || 200,
      success: options[:success] || true,
      data: fetch_weather_temp_data(options[:data]),
      message: options[:message],
      display_message: options[:display_message] || false,
      redirect_flag: options[:redirect_flag] || false
    }
    render json: response
  end

  def fetch_weather_temp_data(weather_data)
  	temp = { 
  			 temp: weather_data['main']['temp'], 
  			 feels_like: weather_data['main']['feels_like'],
  			 temp_min: weather_data['main']['temp_min'],
  			 temp_max: weather_data['main']['temp_max']
  		   }
  end
end
