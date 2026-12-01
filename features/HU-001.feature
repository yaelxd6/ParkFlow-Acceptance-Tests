# language: es
@EP-01 @HU-001
Característica: HU-001 - Registrar ingreso de vehículo
  Como operario de caseta
  Quiero registrar el ingreso de un vehículo mediante su placa
  Para mantener actualizado el control de vehículos dentro del estacionamiento

  Antecedentes:
    Dado que el operario ha iniciado sesión en ParkFlow Manager
    Y la capacidad configurada es de 65 espacios

  @AT-001.1
  Escenario: Registro exitoso de ingreso
    Dado que hay 12 vehículos dentro del estacionamiento
    Y la placa "ABC-123" no tiene un ingreso activo
    Cuando el operario registra la placa "ABC-123" y confirma el ingreso
    Entonces el sistema registra la placa con la fecha y hora actuales
    Y el vehículo figura dentro del estacionamiento
    Y el sistema muestra 13 espacios ocupados y 52 disponibles

  @AT-001.2
  Escenario: Registro del último espacio disponible
    Dado que hay 64 vehículos dentro del estacionamiento
    Y la placa "DEF-456" no tiene un ingreso activo
    Cuando el operario registra la placa "DEF-456" y confirma el ingreso
    Entonces el sistema confirma el ingreso
    Y el sistema muestra 65 espacios ocupados y 0 disponibles

  @AT-001.3
  Escenario: Ingreso cuando la capacidad está agotada
    Dado que hay 65 vehículos dentro del estacionamiento
    Y la placa "GHI-789" no tiene un ingreso activo
    Cuando el operario intenta registrar el ingreso de la placa "GHI-789"
    Entonces el sistema informa que no hay capacidad disponible
    Y el sistema no registra el ingreso
    Y el sistema mantiene 65 espacios ocupados y 0 disponibles

  @AT-001.4
  Esquema del escenario: Validación de placa
    Dado que hay 12 vehículos dentro del estacionamiento
    Y no existe un ingreso activo para la placa de prueba
    Cuando el operario ingresa la placa "<placa>" e intenta confirmar
    Entonces el sistema produce el resultado "<resultado>"
    Y el sistema muestra <ocupados> espacios ocupados y <disponibles> disponibles

    Ejemplos:
      | placa   | resultado                               | ocupados | disponibles |
      | ABC-123 | registra el ingreso                     | 13       | 52          |
      | abc123  | normaliza en mayúsculas y registra       | 13       | 52          |
      | AB-12   | rechaza por formato no válido           | 12       | 53          |
      | ABC-12# | rechaza por formato no válido           | 12       | 53          |
      |         | solicita la placa y no registra ingreso | 12       | 53          |

  @AT-001.5
  Escenario: Placa con ingreso activo
    Dado que hay 12 vehículos dentro del estacionamiento
    Y la placa "ABC-123" tiene un ingreso activo
    Cuando el operario intenta registrar nuevamente la placa "ABC-123"
    Entonces el sistema informa que el vehículo ya se encuentra dentro
    Y el sistema no crea un segundo ingreso para esa placa
    Y el sistema mantiene 12 espacios ocupados y 53 disponibles

  @AT-001.6 @validacion-pendiente
  Escenario: Tiempo objetivo de registro
    Dado que hay espacios disponibles y la placa "JKL-012" no tiene un ingreso activo
    Cuando el operario abre el formulario y completa el ingreso de la placa "JKL-012"
    Entonces el tiempo medido desde la apertura del formulario hasta la confirmación es menor a 15 segundos
