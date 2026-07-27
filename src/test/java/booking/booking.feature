Feature: Booking API — full lifecycle (auth, create, read, update, delete)

  Demonstrates a real integration flow with Karate: token authentication,
  value chaining between calls (token and id reused across requests),
  JSON validation and CRUD — all against a self-contained mock server.

Background:
  * def server = karate.start('mock-booking.feature')
  * url 'http://localhost:' + server.port

Scenario: A booking is created, read, updated and deleted using a session token

  # 1) Authenticate and capture the token
  Given path 'auth'
  And request { username: 'admin', password: 'password123' }
  When method post
  Then status 200
  And match response.token == '#string'
  * def token = response.token

  # 2) Create a booking (token sent as cookie) and capture the id
  Given path 'booking'
  And header Cookie = 'token=' + token
  And request { name: 'Elyer', product: 'QA Automation', price: 1500 }
  When method post
  Then status 201
  And match response.bookingid == '#number'
  * def id = response.bookingid

  # 3) Read the booking back and validate the payload
  Given path 'booking', id
  When method get
  Then status 200
  And match response contains { name: 'Elyer', product: 'QA Automation', price: 1500 }

  # 4) Update the price and validate the change
  Given path 'booking', id
  And header Cookie = 'token=' + token
  And request { name: 'Elyer', product: 'QA Automation', price: 2000 }
  When method put
  Then status 200
  And match response.price == 2000

  # 5) Delete the booking
  Given path 'booking', id
  And header Cookie = 'token=' + token
  When method delete
  Then status 204
