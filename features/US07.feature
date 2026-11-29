@EP01 @US07
Característica: US07 - Actualizar disponibilidad del lote

  Escenario: AT-06 - Retirar un lote propio
    Dado un lote propio disponible con solicitudes previas
    Cuando el generador retira su lote
    Entonces conserva el identificador y actualiza la fecha del cambio
    Y el lote desaparece de búsqueda y recomendaciones
    Y las solicitudes previas se conservan y el lote figura como Retirado

  Escenario: AT-06B - Actualizar la cantidad de un lote propio
    Dado un lote propio con 20 kg disponibles
    Cuando el generador cambia la cantidad a 12 kg
    Entonces se muestran 12 kg con el identificador original y una fecha de actualización nueva

  Esquema del escenario: AT-06C - Bloquear una edición no permitida
    Dado un lote con 20 kg disponibles
    Cuando "<persona>" intenta dejar la cantidad en <cantidad> kg
    Entonces se rechaza la actualización y el lote conserva 20 kg

    Ejemplos:
      | persona                  | cantidad |
      | el propietario           | -1       |
      | un generador de otro lote| 12       |
