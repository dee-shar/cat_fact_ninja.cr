require "json"
require "http/client"

class CatFactNinja
  def initialize
    @headers = HTTP::Headers {
      "Content-Type" => "application/json",
      "User-Agent" => "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36"
    }
    uri = URI.parse("https://catfact.ninja/")
    @http_client = HTTP::Client.new(uri)
  end

  def get_random_fact() : JSON::Any
    JSON.parse(@http_client.get("/fact", headers: @headers).body)
  end

  def get_facts() : JSON::Any
    JSON.parse(@http_client.get("/facts", headers: @headers).body)
  end

  def get_breeds() : JSON::Any
    JSON.parse(@http_client.get("/breeds", headers: @headers).body)
  end
end
