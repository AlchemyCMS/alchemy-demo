source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "~> #{`cat .ruby-version`.chomp.tr("ruby-", "")}"

gem "alchemy_cms", "~> 8.4.8"
gem "alchemy-devise", "~> 8.4.1"
gem "alchemy_i18n", "~> 8.4.1"
gem "alchemy-sentry", "~> 2.0"

# Only the Rails frameworks loaded in config/application.rb; the "rails"
# meta-gem would also bundle Action Cable, Action Mailbox and Action Text.
gem "railties", "~> 8.1.4"
gem "actionmailer", "~> 8.1.4"
gem "actionpack", "~> 8.1.4"
gem "actionview", "~> 8.1.4"
gem "activejob", "~> 8.1.4"
gem "activemodel", "~> 8.1.4"
gem "activerecord", "~> 8.1.4"
gem "activestorage", "~> 8.1.4"
# Use sqlite3 as the database for Active Record
gem "sqlite3", ">= 2.1"
# Use Puma as the app server
gem "puma", "~> 8.2"
# Propshaft asset pipeline: serves the Tailwind build, importmap JavaScript,
# and Alchemy's prebuilt admin assets (Alchemy itself needs only importmap-rails)
gem "propshaft", "~> 1.1"
# Use Tailwind CSS for the public frontend
gem "tailwindcss-rails", "~> 4.0"
# Import maps for the public frontend
gem "importmap-rails", "~> 2.0"
# Turbo Drive for the public frontend (navigation only; no frames/streams)
gem "turbo-rails", "~> 2.0"
# Server-side syntax highlighting for the "how it's built" code (no JS)
gem "rouge", "~> 5.1"
# libvips backend for Active Storage variant processing (Alchemy pictures)
gem "ruby-vips", "~> 2.2"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", ">= 1.1.0", require: false

# Reset the demo
gem "database_cleaner", "~> 2.0", require: false
gem "dotenv-rails", "~> 3.1"

# K8s health checks
gem "health_bit", "~> 0.2"

# Deployment
gem "kamal", "~> 2.13", require: false
gem "thruster", "~> 0.1", require: false
gem "connection_pool", "~> 3.0"  # Pin to 2.x for Rails RedisCacheStore compatibility

group :development, :test do
  gem "pry-rails"
end

group :development do
  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem "web-console", ">= 3.3.0"
  gem "listen", ">= 3.0.5"
end

group :production do
  gem "lograge", "~> 0.16"
end

gem "newrelic_rpm", "~> 10.10"

gem "json", "< 4"
