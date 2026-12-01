# language: es
@no-funcional @HUNF-004
Característica: HUNF-004 - Confiabilidad e integridad
  Como administrador quiero que las operaciones confirmadas se almacenen de forma íntegra para confiar en la trazabilidad de los movimientos registrados.

  @AT-NF-004 @validacion-pendiente
  Escenario: Persistencia sin duplicidad
    Dado que el operario ha confirmado un ingreso de la placa "ABC-123"
    Y se han anotado el identificador, placa, fecha y hora originales de la operación
    Cuando el operario actualiza la aplicación, cierra sesión y vuelve a iniciar sesión
    Y el operario busca el ingreso confirmado
    Entonces el sistema conserva el identificador, placa, fecha y hora originales
    Y el sistema muestra exactamente un registro activo para esa placa
