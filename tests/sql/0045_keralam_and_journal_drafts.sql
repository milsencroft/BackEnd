-- Expected result: error PASS_ROLLBACK. Run after the 0045 migration SQL, in the same transaction.
do $$
begin
  if (select name from regions where code = 'KER') <> 'Keralam' then raise exception 'FAIL region name'; end if;
  if exists (select 1 from launches where name ~ 'Kerala($|[^m])') then raise exception 'FAIL launch name'; end if;
  if (select count(*) from site_pages where kind = 'journal' and status = 'draft' and slug ~ '^(keralam|japan)-') <> 6 then raise exception 'FAIL six journal drafts'; end if;
  if exists (select 1 from site_pages where kind = 'journal' and status <> 'draft' and slug ~ '^(keralam|japan)-') then raise exception 'FAIL nothing may be published'; end if;
  raise exception 'PASS_ROLLBACK';
end $$;
