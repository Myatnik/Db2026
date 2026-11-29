do $$
begin
    create table if not exists fact_purchases (
        id bigserial primary key,
        nomenclature_id bigint,
        measurement_type_id bigint,
        nomenclature_group_id bigint,
        vendor_id bigint,
        quantity numeric(18, 3),
        summ numeric(18, 2),
        insert_date timestamp default now(),
        time_range_id bigint);
commit;

    alter table fact_purchases add constraint fk_fact_purchases_nomenclature_id
        foreign key (nomenclature_id) references dim_products(external_id);

    alter table fact_purchases add constraint fk_fact_purchases_measurement_type_id
        foreign key (measurement_type_id) references dim_ranges(external_id);

    alter table fact_purchases add constraint fk_fact_purchases_nomenclature_group_id
        foreign key (nomenclature_group_id) references dim_categories(external_id);

    alter table fact_purchases add constraint fk_fact_purchases_vendor_id
        foreign key (vendor_id) references dim_vendors(external_id);
commit;

	comment on table fact_purchases is 'Таблица фактов учёта закупок';
    comment on column fact_purchases.id is 'Код';
    comment on column fact_purchases.nomenclature_id is 'Код номенклатуры';
    comment on column fact_purchases.measurement_type_id is 'Код единицы измерения';
    comment on column fact_purchases.nomenclature_group_id is 'Код группы номенклатуры';
    comment on column fact_purchases.vendor_id is 'Код поставщика';
    comment on column fact_purchases.quantity is 'Количество';
    comment on column fact_purchases.summ is 'Сумма';
    comment on column fact_purchases.insert_date is 'Дата вставки';
    comment on column fact_purchases.time_range_id is 'Код временного отрезка';
commit;
end $$;
