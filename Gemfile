source 'https://rubygems.org'

ruby '3.2.0'

gem 'rails', '~> 7.1.0'
gem 'pg', '~> 1.5'
gem 'puma', '>= 5.0'
gem 'tzinfo-data', platforms: %i[ windows jruby ]
gem 'bootsnap', require: false

group :development, :test do
  gem 'rspec-rails', '~> 6.0'
  gem 'factory_bot_rails'
  gem 'faker'
  gem 'debug', platforms: %i[ mri windows ]
end

group :test do
  gem 'simplecov', require: false
  gem 'simplecov-json', require: false
  gem 'shoulda-matchers', '~> 5.0'
  gem 'database_cleaner-active_record'
end

group :development do
  gem 'web-console'
end
