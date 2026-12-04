# Reto MySQL 2 — Procedimiento almacenado

Ejercicio de MySQL sobre procedimientos almacenados y parámetros `IN` e `INOUT`.

## ¿Qué realiza?

El script `Reto.SQL`:

1. Crea la base de datos de práctica `tienda_virtual`.
2. Crea la tabla `productos` e inserta cinco productos.
3. Define el procedimiento `venderProducto`, que recibe el identificador de un producto y acumula su precio en una variable.
4. Ejecuta el procedimiento para dos productos y consulta el beneficio acumulado.

## Requisitos

- MySQL 8.0 o compatible.
- MySQL Workbench, DBeaver o cliente de consola.

## Ejecución

Abre `Reto.SQL` y ejecútalo completo desde tu cliente MySQL.

> **Atención:** el script elimina y vuelve a crear la base de datos `tienda_virtual`. No lo ejecutes si necesitas conservar datos existentes en una base con ese nombre.

## Archivo principal

- `Reto.SQL` — creación de la base de datos, tabla, procedimiento y ejecución de ejemplo.
