USE almacen_espacial;
-- primera visualizacion
SELECT b.codigo AS base, b.nombre AS nombre_base, COALESCE(b.pais_nombre, b.pais) AS pais, b.latitud, b.longitud,COUNT(*) AS lanzamientos, ROUND(SUM(f.co2_t), 1) AS co2_t
FROM fact_lanzamiento f JOIN dim_base b ON b.base_key = f.base_key GROUP BY b.base_key ORDER BY lanzamientos DESC;
-- segunda visualizacion
SELECT CONCAT(d.anio, '-', LPAD(d.mes, 2, '0')) AS mes, COUNT(*) AS lanzamientos, ROUND(SUM(f.co2_t), 1) AS CO2, ROUND(SUM(f.h2o_t),1) AS H2O,
    ROUND(SUM(f.co_t), 1) AS CO, ROUND(SUM(f.al2o3_t), 2) AS Al2O3, ROUND(SUM(f.cly_t), 2) AS Cly, ROUND(SUM(f.nox_t), 2) AS NOx,
    ROUND(SUM(f.bc_t), 2) AS BC FROM fact_lanzamiento f JOIN dim_fecha d ON d.fecha_key = f.fecha_key GROUP BY d.anio, d.mes ORDER BY d.anio, d.mes;