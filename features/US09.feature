@EP01 @US09
Característica: US09 - Adjuntar evidencia del lote

  Escenario: AT-07 - Adjuntar y retirar evidencia de un lote propio
    Dado un lote propio editable con espacio disponible para adjuntos
    Cuando el generador añade una foto JPG de 5 MB y un PDF de 10 MB
    Entonces la foto puede verse en la ficha y el PDF se etiqueta Adjuntado por el generador
    Y la ficha no atribuye una certificación automática
    Cuando el propietario retira el PDF
    Entonces la foto y el lote se conservan

  Esquema del escenario: AT-07B - Rechazar evidencia fuera del límite
    Dado un lote propio con "<existentes>" ya adjuntos
    Cuando el propietario intenta añadir "<archivo>"
    Entonces el archivo se rechaza con una explicación y se conservan los adjuntos previos

    Ejemplos:
      | existentes | archivo                  |
      | 1 foto     | una foto JPG de 6 MB     |
      | 1 PDF      | un PDF de 11 MB          |
      | 5 fotos    | una sexta foto PNG       |
      | 2 PDF      | un tercer PDF            |
      | 1 foto     | una foto GIF de 1 MB     |
