Feature: Pruebas de actualización de idioma por ID (PUT /idiomas/{id})

# Background: Configuración base para todos los escenarios de PUT idiomas/{id}
  Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def endpoint = '/idiomas'
    * def idiomaId = 1
    * def idiomaRequest = { idioma: 'Inglés', descripcion: 'Idioma hablado en varios países' }

# Escenario 1: Validar status 200 y tipo de dato en la respuesta (actualizando mínimo un campo)
  Scenario: Actualizar idioma y validar status 200 y tipo de dato en el body
    Given path endpoint, idiomaId
    And request idiomaRequest
    When method put
    Then status 200
    # Validar que el body es un objeto y contiene los campos esperados
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }
    # Comentario: Se valida solo el tipo de dato, no valores exactos

# Escenario 2: Validar status 200 y valores completos en la respuesta (actualizando mínimo un campo)
  Scenario: Actualizar idioma y validar status 200 y valores completos del body
    * def nuevoIdioma = { idioma: 'Italiano', descripcion: 'Idioma hablado en Italia' }
    Given path endpoint, idiomaId
    And request nuevoIdioma
    When method put
    Then status 200
    # Validar el body completo, todos los valores
    And match response == { id: '#(idiomaId)', idioma: 'Italiano', descripcion: 'Idioma hablado en Italia' }
    # Comentario: Se valida el valor exacto de idioma y descripcion, id solo tipo
