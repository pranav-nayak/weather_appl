class ForecastsController < ApplicationController
  def show
    @address_default = "Jayanagar 4th T block, Bengaluru"
    session[:address] = params[:address]
    if params[:address]
      begin
        @address = params[:address]
        @geocode = GeocodeService.call(@address)
        @weather_cache_key = "#{@geocode[:postal_code]}"
        @weather_cache_exist = Rails.cache.exist?(@weather_cache_key)
        @weather = Rails.cache.fetch(@weather_cache_key, expires_in: 30.minutes) do
          WeatherService.call(@geocode[:lat], @geocode[:lon])
        end
        p @weather
      rescue => e
        flash.alert = e.message
      end
    end
  end
end
