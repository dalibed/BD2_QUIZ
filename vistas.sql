-- Consulta vw_clases_con_aforo para listar las clases con sus cupos disponibles
-- ordenadas por menor cupo disponible primero.

create or replace view vw_clases_con_aforo as
select 
    c.id_clase,
    c.nombre as clase,
    (select s.nombre from Sedes s where s.id_sede = c.id_sede) as sede,
    (select i.nombre from Instructores i where i.id_instructor = c.id_instructor) as instructor, c.cupo,
    
    (c.cupo - (
        select count(*) from Reservas r where r.id_clase = c.id_clase and r.estado = 'RESERVADA')) as cupos_disponibles,

    c.fecha_hora
from Clases c
order by cupos_disponibles asc ;
-- ejecucion 
SELECT * FROM vw_clases_con_aforo;

-- Consulta vw_resumen_reservas_cliente para identificar qué clientes PREMIUM
-- presentan mayor número de cancelaciones.

create or replace view  vw_resumen_reservas_cliente as
select 
    c.id_cliente,
    c.nombre as cliente,
    c.membresia,
    COUNT(r.id_reserva) as total_reservas,
    SUM(r.estado = 'CANCELADA') as canceladas,
    ROUND(SUM(r.estado = 'CANCELADA') / COUNT(r.id_reserva) * 100, 2) as porcentaje_canceladas
from Clientes c
left join Reservas r on c.id_cliente = r.id_cliente
group by c.id_cliente
order by porcentaje_canceladas desc;

-- ejecucion 
SELECT * FROM vw_resumen_reservas_cliente;