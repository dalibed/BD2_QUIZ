-- Calcula el porcentaje de asistencia del instructor 1 usando sp_porcentaje_asistencia_instructor.
-- Registra algunas reservas como ASISTIDA y vuelve a calcular para comparar.
DELIMITER $$

drop procedure if exists sp_porcentaje_asistencia_instructor $$
create procedure sp_porcentaje_asistencia_instructor(
    in p_id_instructor int
)
begin
    declare v_total int default 0;
    declare v_asistidas int default 0;

    select count(*) into v_total
    from Reservas
    where id_clase in (
        select id_clase
        from Clases
        where id_instructor = p_id_instructor
    );

    select count(*) into v_asistidas
    from Reservas
    where id_clase in (
        select id_clase
        from Clases
        where id_instructor = p_id_instructor
    )
    and estado = 'ASISTIDA';
    
    select 
        p_id_instructor as id_instructor,
        if(v_total > 0, ROUND((v_asistidas / v_total) * 100, 2), 0) as porcentaje_asistencia;
end $$

DELIMITER ;
-- ejecucion 
 CALL sp_porcentaje_asistencia_instructor(1);
