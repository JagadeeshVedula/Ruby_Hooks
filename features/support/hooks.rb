# Default Before hook
Before do |scenario|
  puts "  [HOOK] Starting Scenario: #{scenario.name}"
  @step_counter = 0
end

# BeforeStep hook - Runs before each step
# Note: 'BeforeStep' is available in recent Cucumber versions. 
# If it fails, ensure cucumber >= 3.x
# BeforeStep hook - Runs before each step
# Note: 'BeforeStep' might not be available in all Cucumber versions.
# BeforeStep do |step|
#   @step_counter += 1
#   puts "    [HOOK - BeforeStep] About to execute step: #{step.text}"
#   
#   # Take screenshot before step
#   timestamp = Time.now.strftime('%Y%m%d-%H%M%S')
#   # Sanitize filename
#   safe_step_name = step.text.gsub(/[^0-9A-Za-z.\-]/, '_')
#   
#   file_path = "screenshots/step_#{@step_counter}_before_#{safe_step_name}_#{timestamp}.png"
#   
#   begin
#     # Capybara save_screenshot
#     # check if session is active
#     if Capybara.current_session.driver.browser
#        page.save_screenshot(file_path)
#        puts "      -> Screenshot saved: #{file_path}"
#     end
#   rescue => e
#     puts "      -> Could not save screenshot (browser might not be open yet): #{e.message}"
#   end
# end

# AfterStep hook - Runs after each step
AfterStep do |result, step|
  puts "    [HOOK - AfterStep] Finished step: #{step.text} | Result: #{result}"
  
  # Take screenshot after step
  timestamp = Time.now.strftime('%Y%m%d-%H%M%S')
  safe_step_name = step.text.gsub(/[^0-9A-Za-z.\-]/, '_')
  
  file_path = "screenshots/step_#{@step_counter}_after_#{safe_step_name}_#{timestamp}.png"
  
  begin
     page.save_screenshot(file_path)
     puts "      -> Screenshot saved: #{file_path}"
  rescue => e
    puts "      -> Could not save screenshot: #{e.message}"
  end
end

# After hook
After do |scenario|
  if scenario.failed?
    puts "  [HOOK] Scenario failed!"
  end
  puts "  [HOOK] Finished Scenario: #{scenario.name}"
end
