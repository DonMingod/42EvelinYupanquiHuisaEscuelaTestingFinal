@store @unhappy @regression
Feature: Store - unhappy / negative cases

  Background:
    * url baseUrl
    * header Authorization = 'Bearer ' + authToken

  @TEST-1
  Scenario: Create order with invalid data -> 500
    * def invalidOrder = read('classpath:data/store/order-invalid.json')
    Given path 'store', 'order'
    And request invalidOrder
    When method post
    Then status 500
    And match response == { code: 500, type: '#string', message: '#string' }

  @TEST-2
  Scenario: Get non-existent order -> 404
    Given path 'store', 'order', 999999
    When method get
    Then status 404

  @TEST-3
  Scenario: Delete non-existent order -> 404
    Given path 'store','order', 999999
    When method delete
    Then status 404
    And match response == { code: 404, type: 'unknown', message: 'Order Not Found' }