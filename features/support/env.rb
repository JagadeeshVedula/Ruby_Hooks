require 'capybara'
require 'capybara/cucumber'
require 'selenium-webdriver'
require 'rspec'

# Configure Capybara to use Selenium with Chrome
Capybara.register_driver :selenium do |app|
  # Options for Chrome
  options = Selenium::WebDriver::Chrome::Options.new
  options.add_argument('--start-maximized')
  # options.add_argument('--headless') # Uncomment if you don't want to see the browser

  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

Capybara.default_driver = :selenium
Capybara.app_host = 'https://www.google.com'
Capybara.default_max_wait_time = 10
