-- Laura Aguado pasa a liquidarse en esta app (antes estaba inactiva y sus filas se ignoraban al importar):
-- 7% sobre los pagos de sus clientes. El 35% que cobra en total sale de otro lado, donde este 7% ya está incluido.
-- Ya aplicado desde la app el 26-nov-2026; este archivo deja el registro para reinstalar desde cero.
update vendedores set pct_comision = 7, activo = true where nombre_mostrar = 'Laura Aguado';
