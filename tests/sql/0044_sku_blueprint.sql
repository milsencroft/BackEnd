-- Expected result: error PASS_ROLLBACK. Run after the 0044 migration SQL, in the same transaction.
do $$
declare n int;
begin
  select count(*) into n from products where code in ('MC-KER-001','MC-KER-002','MC-KER-003','MC-JAP-001','MC-JAP-002','MC-JAP-003')
    and jsonb_array_length(notes) = 9 and family in ('Fresh','Spicy','Floral');
  if n <> 6 then raise exception 'FAIL six products with nine notes each, got %', n; end if;
  if (select name from products where code = 'MC-KER-001') <> 'Pulari' or (select name from products where code = 'MC-JAP-001') <> 'Reimei' then raise exception 'FAIL names'; end if;
  if (select status from products where code in ('MC-KER-003') ) <> 'concept' or (select status from products where code = 'MC-JAP-002') <> 'concept' then raise exception 'FAIL 3rd and 5th must stay concept'; end if;
  raise exception 'PASS_ROLLBACK';
end $$;
