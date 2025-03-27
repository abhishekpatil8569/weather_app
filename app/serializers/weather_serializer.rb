class WeatherSerializer < ActiveModel::Serializer
   attributes :city, :temperature, :humidity, :weather_description

  def city
    object['name']
  end

  def temperature
    object['main']['temp']
  end

  def humidity
    object['main']['humidity']
  end

  def weather_description
    object['weather'][0]['description']
  end
end
