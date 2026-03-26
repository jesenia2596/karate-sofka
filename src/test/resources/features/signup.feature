Feature: Validate sign up

  Background:
    * def username = 'test-sofka12'
    * def apiUrl = 'https://api.demoblaze.com/signup'

  Scenario: Try to sign up with not existing user

    Given url apiUrl
    And request { "username": "#(username)", "password": "#(username)" }
    When method POST
    Then status 200

    * def cleanResponse = response.trim()
    * match cleanResponse == '""'

  Scenario: Try to sign up with existing user

    Given url apiUrl
    And request { "username": "#(username)", "password": "#(username)" }
    When method POST
    Then status 200

    * match response.errorMessage == "This user already exist."