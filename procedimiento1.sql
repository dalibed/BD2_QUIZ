-- Usa sp_reservar_clase para intentar reservar la clase 1 para el cliente 3. Muestra el valor
-- de p_cupos_restantes. Luego intenta reservar de nuevo y observa el error por duplicado
DELIMITER $$
drop procedure if exists sp_reservar_clase $$
create procedure sp_reservar_clase(
    in p_id_cliente int,
    in p_id_clase int,
    out p_cupos_restantes int
)
begin
    declare v_cupo int;
    declare v_reservadas int;
    declare v_existente int default 0;

    select COUNT(*) into v_existente
    from Reservas
    where id_cliente = p_id_cliente and id_clase = p_id_clase;

    if v_existente > 0 then
        signal sqlstate '45000'
        set message_text = 'ya tiene una reserva';
    end if ;

    select cupo into v_cupo from Clases where id_clase = p_id_clase;
    select COUNT(*) into v_reservadas
    from Reservas
    where id_clase = p_id_clase and estado = 'reservada';

    set p_cupos_restantes = v_cupo - v_reservadas;

    if p_cupos_restantes <= 0 then
        signal sqlstate '45000'
        set message_text = 'No hay cupos disponibles ';
    end if;

    insert into Reservas (id_cliente, id_clase, estado)
    values (p_id_cliente, p_id_clase, 'reservada');

    set p_cupos_restantes = p_cupos_restantes - 1;
end $$
DELIMITER 
-- ejecucion 
CALL sp_reservar_clase(3, 1, @cupos);
