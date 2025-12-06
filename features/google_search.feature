Feature: Google Search Validation

  @google
  Scenario: Search for a term on Google
    Given I am on the Google homepage
    When I search for "Capybara testing"
    Then I should see results related to "Capybara"
