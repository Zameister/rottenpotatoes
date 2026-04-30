require 'net/http'
require 'json'

class TmdbService
  API_KEY = ENV.fetch('TMDB_API_KEY', 'placeholder_key')
  BASE_URL = 'https://api.themoviedb.org/3'

  def self.search(query)
    uri = URI("#{BASE_URL}/search/movie")
    uri.query = URI.encode_www_form(api_key: API_KEY, query: query)
    response = Net::HTTP.get_response(uri)
    data = JSON.parse(response.body)
    data['results'] || []
  rescue StandardError
    []
  end
end
