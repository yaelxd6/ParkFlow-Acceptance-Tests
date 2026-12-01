# language: es
@no-funcional @HUNF-002
Característica: HUNF-002 - Usabilidad
  Como operario de caseta quiero ejecutar las operaciones principales mediante una interfaz sencilla y con pocos pasos para reducir errores durante periodos de alta demanda.

  @AT-NF-002 @validacion-pendiente
  Escenario: Flujo de ingreso simple sin ayuda
    Dado que un participante de prueba se encuentra en el panel operativo con espacios disponibles
    Y la placa "ABC-123" no tiene ingreso activo
    Cuando el participante realiza sin ayuda la tarea de registrar el ingreso de "ABC-123"
    Entonces el participante completa la tarea correctamente
    Y el flujo utiliza como máximo 3 pasos principales
    Y el participante no comete errores críticos
