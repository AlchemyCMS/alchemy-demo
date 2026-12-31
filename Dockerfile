# syntax=docker/dockerfile:1
# check=error=true

# Base images: https://github.com/blish/ruby-docker
# Pinned by digest; Dependabot updates tag and digest weekly. Keep the Ruby version in sync with .ruby-version.
FROM ghcr.io/blish/ruby:4.0.10-vips-build@sha256:7c2e884406e4e98402f0a4d83853225e1cc09b3e66abcc6c09e5ed003faee5da AS build

# Rails app lives here
WORKDIR /rails

# Set production environment
ENV RAILS_ENV=production \
    NODE_ENV=production \
    BUNDLE_WITHOUT=development:test

COPY Gemfile Gemfile.lock .ruby-version ./
RUN bundle install && \
    rm -rf ~/.bundle "${BUNDLE_PATH}"/ruby/*/cache

# Copy application code
COPY . .

# Precompile bootsnap code for faster boot times
RUN bundle exec bootsnap precompile app/ lib/

# Precompiling assets for production without requiring secret RAILS_MASTER_KEY
RUN SECRET_KEY_BASE_DUMMY=1 ./bin/rails assets:precompile

FROM ghcr.io/blish/ruby:4.0.10-vips@sha256:1b37eda25c51708503c263b08d318307273971ceae15a8dcad2240be5f7cb2b3
WORKDIR /rails

ENV BUNDLE_WITHOUT=development:test
ENV RAILS_SERVE_STATIC_FILES=true

COPY --chown=rails:rails --from=build /usr/local/bundle /usr/local/bundle
COPY --chown=rails:rails --from=build /rails /rails

# Start server via Thruster by default, this can be overwritten at runtime
EXPOSE 80
CMD ["./bin/thrust", "./bin/rails", "server"]
