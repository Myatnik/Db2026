do $$
begin
    begin
        create sequence if not exists seq_fact_sales;

        create table if not exists fact_sales (
            id bigint primary key default nextval('seq_fact_sales'),
            month_id bigint,
            company_id bigint,
            store_id bigint,
            product_id bigint,
            category_id bigint,
            range_id bigint,
            personnel_id bigint,
            operation_type_id bigint,
            quantity numeric(18, 2),
            total_amount numeric(18, 2)
        );

        comment on table fact_sales is 'Какая выручка по организации получена за месяц, квартал, год';
    end;

    begin
        alter table fact_sales add foreign key (month_id) references dim_time_month(month_id);
        alter table fact_sales add foreign key (store_id) references dim_stores(id);
        alter table fact_sales add foreign key (product_id) references dim_products(id);
        alter table fact_sales add foreign key (category_id) references dim_categories(id);
        alter table fact_sales add foreign key (range_id) references dim_ranges(id);
        alter table fact_sales add foreign key (personnel_id) references dim_personnel(id);
        alter table fact_sales add foreign key (operation_type_id) references dim_operation_types(id);
    end;

    begin
        create sequence if not exists seq_fact_personnel;

        create table if not exists fact_personnel (
            id bigint primary key default nextval('seq_fact_personnel'),
            month_id bigint,
            personnel_id bigint,
            job_id bigint,
            shifts_count bigint,
            work_hours numeric(18, 2),
            cardnumber varchar(25),
            pay_amount numeric(18, 2)
        );

        comment on table fact_personnel is 'Какую зарплату выплатили за месяц, квартал, год';
    end;

    begin
        alter table fact_personnel add foreign key (month_id) references dim_time_month(month_id);
        alter table fact_personnel add foreign key (personnel_id) references dim_personnel(id);
    end;
end $$;