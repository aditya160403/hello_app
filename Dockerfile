# Dockerfile
FROM ruby:3.2

# Install dependencies
RUN apt-get update -qq && apt-get install -y nodejs build-essential

# Set the working directory in the container
WORKDIR /app

# Copy Gemfile and Gemfile.lock to the container
COPY Gemfile Gemfile.lock ./

# Install the gems
RUN bundle install

# Copy the rest of the application code to the container
COPY . .

# Expose port 8080 for Unicorn to listen on
EXPOSE 8080

# Define the command to run the application
CMD ["bundle", "exec", "unicorn", "-c", "config/unicorn.rb"]

