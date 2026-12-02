-- Excel de Noviembre 2026 (2ª versión): cada pago viene como Importe Recibo + Retenciones (= Total, informativo).
-- La comisión se sigue calculando sobre el Importe Recibo; las retenciones (l10n_ar) se guardan para mostrarlas.
-- Correr una vez en el SQL Editor de Supabase ANTES de cargar el Excel con la columna "Retenciones".
alter table liquidacion_detalle
  add column if not exists retenciones numeric;
