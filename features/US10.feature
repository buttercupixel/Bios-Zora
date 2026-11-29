@EP02 @US10
Característica: US10 - Registrar preferencias de búsqueda

  Escenario: AT-16 - Guardar y reemplazar las preferencias
    Dado un receptor autenticado con preferencias de Plástico y Ate
    Cuando guarda las siguientes preferencias
      | material | distrito |
      | Textil   | Lima     |
      | Madera   | SJL      |
    Entonces al volver a su perfil se muestran los materiales Textil y Madera y los distritos Lima y SJL
    Y la siguiente consulta de recomendaciones usa los nuevos valores

  Escenario: AT-16B - Orientar a un receptor sin preferencias
    Dado un receptor que aún no ha guardado preferencias
    Cuando abre Mis coincidencias
    Entonces se le invita a configurarlas y puede abrir el catálogo general
