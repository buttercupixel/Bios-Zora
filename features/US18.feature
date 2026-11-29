@EP06 @US18
Característica: US18 - Consultar resultados con rapidez

  Escenario: AT-17 - Medir el servicio de búsqueda bajo la carga definida
    Dado un entorno de prueba con hardware, conexión y conjunto de datos documentados
    Cuando se ejecuta la búsqueda con las siguientes condiciones
      | lotes | resultados por página | usuarios concurrentes | duración   |
      | 10000 | 20                    | 50                    | 10 minutos |
    Entonces el percentil 95 del tiempo de respuesta es como máximo 2 segundos
    Y la tasa de errores es menor que 1 por ciento
    Y se conservan las mediciones del ensayo

  Esquema del escenario: AT-17B - Evaluar los límites con valores de ejemplo
    Dado un ensayo con las condiciones de carga definidas
    Cuando se evalúa un percentil 95 de <segundos> segundos y una tasa de errores de <errores> por ciento
    Entonces el resultado esperado de la evaluación es "<resultado>"

    Ejemplos:
      | segundos | errores | resultado    |
      | 2        | 0.99    | Aceptado     |
      | 2.01     | 0.5     | No aceptado  |
      | 1.5      | 1       | No aceptado  |
