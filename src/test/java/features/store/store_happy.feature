@store @happy @regression
Feature: Store Happy Path

  Background:
    * url baseUrl

  @TEST-1
  Scenario: Place order successfully
    * def orderRequest = read('classpath:data/store/order-valid.json')
    Given path 'store','order'
    And request orderRequest
    When method post
    Then status 200
    And match response.id == orderRequest.id

  @TEST-2
  Scenario: Get order by id
    Given path 'store','order', 5
    When method get
    Then status 200
    And match response == {id: 5, petId: '#number', quantity: '#number', shipDate: '#string', status: '#string', complete: '#boolean' }

  @TEST-3
  Scenario: Delete order successfully
    Given path 'store','order', 5
    When method delete
    Then status 200
    And match response == {code: 200, type: 'unknown', message: '5' }