# language: es
@EP-01 @HU-002
Característica: HU-002 - Registrar salida de vehículo
  Como operario de caseta quiero registrar la salida de un vehículo para mantener actualizado el estado de los vehículos que permanecen dentro del estacionamiento.

  Antecedentes:
    Dado que el operario ha iniciado sesión en ParkFlow Manager
    Y la capacidad configurada es de 65 espacios

  @AT-002.1
  Escenario: Registro exitoso de salida
    Dado que la placa "ABC-123" tiene un ingreso activo y hay 13 vehículos dentro
    Cuando el operario selecciona la operación y confirma la salida
    Entonces el sistema guarda la fecha y hora de salida y cierra el ingreso activo
    Y el vehículo deja de figurar en la lista de vehículos dentro
    Y el sistema muestra 12 espacios ocupados y 53 disponibles

  @AT-002.2
  Escenario: Vehículo sin ingreso activo
    Dado que la placa "QWE-456" no tiene ingreso activo y hay 12 vehículos dentro
    Cuando el operario intenta registrar su salida
    Entonces el sistema informa que no existe una operación activa
    Y el sistema no registra una salida
    Y el sistema mantiene 12 espacios ocupados y 53 disponibles

  @AT-002.3
  Escenario: Salida ya registrada
    Dado que la operación seleccionada de "ABC-123" ya tiene salida registrada y hay 12 vehículos dentro
    Cuando el operario intenta confirmar nuevamente la salida de esa operación
    Entonces el sistema informa que la operación ya fue cerrada
    Y el sistema conserva la fecha y hora de salida originales
    Y el sistema mantiene 12 espacios ocupados y 53 disponibles
