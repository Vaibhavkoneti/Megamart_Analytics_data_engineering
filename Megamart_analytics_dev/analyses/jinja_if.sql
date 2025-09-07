{%- set apples =["Red Delicious", "Fuji","McIntosh","Honeycrisp"] -%}

{% for i in apples %}
    {% if i != "McIntosh" %}
       i like {{i}}
    {% else %}
       i do not like {{i}}
    {% endif %}

{% endfor %}