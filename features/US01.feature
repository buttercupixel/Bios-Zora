@EP01 @US01
Característica: US01 - Publicar un lote

  Esquema del escenario: AT-01 - Publicar con los datos obligatorios
    Dado un generador autenticado con un lote de PET limpio en Ate y una foto JPG de 5 MB
    Cuando publica <cantidad> "<unidad>" en modalidad "<modalidad>" con precio "<precio>"
    Entonces se genera un identificador y el lote queda Disponible
    Y la ficha muestra "<importe>" y la cantidad en la unidad declarada

    Ejemplos:
      | cantidad | unidad  | modalidad | precio | importe         |
      | 25       | kg      | Venta     | 2      | S/ 2 por kg     |
      | 4        | bolsas  | Donación  | vacío  | Gratis          |
      | 8        | unidades| Venta     | 3      | S/ 3 por unidad |

  Esquema del escenario: AT-02 - Conservar el formulario si un dato impide publicar
    Dado un generador con los demás campos obligatorios válidos para una venta
    Cuando intenta publicar con "<campo>" igual a "<valor>"
    Entonces se indica el error en "<campo>"
    Y se conservan los datos ingresados y no se crea ningún lote

    Ejemplos:
      | campo    | valor  |
      | cantidad | vacío  |
      | cantidad | 0      |
      | cantidad | -1     |
      | unidad   | vacío  |
      | distrito | vacío  |
      | modalidad| vacío  |
      | precio   | 0      |
      | foto     | ausente|
      | foto     | GIF    |

  Escenario: AT-01B - Mostrar características desconocidas en la ficha
    Dado un lote con todos los datos obligatorios y composición declarada como Desconocida
    Cuando el generador publica el lote
    Entonces aparece la composición como No declarado y se conserva la unidad original
