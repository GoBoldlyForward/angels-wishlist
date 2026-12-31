source "https://rubygems.org"

ruby "3.4.13"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.1.4"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.7"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem "importmap-rails"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 2.2"
gem "ruby-vips", "~> 2.0", require: false

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Audits gems for known security defects (use config/bundler-audit.yml to ignore issues)
  gem "bundler-audit", require: false

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false
  gem "faker"
  gem "dotenv-rails"
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"
  gem "bullet"
  gem "letter_opener"
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara"
  gem "selenium-webdriver"
end

# Form builder with Bootstrap-aware wrappers
gem "simple_form"

# Bootstrap compiled through Dart Sass
gem "dartsass-rails"
gem "bootstrap", "~> 5.3.3"

# Authentication
gem "devise"

# Soft delete
gem "paranoia"

# Audit history
gem "paper_trail"

# Application settings
gem "rails-settings-cached"

# Slugs
gem "friendly_id", "~> 5.7.0"

# Pagination
gem "pagy"

# Visit and event tracking
gem "ahoy_matey"

# A/B tests
gem "field_test"

# Attachments
gem "active_storage_validations", "~> 4.1"
gem "aws-sdk-s3", require: false

# Full text search
gem "pg_search"

# Ordered lists
gem "acts_as_list"

# Denormalised counts
gem "counter_culture", "~> 3.2"

# Input validation
gem "phonelib"
gem "valid_email2", "~> 7.1"
gem "validate_url"

# Geocoding
gem "geocoder", "~> 1.8", ">= 1.8.2"

# Presentation
gem "meta-tags"
gem "breadcrumbs_on_rails"

# Dyno autoscaling from request queue time (Rails Autoscale add-on)
gem "rails-autoscale-web"

# Security
gem "rack-attack"
gem "rack-cors"
gem "invisible_captcha"

# Integrations
gem "stripe"
gem "httparty"
gem "holidays"
gem "roo"

# json 3.0 dropped the two-argument JSON.parse that ActiveSupport still calls.
gem "json", "~> 2.7"

# Error reporting
gem "sentry-ruby"
gem "sentry-rails"
