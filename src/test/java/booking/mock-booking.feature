Feature: Mock Booking API — token auth + CRUD

  A self-contained Karate mock server. Each Scenario matches an
  incoming HTTP request by path + method and returns a canned response.
  This lets the pipeline run with zero external dependencies.

Scenario: pathMatches('/auth') && methodIs('post')
  * def responseStatus = 200
  * def response = { token: 'qasl-token-abc123' }

Scenario: pathMatches('/booking') && methodIs('post')
  * def responseStatus = 201
  * def response = { bookingid: 1 }

Scenario: pathMatches('/booking/{id}') && methodIs('get')
  * def responseStatus = 200
  * def response = { bookingid: '#(pathParams.id)', name: 'Elyer', product: 'QA Automation', price: 1500 }

Scenario: pathMatches('/booking/{id}') && methodIs('put')
  * def responseStatus = 200
  * def response = request

Scenario: pathMatches('/booking/{id}') && methodIs('delete')
  * def responseStatus = 204

Scenario:
  * def responseStatus = 404
  * def response = { error: 'not found' }
