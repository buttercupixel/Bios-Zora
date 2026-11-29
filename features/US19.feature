@EP06 @US19
Característica: US19 - Publicar desde una pantalla móvil

  Esquema del escenario: AT-14 - Completar los recorridos en diferentes anchos
    Dado el navegador de prueba con un ancho de <ancho> píxeles a zoom de <zoom> por ciento
    Cuando un generador publica un lote y un receptor consulta la ficha y envía una solicitud
    Entonces los recorridos se completan sin desplazamiento horizontal
    Y los controles están etiquetados y sus botones de acción quedan visibles o alcanzables

    Ejemplos:
      | ancho | zoom |
      | 360   | 100  |
      | 768   | 100  |
      | 1366  | 100  |
      | 1366  | 200  |

  Escenario: AT-14B - Navegar por teclado y reconocer un error sin depender del color
    Dado un formulario de publicación con un campo obligatorio vacío
    Cuando el generador recorre los campos y envía el formulario solo con el teclado
    Entonces el foco se mantiene visible y llega al campo inválido
    Y se presenta un mensaje de texto junto al campo
