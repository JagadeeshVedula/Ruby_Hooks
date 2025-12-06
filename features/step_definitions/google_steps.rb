require 'capybara/dsl'

Given("I am on the Google homepage") do
  visit '/'
  # Handle cookie consent if it appears (optional, often needed for Google)
  if page.has_button?('Recall') # Just a dummy check, logic varies by region
    # generic logic
  end 
end

When("I search for {string}") do |term|
  # Finding the search bar. Google's search input name is usually 'q'
  fill_in 'q', with: term
  
  # Pressing enter is often more reliable than finding the search button which might be obscured
  find('[name="q"]').send_keys(:enter)
end

Then("I should see results related to {string}") do |term|
  expect(page).to have_content(term)
end
