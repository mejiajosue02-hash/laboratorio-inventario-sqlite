# Matriz de Pruebas Funcionales — Aplicación Inventario (SQLite)

- **Estudiante:** Carlos Josué Cienfuegos Mejía
- **Docente:** Juan José Santos Escobar
- **Asignatura:** Técnicas de Calidad de Software
- **Fecha de ejecución:** 2 de diciembre de 2026
- **Plataforma de prueba:** Emulador Android Pixel 7 (API Android)

| ID | Prueba | Resultado obtenido | Estado | Observaciones |
| :--- | :--- | :--- | :---: | :--- |
| **P01** | Consultar con BD vacía | Al iniciar la aplicación por primera vez, se creó `inventario.db` y se mostró el ícono y mensaje «No hay productos registrados». | Aprobada | Evidencia en `docs/evidencias/E1_base_datos.png`. |
| **P02** | Crear registro | Se ingresó `Cuaderno`, `Rayado`, `3.50`, `25`. Se mostró el SnackBar «Producto guardado» y el registro apareció en la lista. | Aprobada | Evidencia en `docs/evidencias/E2_registro.png`. |
| **P03** | Consultar registros | La tarjeta `ProductoCard` renderizó correctamente nombre, descripción, precio (`$3.50`) y cantidad (`25`). | Aprobada | Verificado en listado principal. |
| **P04** | Crear varios registros | Se agregaron `Lápiz`, `Borrador` y `Regla`. Los 4 productos se mostraron ordenados alfabéticamente (`ORDER BY nombre COLLATE NOCASE ASC`). | Aprobada | Evidencia en `docs/evidencias/E3_consulta.png`. |
| **P05** | Actualizar registro | Se editó `Cuaderno` cambiando precio a `4.00` y cantidad a `20`. La lista se refrescó con los nuevos valores y mostró «Producto actualizado». | Aprobada | Evidencias en `E4_actualizacion_antes.png` y `E4_actualizacion_despues.png`. |
| **P06** | Eliminar registro | Se presionó eliminar en `Regla` y se confirmó en el diálogo. Desapareció de la lista y mostró «Producto eliminado». | Aprobada | Evidencia en `docs/evidencias/E5_eliminacion.png`. |
| **P07** | Eliminar y cancelar | Se presionó eliminar en `Lápiz` y luego «Cancelar» en el `AlertDialog`. El producto permaneció intacto en la base de datos. | Aprobada | Verificado sin alteración en SQLite. |
| **P08** | Nombre vacío | Al intentar guardar con el campo nombre vacío, el formulario bloqueó el envío y mostró «El nombre es obligatorio». | Aprobada | Evidencia en `docs/evidencias/E6_validaciones.png`. |
| **P09** | Precio no numérico | Al ingresar `abc` en precio, el validador mostró «Ingrese un precio numérico» e impidió guardar. | Aprobada | Evidencia en `docs/evidencias/E6_validaciones.png`. |
| **P10** | Precio negativo | Al ingresar `-5` en precio, el validador mostró «El precio no puede ser negativo» e impidió guardar. | Aprobada | Evidencia en `docs/evidencias/E6_validaciones.png`. |
| **P11** | Cantidad inválida | Al ingresar `2.5` y `-1` en cantidad, el formulario mostró «Ingrese una cantidad entera válida» y «La cantidad no puede ser negativa». | Aprobada | Evidencia en `docs/evidencias/E6_validaciones.png`. |
| **P12** | Descripción vacía | Se registró `Lápiz` dejando la descripción en blanco. Se guardó correctamente y en el listado mostró «Sin descripción». | Aprobada | Evidencia en `docs/evidencias/E3_consulta.png`. |
| **P13** | Cerrar aplicación | Se abrió el selector de aplicaciones recientes de Android y se deslizó la app para detener su proceso por completo. | Aprobada | Cierre total verificado. |
| **P14** | Volver a abrir | Se abrió nuevamente la aplicación desde el cajón de aplicaciones de Android sin errores de inicialización. | Aprobada | Apertura limpia. |
| **P15** | Confirmar persistencia | Al reabrir, continuaban almacenados `Borrador`, `Cuaderno` (`$4.00`, `20`) y `Lápiz`, manteniendo la edición y eliminación previas. | Aprobada | Evidencia en `docs/evidencias/E7_persistencia.png`. |
| **P16** | Vaciar lista y reabrir | Se eliminaron los productos restantes, se cerró la app desde recientes y al volver a abrir mostró «No hay productos registrados». | Aprobada | Ciclo completo validado. |