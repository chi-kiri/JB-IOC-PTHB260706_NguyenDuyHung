create table patients(
    patitent_id varchar(5) primary key not null ,
    patient_full_name varchar(100) not null ,
    patient_email varchar(100) not null ,
    patient_phone varchar(15) not null,
    patient_national_id varchar(20) not null
);

create table doctors(
    doctor_id varchar(5) primary key not null ,
    doctor_name varchar(100) not null ,
    specialization varchar(100) not null ,
    consultation_fee decimal(10, 2) not null
);

create table appointments(
    appointment_id varchar(5) primary key not null ,
    patient_id varchar(5) references patients(patitent_id),
    doctor_id varchar(5) references doctors(doctor_id),
    appointment_date date not null,
    appointment_time time not null ,
    diagnosis varchar(255)
);

create table payments(
    payment_id varchar(5) primary key not null,
    appointments_id varchar(5) references appointments(appointment_id),
    payment_method varchar(50) not null ,
    payment_date date not null ,
    amount decimal(10, 2) not null
);

insert into patients(patitent_id, patient_full_name, patient_email, patient_phone, patient_national_id)
values ('P001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678', '001234567890'),
       ('P002', 'Trần Thị Bình', 'binh.tran@edu.vn', '0923456789', '002345678901'),
       ('P003', 'Lê Hoàng Châu', 'chau.le@yahoo.com', '0934567890', '003456789012'),
       ('P004', 'Phạm Quốc Đạt', 'dat.pham@gmail.com', '0945678901', '004567890123'),
       ('P005', 'Võ Thanh Hoàng', 'hoang.vo@gmail.com', '0956789012', '005678901234');

insert into doctors(doctor_id, doctor_name, specialization, consultation_fee)
values ('D001', 'BS. Nguyễn Minh', 'Nội tổng quát', 300000),
       ('D002', 'BS. Trần Hoa', 'Nhi khoa', 350000),
       ('D003', 'BS. Lê Anh', 'Tim mạch', 500000),
       ('D004', 'BS. Phạm Long', 'Da liễu', 400000),
       ('D005', 'BS. Võ Quang', 'Tai mũi họng', 250000);

insert into appointments(appointment_id, patient_id, doctor_id, appointment_date, appointment_time, diagnosis)
values ('A001', 'P001', 'D001', '2025-06-10', '08:00:00', 'Cảm cúm'),
       ('A002', 'P002', 'D002', '2025-06-11', '09:00:00', 'Sốt cao'),
       ('A003', 'P003', 'D003', '2025-06-12', '10:00:00', 'Đau tim'),
       ('A004', 'P004', 'D004', '2025-06-13', '14:00:00', 'Dị ứng da'),
       ('A005', 'P005', 'D005', '2025-06-14', '15:00:00', 'Viêm họng'),
       ('A006', 'P001', 'D001', '2025-06-15', '08:30:00', 'Đau khớp'),
       ('A007', 'P002', 'D001', '2025-06-16', '13:00:00', 'Đau đầu kéo dài'),
       ('A008', 'P003', 'D005', '2025-06-17', '06:00:00', 'Cận thị');

insert into payments(payment_id, appointments_id, payment_method, payment_date, amount)
values ('PM001', 'A001', 'Cash', '2025-06-01', 300000),
       ('PM002', 'A002', 'Credit Card', '2025-06-02', 350000),
       ('PM003', 'A003', 'Bank Transfer', '2025-06-03', 500000),
       ('PM004', 'A004', 'E-Wallet', '2025-06-04', 400000),
       ('PM005', 'A005', 'Cash', '2025-06-05', 250000),
       ('PM006', 'A006', 'Credit Card', '2025-06-06', 450000),
       ('PM007', 'A007', 'Bank Transfer', '2025-06-07', 550000),
       ('PM008', 'A008', 'E-Wallet', '2025-06-08', 320000);

-- 3.
update doctors set consultation_fee = consultation_fee*0.9 where specialization = 'Nội tổng quát';
select * from doctors;

-- 4.
delete from payments where payment_method = 'E-Wallet' and payments.amount < 500000;
select * from payments;

-- 5.
select patients.patitent_id, patients.patient_full_name, patients.patient_email, patients.patient_phone
from patients order by patient_full_name desc;

