-- Elimina fechas duplicadas en "PrecioHistorico" (misma empresa + misma fecha) y evita que vuelvan.
-- Causa: actualizar_precios.py re-descargaba los últimos 60 días e insertaba sin revisar si ya existían.
-- Se conserva la fila más reciente (mayor IdPrecioHistorico), que trae el precio ajustado más nuevo de Yahoo.

BEGIN;

DELETE FROM "PrecioHistorico" p
USING "PrecioHistorico" q
WHERE p."IdEmpresa" = q."IdEmpresa"
  AND p."Fecha" = q."Fecha"
  AND p."IdPrecioHistorico" < q."IdPrecioHistorico";

ALTER TABLE "PrecioHistorico"
    ADD CONSTRAINT uq_preciohistorico_empresa_fecha UNIQUE ("IdEmpresa", "Fecha");

COMMIT;
