import topology_by_example as t
import os
t.__path__.append(os.getcwd())
from topology_by_example.query import QueryEngine
e=QueryEngine.from_file('kb.json')
