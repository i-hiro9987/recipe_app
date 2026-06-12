ENV['BUNDLE_GEMFILE'] ||= File.expand_path('../Gemfile', __dir__)

require 'bundler/setup' # Set up gems listed in the Gemfile.
require 'logger' # Require logger before bootsnap to fix compatibility issue
require 'bootsnap/setup' # Speed up boot time by caching expensive operations.
