-- Excel de Octubre 2026 en adelante: la hoja Detalle trae "Importe del Recibo" (lo que pagó el cliente,
-- repetido en cada fila del mismo recibo) además de "Importe Aplicado" (la parte aplicada a ese documento,
-- que sigue siendo la base del cálculo, guardada en importe_pago) y una columna "Observaciones".
-- Correr una vez en el SQL Editor de Supabase ANTES de cargar el Excel de Octubre.
alter table liquidacion_detalle
  add column if not exists importe_recibo numeric,
  add column if not exists observaciones text;
