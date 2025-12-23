-- Query 1: JOIN
select
  booking_id,
  users.name as customer_name,
  vehicle_name,
  start_date,
  end_date,
  status
from
  bookings
  join users on bookings.user_id = users.user_id
  join vehicles on bookings.vehicle_id = vehicles.vehicle_id;

-- Query 2: EXISTS
select
  vehicles.vehicle_id,
  vehicle_name as name,
  type,
  model,
  registration_number,
  daily_rent_price as rental_price,
  availability_status as status
from
  vehicles
where
  not exists (
    select
      1
    from
      bookings
    where
      vehicles.vehicle_id = bookings.vehicle_id
  );

-- Query 3: WHERE
select
  vehicles.vehicle_id,
  vehicle_name as name,
  type,
  model,
  registration_number,
  daily_rent_price as rental_price,
  availability_status as status
from
  vehicles
where
  availability_status = 'available'
  and type = 'car';

-- Query 4: GROUP BY and HAVING
select
  vehicle_name,
  count(booking_id) as total_bookings
from
  bookings as b
  join vehicles as v on b.vehicle_id = v.vehicle_id
group by
  vehicle_name
having
  count(booking_id) > 2;