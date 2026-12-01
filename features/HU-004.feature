# language: es
@EP-02 @HU-004
Característica: HU-004 - Consultar espacios disponibles
  Como operario de caseta
  Quiero consultar la cantidad de espacios disponibles
  Para determinar si un nuevo vehículo puede ingresar al estacionamiento

  Antecedentes:
    Dado que el operario ha iniciado sesión en ParkFlow Manager

  @AT-004.1
  Esquema del escenario: Consulta de disponibilidad
    Dado que la capacidad total del estacionamiento es de <capacidad> espacios
    Y existen <vehiculos_activos> vehículos con ingreso activo
    Cuando el operario consulta el estado de ocupación
    Entonces el sistema muestra <ocupados> espacios ocupados
    Y el sistema muestra <disponibles> espacios disponibles

    Ejemplos:
      | capacidad | vehiculos_activos | ocupados | disponibles |
      | 40        | 27                | 27       | 13          |
      | 40        | 0                 | 0        | 40          |
      | 65        | 12                | 12       | 53          |
      | 65        | 64                | 64       | 1           |

  @AT-004.2
  Escenario: Estacionamiento completo
    Dado que la capacidad total del estacionamiento es de 40 espacios
    Y existen 40 vehículos con ingreso activo
    Cuando el operario consulta el estado de ocupación
    Entonces el sistema muestra 40 espacios ocupados
    Y el sistema muestra 0 espacios disponibles
    Y el sistema indica el estado "Estacionamiento completo"
