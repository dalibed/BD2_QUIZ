-- Marca una reserva existente como CANCELADA con sp_cancelar_reserva y
-- verifica el cambio consultando la vista vw_clases_con_aforo antes y después.
DELIMITER $$
drop procedure if exists sp_cancelar_reserva $$
 create procedure sp_cancelar_reserva(
    in p_id_cliente int,
    in p_id_clase int
)
begin
    update Reservas
    set estado = 'CANCELADA'
    where id_cliente = p_id_cliente and id_clase = p_id_clase;

    select row_count() AS filas_afectadas;
end $$
DELIMITER ;

-- ejecucion 
CALL sp_cancelar_reserva(1, 1);
