Feature: Validate login

  Background:
    * def apiUrl = 'https://api.demoblaze.com/login'

  Scenario: Try to login with correct user and password

    Given url apiUrl
    And request { "username": "test-sofka9", "password": "dGVzdC1zb2ZrYTk=" }
    When method POST
    Then status 200

  Scenario: Try to login with incorrect user and password

    Given url apiUrl
    And request { "username": "test-sofka9", "password": "123123" }
    When method POST
    Then status 200
    * match response.errorMessage == "Wrong password."