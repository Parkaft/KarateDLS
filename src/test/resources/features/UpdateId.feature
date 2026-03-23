Feature: CRUD de Usuarios en ServeRest

  Background:
    * url baseUrl


  Scenario Outline: Actualizar usuario válido
    Given path '/usuarios'
    And request { "nome": "<nome>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    * def userId = response._id

    Given path '/usuarios/' + userId
    And request { "nome": "<nombreUpdate>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method put
    Then status 200
    And match response.message == "Registro alterado com sucesso"
    Examples:
      | nombreUpdate | nome     | email          | password | administrador |
      | Aaron        | Fernando | Fer34@test.com | 1234     | true          |


  Scenario Outline: Actualizar usuario con correo existente
    Given path '/usuarios'
    And request { "nome": "<nome>", "email": "<email>", "password": "<password>", "administrador": "<administrador>" }
    When method post
    Then status 201
    And match response.message == 'Cadastro realizado com sucesso'
    * def userId = response._id

    Given path '/usuarios/' + userId
    And request { "nome": "<nome>", "email": "<emailUpdate>", "password": "<password>", "administrador": "<administrador>" }
    When method put
    Then status 400
    And match response.message == "Este email já está sendo usado"
Examples:
| emailUpdate | nome     | email             | password | administrador |
| fulano@qa.com       | Fernando | Update3@test.com | 1234     | true          |