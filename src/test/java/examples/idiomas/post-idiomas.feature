Feature: Pruebas de creación de idiomas (POST /idiomas)

# Background: Configuración base para todos los escenarios de POST idiomas
  Background:
    # Usar el servidor de producción
    * url 'https://labqa-api-rest-crud-basic-tqa.onrender.com/api/v1'
    * def endpoint = '/idiomas'
    * def idiomaRequest = { idioma: 'Francés', descripcion: 'Idioma hablado en Francia' }

# Escenario 1: Validar status 201 y tipo de dato en la respuesta
  Scenario: Crear idioma y validar status 201 y tipo de dato en el body
    Given path endpoint
    And request idiomaRequest
    When method post
    Then status 201
    # Validar que el body es un objeto y contiene los campos esperados
    And match response == { id: '#number', idioma: '#string', descripcion: '#string' }
    # Comentario: Se valida solo el tipo de dato, no valores exactos

# Escenario 2: Outline con dos ejemplos, validando status 201 y valores completos (excepto id)
  Scenario Outline: Crear idioma y validar status 201 y valores completos del body: <idioma>
    Given path endpoint
    And request { idioma: '<idioma>', descripcion: '<descripcion>' }
    When method post
    Then status 201
    # Validar el body completo, el id solo tipo de dato
    And match response == { id: '#number', idioma: '<idioma>', descripcion: '<descripcion>' }
    # Comentario: Se valida el valor exacto de idioma y descripcion, id solo tipo

    Examples:
      | idioma    | descripcion                               |
      | Aleman    | Idioma hablado principalmente en Alemania |
      | Portugues | Idioma hablado en Brasil                  |
