# language: es
@EP-02 @HU-005
Característica: HU-005 - Consultar vehículos dentro
  Como operario de caseta quiero consultar los vehículos que se encuentran actualmente dentro para verificar el estado de la operación.

  Antecedentes:
    Dado que el operario ha iniciado sesión en ParkFlow Manager

  @AT-005.1
  Escenario: Consulta de vehículos activos
    Dado que existen las siguientes operaciones de prueba:
      | placa   | fecha      | hora  | estado  |
      | ABC-123 | 2026-12-01 | 10:00 | Dentro  |
      | DEF-456 | 2026-12-01 | 10:15 | Dentro  |
      | GHI-789 | 2026-12-01 | 09:00 | Cerrado |
    Cuando el operario consulta la lista de vehículos dentro
    Entonces el sistema muestra únicamente los siguientes vehículos:
      | placa   | fecha      | hora  |
      | ABC-123 | 2026-12-01 | 10:00 |
      | DEF-456 | 2026-12-01 | 10:15 |

  @AT-005.2
  Escenario: Sin vehículos activos
    Dado que no existen vehículos con ingreso activo
    Cuando el operario consulta la lista de vehículos dentro
    Entonces el sistema muestra la lista vacía
    Y el sistema informa que no existen vehículos actualmente dentro del estacionamiento
