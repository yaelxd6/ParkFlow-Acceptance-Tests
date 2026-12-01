# language: es
@no-funcional @HUNF-003
Característica: HUNF-003 - Seguridad
  Como administrador quiero que la información de supervisión esté disponible únicamente para usuarios autorizados para proteger los registros operativos del estacionamiento.

  @AT-NF-003 @validacion-pendiente
  Esquema del escenario: Control de acceso por rol
    Dado que el usuario de prueba está autenticado con el rol "<rol>"
    Cuando el usuario intenta acceder al resumen de supervisión administrativa
    Entonces el sistema produce el resultado "<acceso>"

    Ejemplos:
      | rol           | acceso                         |
      | Operario      | deniega acceso sin mostrar datos |
      | Administrador | permite acceso                   |
