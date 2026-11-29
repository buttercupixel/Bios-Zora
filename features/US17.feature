@EP06 @US17
Característica: US17 - Proteger información y permisos

  Esquema del escenario: AT-13 - Denegar acceso a recursos privados de otra organización
    Dado un ambiente controlado con dos organizaciones de prueba y una sesión activa en la primera
    Cuando esa sesión intenta "<operación>" un "<recurso>" privado de la segunda organización
    Entonces se devuelve 403 o 404 sin revelar contenido privado
    Y el estado del recurso se conserva

    Ejemplos:
      | operación | recurso   |
      | leer      | lote      |
      | modificar | lote      |
      | leer      | solicitud |
      | modificar | solicitud |
      | leer      | mensaje   |
      | modificar | mensaje   |

  Escenario: AT-13B - Comprobar los controles de sesión y protección de datos
    Dado un entorno de pruebas con una cuenta de prueba
    Cuando se revisan las solicitudes de autenticación y de datos privados autorizadas
    Entonces el tráfico usa HTTPS y las credenciales solo se almacenan como hash con sal
    Y no aparecen contraseñas en respuestas ni registros
    Cuando se consulta un recurso privado sin sesión o después de cerrarla
    Entonces se devuelve 401 sin exponer contenido privado
