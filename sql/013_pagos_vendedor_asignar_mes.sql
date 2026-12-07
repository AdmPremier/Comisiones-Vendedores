-- Asigna el mes de comisión a los 16 pagos cargados antes de sql/012, según la nota de cada uno
-- (revisado con el usuario el 7-dic-2026). Liquidaciones: 3 = Agosto, 4 = Septiembre, 5 = Octubre 2026.
-- Los pagos que cubrían varios meses se parten: el original queda con la parte del mes más viejo y se
-- agregan pagos nuevos (misma fecha, nota y "registrado por") por el resto.
-- Correr DESPUÉS de sql/012. Cada paso controla el importe original, así que correrlo dos veces no duplica.
begin;

-- Un pago = un mes
update pagos_vendedor set liquidacion_id = 3 where liquidacion_id is null and id in (3, 2, 9, 13, 5);      -- Agosto
update pagos_vendedor set liquidacion_id = 4 where liquidacion_id is null and id in (12, 10, 11);          -- Septiembre
update pagos_vendedor set liquidacion_id = 5 where liquidacion_id is null and id in (17, 18, 15, 19, 14);  -- Octubre (14 = Pascual "Adelanto Comisión OCT26")

-- Marcos Fachinni, "Pago Ago-Sept 26" $182.908 = Ago $39.578 + Sep $143.330
insert into pagos_vendedor (vendedor_nombre, fecha, importe, nota, registrado_por, liquidacion_id)
  select vendedor_nombre, fecha, 143330, nota || ' (parte Sept)', registrado_por, 4
  from pagos_vendedor where id = 8 and importe = 182908;
update pagos_vendedor set importe = 39578, nota = nota || ' (parte Ago)', liquidacion_id = 3
  where id = 8 and importe = 182908;

-- Nicolas Tarantino, "Pago Ago-Sept 26" $132.102 = Ago $28.800 + Sep $103.302
insert into pagos_vendedor (vendedor_nombre, fecha, importe, nota, registrado_por, liquidacion_id)
  select vendedor_nombre, fecha, 103302, nota || ' (parte Sept)', registrado_por, 4
  from pagos_vendedor where id = 7 and importe = 132102;
update pagos_vendedor set importe = 28800, nota = nota || ' (parte Ago)', liquidacion_id = 3
  where id = 7 and importe = 132102;

-- Julio Benegas, "Pago Ago-Sept-Oct 26" $1.809.425 = Ago $1.694.215 + Sep $38.375 + Oct $76.835
insert into pagos_vendedor (vendedor_nombre, fecha, importe, nota, registrado_por, liquidacion_id)
  select vendedor_nombre, fecha, 38375, nota || ' (parte Sept)', registrado_por, 4
  from pagos_vendedor where id = 16 and importe = 1809425;
insert into pagos_vendedor (vendedor_nombre, fecha, importe, nota, registrado_por, liquidacion_id)
  select vendedor_nombre, fecha, 76835, nota || ' (parte Oct)', registrado_por, 5
  from pagos_vendedor where id = 16 and importe = 1809425;
update pagos_vendedor set importe = 1694215, nota = nota || ' (parte Ago)', liquidacion_id = 3
  where id = 16 and importe = 1809425;

commit;

-- Control: no debería quedar ningún pago sin mes, y el total sigue siendo $4.876.340
select count(*) filter (where liquidacion_id is null) as sin_mes, count(*) as pagos, sum(importe) as total
from pagos_vendedor;