-- 6.
select doctors.doctor_id, doctors.doctor_name, doctors.specialization, doctors.consultation_fee
from doctors order by  consultation_fee asc;

-- 7.
select p.patient_full_name, d.doctor_name, a.appointment_date, a.appointment_time from appointments a join patients p on p.patitent_id = a.patient_id
join doctors d on d.doctor_id = a.doctor_id;

-- 8.
select p.patitent_id, p.patient_full_name, p2.payment_method, p2.amount from patients p join appointments a on p.patitent_id = a.patient_id
join payments p2 on a.appointment_id = p2.appointments_id order by p2.amount asc;

-- 9.
select * from patients order by  patient_full_name desc limit 3 offset 1;

-- 10.
select p.patitent_id, p.patient_full_name, count(a.appointment_id) as tong_cuoc_hen from patients p join appointments a on p.patitent_id = a.patient_id
group by p.patitent_id having count(a.appointment_id) >= 2;

-- 11.
select d.doctor_id, d.doctor_name, count(distinct a.patient_id) as tong_benh_nhan from doctors d join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id having count(distinct a.patient_id) > 3;

-- 12.

select p.patitent_id, p.patient_full_name, a.doctor_id,  sum(p2.amount) as tong_tien_kham from patients p join appointments a on p.patitent_id = a.patient_id
join payments p2 on a.appointment_id = p2.appointments_id group by p.patitent_id, a.doctor_id having sum(p2.amount) > 700000;

-- 13.
select * from patients where patient_full_name ilike '%Hoàng%' or patient_email ilike '%@gmail.com%'
order by patient_full_name asc ;

-- 14.
select * from doctors order by consultation_fee limit 3 offset 3;

-- 15.
create or replace view vw_UpcomingAppointments as
select p.patient_full_name, d.doctor_name, a.appointment_date, a.appointment_time, a.diagnosis from appointments a join patients p on p.patitent_id = a.patient_id
    join doctors d on a.doctor_id = d.doctor_id where a.appointment_date > '2025-06-04';

select * from vw_UpcomingAppointments;

-- 16.
create or replace view vw_HighPaymentPatients as
select p.* from appointments a join payments p on a.appointment_id = p.appointments_id
                               join patients p2 on a.patient_id = p2.patitent_id where p.amount > 350000;

select * from vw_HighPaymentPatients;

-- 17.
create or replace function fn_check_appointment_date()
returns trigger
language plpgsql
as $$
declare
begin
    if new.appointment_date < current_date then
        raise exception 'Ngày khám không hợp lệ';
    end if;

    return new;
end;
    $$;

create trigger tg_check_appointment_date
    before insert on appointments for each row
execute function fn_check_appointment_date();

insert into appointments (appointment_id, patient_id, doctor_id, appointment_date, appointment_time, diagnosis)
values ('A009', 'P001', 'D002', current_date - 1, '10:00:00', 'Sốt cao');

-- 18.
create or replace function fn_auto_payment()
returns trigger
language plpgsql
as $$
declare
    v_fee decimal(10, 2);
begin
    select doctors.consultation_fee into v_fee from doctors where doctor_id = new.doctor_id;
    insert into payments (payment_id, appointments_id, payment_method, payment_date, amount)
    values (, new.appointments_id, 'Chưa xác định', v_fee);
    return new;
end;
    $$;

create trigger tg_auto_payment
after insert on appointments for each row
execute function fn_auto_payment();


-- 19.
create or replace procedure sp_add_patient(
    p_patient_id varchar(5),
    p_patient_full_name varchar(100),
    p_patient_email varchar(100),
    p_patient_phone varchar(15),
    p_patient_national_id varchar(20)
)
language plpgsql
as $$
begin
    insert into patients(patitent_id, patient_full_name, patient_email, patient_phone, patient_national_id)
    values (p_patient_id, p_patient_full_name, p_patient_email, p_patient_phone, p_patient_national_id);
end;
    $$;

call sp_add_patient('P006', 'Nguyễn Văn A', 'nam.a@gmail.com', '0900987654', '00129873465');

-- 20.
create or replace procedure sp_cancel_appointment(
    p_appointment_id varchar(5)
)
language plpgsql
as $$
begin
    delete from payments where appointments_id = p_appointment_id;
    delete from appointments where appointment_id = p_appointment_id;
end;
    $$;

call sp_cancel_appointment('A002');





