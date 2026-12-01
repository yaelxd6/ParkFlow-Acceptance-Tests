# language: es
@no-funcional @HUNF-001
Característica: HUNF-001 - Rendimiento
  Como operario de caseta quiero que las consultas frecuentes respondan rápidamente para atender vehículos sin generar demoras adicionales.

  @AT-NF-001 @validacion-pendiente
  Escenario: Tiempo de respuesta de consultas de disponibilidad
    Dado que existe un entorno de prueba documentado con capacidad de 65 espacios y 12 ingresos activos
    Y el operario ha iniciado sesión en ParkFlow Manager
    Cuando se ejecutan 20 consultas consecutivas de disponibilidad y se mide cada respuesta completa
    Entonces las 20 consultas finalizan correctamente
    Y el percentil 95 calculado por rango más próximo no supera 2 segundos
