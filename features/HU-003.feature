# language: es
@EP-01 @HU-003
Característica: HU-003 - Consultar permanencia e importe
  Como operario de caseta quiero consultar el tiempo de permanencia y el importe correspondiente para realizar el cobro con menor esfuerzo manual.

  Antecedentes:
    Dado que el operario ha iniciado sesión en ParkFlow Manager

  @AT-003.1
  Esquema del escenario: Cálculo según permanencia
    Dado que el vehículo tiene un ingreso activo a las 10:00 del mismo día
    Y la tarifa de prueba es de S/ 4.00 por hora o fracción
    Cuando el operario consulta la permanencia y el importe a las <hora_salida>
    Entonces el sistema muestra una permanencia de <permanencia>
    Y el sistema muestra un importe de S/ <importe>

    Ejemplos:
      | hora_salida | permanencia | importe |
      | 10:10       | 0 h 10 min  | 4.00    |
      | 11:00       | 1 h 00 min  | 4.00    |
      | 11:01       | 1 h 01 min  | 8.00    |
      | 12:30       | 2 h 30 min  | 12.00   |

  @AT-003.2
  Escenario: Tarifa no configurada
    Dado que el vehículo tiene un ingreso activo a las 10:00 del mismo día
    Y no hay una tarifa aplicable configurada
    Cuando el operario consulta la permanencia y el importe a las 11:00
    Entonces el sistema muestra una permanencia de 1 h 00 min
    Y el sistema informa que el importe no puede calcularse sin tarifa válida
    Y el sistema no presenta un importe como válido

  @AT-003.3
  Escenario: Hora de salida inválida
    Dado que el vehículo tiene un ingreso activo a las 10:00 del mismo día
    Y la tarifa de prueba es de S/ 4.00 por hora o fracción
    Cuando el operario intenta consultar la permanencia y el importe a las 09:30
    Entonces el sistema rechaza la consulta e informa que la hora no es válida
    Y el sistema no muestra una permanencia negativa ni un importe calculado a partir de ella
