from jinja2 import Template, Environment, FileSystemLoader
import os

template_string_1="""
Hello {{name}}

schema = {{target.schema}}
table_name = {{target.table_name}}
"""

context={
    "name":"Siddharth",
    "target":{
        "schema":"analytics",
        "table_name":"retail"
    }
}

template = Template(template_string_1)
print(template.render(context))


template_string_2="""
name={{name | upper}}

{% macro generate_query(table_name, columns) %}
    select
    {% if columns | length>0 %}
        {{columns | join(',')}}
    {% else %}
        *
    {% endif %}
    from {{table_name}}
{% endmacro %}

{{generate_query(table_name, columns)}}


{% macro aggregate_query(table_name, context_columns, kpis) %}
    select
    {% if context_columns|length>0 and kpis|length>0 %}
        {{context_columns | join(',\n')}},
        {% for kpi in kpis %}
            sum({{kpi}}) as {{kpi}}_total {% if not loop.last %},{% endif %}
        {% endfor %}
    {% else %}
        *
    {% endif %}
    from {{table_name}}
    group by {{context_columns | join(',\n')}}
{% endmacro %}

{{aggregate_query(retail, ['payment_method', 'region', 'country'], ['amount', 'quantity', 'rejected_quantity'])}}

"""
context_2={
    "name":"SiDDharth",
    "table_name":"retail",
    "columns":["id", "payment_method", "sale_date"]
}

template_2 = Template(template_string_2)
print(template_2.render(context_2))