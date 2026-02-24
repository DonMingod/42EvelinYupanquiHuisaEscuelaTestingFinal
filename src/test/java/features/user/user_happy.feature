@user @happy @regression
Feature: User Happy Path

  Background:
    * url baseUrl

  @TEST-1
  Scenario: Create user
    * def userRequest = read('classpath:data/user/user-valid.json')
    Given path 'user'
    And request userRequest
    When method post
    Then status 200

  @TEST-2
  Scenario: Create users with array
    * def usersArray = read('classpath:data/user/users-array-valid.json')
    Given path 'user','createWithArray'
    And request usersArray
    When method post
    Then status 200

  @TEST-3
  Scenario: Create users with list
    * def usersList = read('classpath:data/user/users-list-valid.json')
    Given path 'user','createWithList'
    And request usersList
    When method post
    Then status 200

  @TEST-4
  Scenario: Get user by username
    * def userRequest = read('classpath:data/user/user-valid.json')
    Given path 'user', userRequest.username
    When method get
    Then status 200
    And match response.username == userRequest.username

  @TEST-5
  Scenario: Update user
    * def userRequest = read('classpath:data/user/user-valid.json')
    * def updateUserRequest = read('classpath:data/user/user-update-valid.json')
    Given path 'user', userRequest.username
    And request updateUserRequest
    When method put
    Then status 200

  @TEST-6
  Scenario: Login user
    Given path 'user','login'
    And param username = 'user501'
    And param password = 'P@ssw0rd1'
    When method get
    Then status 200
    And match response == {"code":200,"type":"#string","message":"#string"}

  @TEST-7
  Scenario: Logout user
    Given path 'user','logout'
    When method get
    Then status 200

  @TEST-8
  Scenario: Delete user
    * def userRequest = read('classpath:data/user/user-valid.json')
    Given path 'user', userRequest.username
    When method delete
    Then status 200