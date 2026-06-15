require_relative 'boot'

require 'rails/all'
require_relative '../lib/middleware/access_logger'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module RecipeApp
  class Application < Rails::Application
    config.load_defaults 6.0
    config.middleware.use Middleware::AccessLogger
  end
end
