@EP01 @US08
Característica: US08 - Describir características específicas

  Esquema del escenario: AT-15 - Mostrar campos según el material
    Dado un lote de "<material>" medido en "<unidad>"
    Cuando el generador registra "<atributos>", la procedencia y el tiempo de almacenamiento
    Entonces la ficha muestra los valores declarados y conserva la unidad "<unidad>"

    Ejemplos:
      | material | unidad | atributos                        |
      | Plástico | kg     | resina, color y limpieza         |
      | Textil   | bolsas | tejido, mezcla y tamaño aproximado |

  Escenario: AT-15B - Declarar una mezcla sin porcentajes conocidos
    Dado un lote textil de 4 bolsas cuya composición se desconoce
    Cuando el generador registra que es una mezcla sin indicar porcentajes
    Entonces la ficha muestra Mezcla de composición no determinada
    Y conserva 4 bolsas sin calcular pureza ni equivalencia en kg
