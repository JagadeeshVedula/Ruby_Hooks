Feature: Testing Listeners

  @special
  Scenario: Simple listener test
    Given I perform an action
    Then the listener should catch it
