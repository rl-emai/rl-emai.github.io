# Use Ruby 3.3 as specified in the GitHub Actions workflow
FROM ruby:3.3-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /srv/jekyll

# Copy Gemfile and Gemfile.lock first for better Docker layer caching
COPY Gemfile Gemfile.lock ./

# Install Ruby dependencies
RUN bundle config --global frozen 1 && \
    bundle config --global build.nokogiri --use-system-libraries && \
    bundle install --without development test

# Copy the rest of the application
COPY . .

# Expose Jekyll's default port
EXPOSE 4000

# Default command - can be overridden when running the container
CMD ["bundle", "exec", "jekyll", "serve", "--host", "0.0.0.0", "--port", "4000"]
