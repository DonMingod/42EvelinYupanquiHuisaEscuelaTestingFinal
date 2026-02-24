@user @unhappy @regression
Feature: User Unhappy Path

  Background:
    * url baseUrl

  @TEST-1
  Scenario: Create invalid user
    * def invalidUser = read('classpath:data/user/user-invalid.json')
    Given path 'user'
    And request invalidUser
    When method post
    Then status 500
    And match response == { code: 500, type: '#string', message: '#string' }

  @TEST-2
  Scenario: Login with invalid credentials should fail (ISSUE - backend returns 200)
    Given path 'user','login'
    And param username = 'no_useref*¨}{´$##43@43'
    And param password = 'bad_pass#$#$3}{}++@'
    When method get
    Then status 200
    * karate.log('KNOWN ISSUE: endpoint /user/login no valida credenciales, debería devolver 400/401')

  @TEST-3
  Scenario: Get non-existent user
    Given path 'user','no_such_user'
    When method get
    Then status 404
    And match response == { code: 1, type: 'error', message: 'User not found' }

  @TEST-4
  Scenario: Update non-existent user -> 500
    * def updateUserRequest = read('classpath:data/user/user-update-invalid.json')
    Given path 'user','no_such_user'
    And request updateUserRequest
    When method put
    Then status 500
    And match response == { code: 500, type: 'unknown', message: 'something bad happened' }

  @TEST-5
  Scenario: Delete non-existent user -> 404
    Given path 'user','no_such_user'
    When method delete
    Then status 404