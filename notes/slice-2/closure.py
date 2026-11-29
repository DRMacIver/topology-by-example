"""AND-closure of a proposed base library against the enumerator's consistent rows.

Usage: python3 closure.py merge.json zfc_base_rows.csv
Prints how many consistent rows the library generates under AND (disjoint sums) and which are missing.
"""
import csv
import json
import sys

d = json.load(open(sys.argv[1]))
cons = {r["row"] for r in d["rows"]}
base = {r["row"]: r["witness"] for r in csv.DictReader(open(sys.argv[2]))}


def AND(a, b):
    return "".join("1" if x == "1" and y == "1" else "0" for x, y in zip(a, b))


for row, w in base.items():
    assert row in cons, (w, row)
gen = set(base)
changed = True
while changed:
    changed = False
    for a in list(gen):
        for b in list(gen):
            c = AND(a, b)
            if c not in gen:
                gen.add(c)
                changed = True
print("consistent", len(cons), "generated", len(gen))
print("missing", sorted(cons - gen))
print("extra", sorted(gen - cons))
