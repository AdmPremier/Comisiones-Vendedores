-- Cada pago registrado a un vendedor indica qué mes de comisión (liquidación) paga.
-- Los pagos viejos quedan sin mes (null) hasta que se les asigne desde la app (Vendedores → Editar);
-- mientras tanto el Historial los imputa a la comisión aprobada más vieja del vendedor.
-- Correr una vez en el SQL Editor de Supabase ANTES de pushear el código que lo usa.
alter table pagos_vendedor
  add column if not exists liquidacion_id bigint references liquidaciones(id) on delete set null;
create index if not exists idx_pagos_vendedor_liq on pagos_vendedor(liquidacion_id);
