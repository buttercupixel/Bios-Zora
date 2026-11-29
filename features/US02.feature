@EP02 @US02
Característica: US02 - Consultar la ficha del material

  Escenario: AT-03 - Consultar los datos declarados de un lote disponible
    Dado un lote disponible con una foto, cantidad de 25 kg y composición desconocida
    Cuando el receptor abre su ficha
    Entonces ve el material, la cantidad con unidad, el estado, la foto, el distrito, la modalidad y la fecha de actualización
    Y la composición figura como No declarado
    Y los documentos adjuntos se distinguen de lo declarado por el generador

  Esquema del escenario: AT-03B - Consultar un lote que ya no está disponible
    Dado un lote en estado "<estado>"
    Cuando el receptor abre la ficha desde un enlace guardado
    Entonces ve el estado "<estado>" y no puede iniciar una solicitud nueva

    Ejemplos:
      | estado   |
      | Retirado |
      | Entregado|
