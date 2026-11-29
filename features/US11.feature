@EP02 @US11
Característica: US11 - Recibir coincidencias explicables

  Escenario: AT-08 - Ordenar las coincidencias disponibles y explicar por qué aparecen
    Dado un receptor con preferencias de Plástico y Ate
    Y existen estos lotes en Ate del material Plástico
      | id  | actualización | disponibilidad | propietario     |
      | 101 | 2026-10-10    | Disponible     | otra empresa    |
      | 103 | 2026-10-12    | Disponible     | otra empresa    |
      | 102 | 2026-10-12    | Disponible     | otra empresa    |
      | 104 | 2026-10-13    | Retirado       | otra empresa    |
      | 105 | 2026-10-14    | Disponible     | propio receptor |
    Cuando el receptor consulta sus coincidencias
    Entonces se muestran solo 102, 103 y 101 en ese orden
    Y se explica que coinciden por material y distrito sin garantizar compatibilidad técnica

  Escenario: AT-08B - Ofrecer búsqueda manual si no hay coincidencias
    Dado un receptor sin lotes disponibles que coincidan con sus preferencias
    Cuando consulta sus coincidencias
    Entonces se informa que no hay coincidencias y se ofrece una búsqueda manual
