@EP06 @US20
Característica: US20 - Recuperar información registrada

  Escenario: AT-18 - Restaurar lotes e intercambios en un entorno aislado
    Dado una copia diaria cifrada y con acceso restringido a los operadores autorizados
    Y existe una muestra documentada para comparar cantidades, estados y adjuntos
    Cuando se simula una falla y se restaura la copia en un entorno aislado
    Entonces se recuperan los registros y adjuntos de la muestra sin alterar sus valores
    Y se cumplen estos límites
      | antigüedad máxima de la copia | tiempo máximo para restablecer el servicio |
      | 24 horas                      | 4 horas                                   |

  Esquema del escenario: AT-18B - Registrar una falla y repetir el ensayo
    Dado un ensayo de recuperación con seguimiento de incidentes
    Cuando falla "<etapa>"
    Entonces se registra el incidente y la historia permanece pendiente de aceptación
    Y se requiere un nuevo ensayo satisfactorio

    Ejemplos:
      | etapa         |
      | la copia      |
      | la restauración |
