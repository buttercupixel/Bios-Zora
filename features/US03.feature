@EP02 @US03
Característica: US03 - Buscar materiales por características

  Esquema del escenario: AT-04 - Combinar material, estado y distrito
    Dado un catálogo con estos lotes
      | id  | material | estado   | distrito | disponibilidad | cantidad |
      | 104 | Plástico | Limpio   | Ate      | Disponible     | 75 kg    |
      | 093 | Plástico | Limpio   | Lima     | Disponible     | 120 kg   |
      | 105 | Plástico | Limpio   | Ate      | Retirado       | 30 kg    |
      | 106 | Plástico | Mezclado | Ate      | Disponible     | 42 kg    |
      | 107 | Textil   | Limpio   | Ate      | Disponible     | 16 kg    |
    Cuando el receptor filtra por "<material>", "<estado>" y "<distrito>"
    Entonces se obtiene "<resultado>"
    Y cada lote mostrado incluye su cantidad y unidad
    Cuando el receptor limpia los filtros
    Entonces puede ver todos los lotes disponibles del catálogo

    Ejemplos:
      | material | estado | distrito          | resultado      |
      | Plástico | Limpio | Ate               | 104: 75 kg     |
      | Plástico | Limpio | Lima              | 093: 120 kg    |
      | Plástico | Limpio | Villa El Salvador | Sin resultados |
