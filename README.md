# Desarrollo de una Aplicación Móvil con Base de Datos Local SQLite — Inventario

- **Estudiante:** Carlos Josué Cienfuegos Mejía
- **Docente:** Juan José Santos Escobar
- **Asignatura:** Técnicas de Calidad de Software
- **Fecha:** 2 de diciembre de 2026

## 1. Objetivo del Proyecto
Desarrollar una aplicación móvil de gestión de inventario denominada **Inventario**, utilizando Flutter y SQLite como motor de persistencia local, aplicando arquitectura por capas, validación estricta de entradas, manejo de excepciones y pruebas funcionales documentadas.

## 2. Descripción de la Aplicación
La aplicación permite administrar productos mediante operaciones CRUD completas (**Create, Read, Update, Delete**) almacenadas localmente en la base de datos `inventario.db`. Los registros persisten de forma íntegra tras cerrar completamente la aplicación y volver a abrirla.

## 3. Tecnologías Utilizadas
- **Framework:** Flutter (SDK estable)
- **Lenguaje:** Dart
- **Base de datos local:** SQLite mediante `sqflite` (`^2.4.6`)
- **Gestión de rutas:** `path` (`^1.9.1`)
- **Plataforma objetivo:** Android (Emulador Pixel 7)
- **Control de versiones:** Git y GitHub

## 4. Requisitos para Ejecutar el Proyecto
- Flutter SDK instalado y configurado en el `PATH`.
- Android SDK con un emulador Android creado o dispositivo físico Android conectado con depuración USB.
- Conexión a internet para descargar paquetes desde `pub.dev`.

## 5. Instrucciones de Instalación y Ejecución
1. Clonar el repositorio:
   ```bash
   git clone [https://github.com/mejiajosue02-hash/laboratorio-inventario-sqlite.git](https://github.com/mejiajosue02-hash/laboratorio-inventario-sqlite.git)
   cd laboratorio-inventario-sqlite