# La huella de la actividad espacial

Práctica de **Adquisición y Preparación de Datos** (Grado en Inteligencia Artificial, Universidad de Alicante, curso 2026-27).

Estudiamos la contaminación que deja la actividad espacial entre **2020 y 2022**: las emisiones de los lanzamientos y de las reentradas de objetos en la atmósfera, y la basura espacial que sigue en órbita. Para ello combinamos el inventario de emisiones de UCL con el catálogo GCAT, construimos un almacén de datos en MySQL, lo cargamos con un proceso ETL en Pentaho, transformamos los lanzamientos a tripletas schema.org y creamos dos visualizaciones.

**Autores:** Marcos Hernández Juárez, Sara Pérez Peraza, Lucía Monteagudo Castellanos y Daniel Paredes Valverde.

## Casos de uso

| Caso | Pregunta | Métrica |
|---|---|---|
| CU1 | ¿Cómo evolucionan los lanzamientos y sus emisiones por año? ¿Qué cohetes emiten más? | Toneladas totales y medias por sustancia |
| CU2 | ¿Cómo se reparten los lanzamientos y las emisiones por país de la base? | Lanzamientos y toneladas por país |
| CU3 | ¿Cuántas reentradas hay cada año y qué emisiones se les atribuyen? | Reentradas, toneladas y % asociadas a GCAT |
| CU4 | ¿Cuántos objetos no funcionales siguen en órbita y cómo se reparten? | Número y % por tipo y región orbital |

## Estructura del repositorio

| Carpeta | Contenido |
|---|---|
| `datos/` | Ficheros de entrada: CSV de UCL (lanzamientos y reentradas) y TSV de GCAT. |
| `almacen/` | Script SQL del almacén y diagrama. |
| `transformaciones/` | ETL de Pentaho: job y sus 20 transformaciones. |
| `resultados/` | CSV que genera el ETL: datos preparados e incidencias. |
| `tripletas/` | Lanzamientos en RDF, muestra para el validador y plantilla de RDF Transform. |
| `visualizaciones/` | Consultas SQL e imágenes de los dos gráficos. |
| `memoria/` | Memoria de la práctica en PDF. |

## Cómo reproducir el trabajo

1. **Crear el almacén.** Ejecutar `01_crear_almacen_mysql.sql` en MySQL. Crea la base de datos `almacen_espacial`.
2. **Ejecutar el ETL.** Abrir `transformaciones/00_EJECUTAR_APARTADO_4.kjb` en Pentaho Data Integration y lanzarlo con estos parámetros:
   - `DATA_DIR`: ruta **absoluta** a la carpeta `datos/`.
   - `OUT_DIR`: ruta absoluta a la carpeta `resultados/`.
   - `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD`: conexión a MySQL.
   - `DB_NAME`: `almacen_espacial`.
   - `ANIO_INICIO` = 2020, `ANIO_FIN` = 2022, `FECHA_CORTE` = 2026-10-16.

   El job prepara las tablas de trabajo, lee los ficheros, integra y limpia los datos, los enriquece con Wikidata, registra las incidencias en `etl_incidencias` y carga el almacén en una sola transacción que comprueba que filas y sumas cuadran.
3. **Generar las tripletas.** Abrir `resultados/lanzamientos_preparados.csv` en OpenRefine con la extensión RDF Transform, importar la plantilla `tripletas/plantilla_rdf_transform.json` y exportar a Turtle. La muestra en JSON-LD se validó en el Schema Markup Validator sin errores ni advertencias.
4. **Visualizaciones.** Ejecutar `visualizaciones/consultas.sql` sobre el almacén y cargar los CSV en Datawrapper:
   - mapa de símbolos de las bases de lanzamiento (CU2);
   - emisiones de los lanzamientos por mes y sustancia (CU1).

## Licencia

El código de este repositorio (SQL, transformaciones de Pentaho y plantillas) se publica bajo la licencia **MIT** (ver `LICENSE`).

Los datos no son nuestros. Proceden de GCAT (J. McDowell, licencia CC BY 4.0) y del inventario de emisiones de UCL, y se reutilizan citando su procedencia (ver Referencias).

## Referencias

1. McDowell, J. C. (2026). *General Catalog of Artificial Space Objects (GCAT)*. https://planet4589.org/space/gcat/
2. Ryan, R. G., Marais, E. A. et al. (2022). Impact of rocket launch and space debris air pollutant emissions on stratospheric ozone and global climate. *Earth's Future*, 10. Inventario de emisiones de lanzamientos y reentradas, versión 2.6.0, University College London.
3. Wikidata. https://www.wikidata.org
4. Schema.org. https://schema.org
5. Hitachi Vantara. Pentaho Data Integration. https://pentaho.com
6. Oracle. MySQL. https://www.mysql.com
7. OpenRefine. https://openrefine.org
8. AtesComp. RDF Transform: extensión de OpenRefine. https://github.com/AtesComp/rdf-transform
9. Schema.org. Schema Markup Validator. https://validator.schema.org
10. Datawrapper GmbH. Datawrapper. https://www.datawrapper.de
