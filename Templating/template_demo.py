from jinja2 import Template, Environment, FileSystemLoader
import os

CURRENT_FILE_PATH = os.path.abspath(__file__)
TEMPLATES_FOLDER_PATH = os.path.dirname(CURRENT_FILE_PATH)

with open("template_1.txt", "r") as t1:
    template_1_string=t1.read()

template_1=Template(template_1_string)
var_valiues={
    "name":"Siddharth",
    "age":17,
    "items":["Jeans", "Mask", "Headgear"],
    "demo":"SiDdHaRtH",
    "num":5,
    "users":[
        {"name":"Siddharth", "age":32},
        {"name":"Megha", "age":30},
        {"name":"Trayaksh", "age":1}
    ]
}
# print(template_1.render(var_valiues))

env = Environment(loader=FileSystemLoader(TEMPLATES_FOLDER_PATH))
template_2 = env.get_template("template_2.txt")
output = template_2.render(var_valiues)
print(output)