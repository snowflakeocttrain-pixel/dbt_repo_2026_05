{% macro audit_columns() %}

    current_timestamp as inserted_at,
    'dbt' as inserted_by

{% endmacro %}    