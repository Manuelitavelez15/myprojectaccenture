Feature: Pruebas de eliminación de idioma por ID (DELETE /idiomas/{id})

# Background: Configuración base para todos los escenarios de DELETE idiomas/{id}
  Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def endpoint = '/idiomas'
    * def idiomaId = 17

# Escenario: Validar status 204 y body vacío (no null)
  Scenario: Eliminar idioma por ID y validar status 204 y body vacío
    Given path endpoint, idiomaId
    When method delete
    Then status 204
    # Validar que el body está vacío (string vacío, no null)
    And match response == ''
    # Comentario: El body debe ser vacío, no null, según buenas prácticas REST
