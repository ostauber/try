require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module Try
  class Application < Rails::Application
    config.load_defaults 7.1
    config.filter_parameters += [:password]
  end
end
