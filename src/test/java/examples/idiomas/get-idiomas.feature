Feature: Pruebas de obtención de idioma por ID (GET /idiomas/{id})

# Background: Configuración base para todos los escenarios de GET idiomas/{id}
Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def endpoint = '/idiomas'
    * def idiomaId = 1

# Escenario 1: Validar status 200 y tipo de dato en la respuesta
Scenario: Obtener idioma por ID y validar status 200 y tipo de dato en el body
    Given path endpoint, idiomaId
    When method get
    Then status 200
    # Validar que el body es un objeto y contiene los campos esperados
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }
    # Comentario: Se valida solo el tipo de dato, no valores exactos

# Escenario 2: Validar status 200 y que el id de la respuesta coincida con el solicitado
Scenario: Obtener idioma por ID y validar status 200 y coincidencia de id
    * def idSolicitado = 1
    Given path endpoint, idSolicitado
    When method get
    Then status 200
    # Validar que el id de la respuesta coincide con el solicitado
    And match response.id == idSolicitado
    # Comentario: Se valida coincidencia exacta de id
