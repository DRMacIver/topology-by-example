"""Meet-irreducible (base) rows of the consistent rows with some rows removed.

Usage: python3 base.py merge.json [ROW ...]
Checks the remaining set is AND-closed, then prints its size, the number of base rows and the base rows.
"""
import json
import sys

d = json.load(open(sys.argv[1]))
R = {r["row"] for r in d["rows"]} - set(sys.argv[2:])


def AND(a, b):
    return "".join("1" if x == "1" and y == "1" else "0" for x, y in zip(a, b))


def le(a, b):
    return all(x <= y for x, y in zip(a, b))


assert all(AND(a, b) in R for a in R for b in R), "not AND-closed"
top = "1" * len(next(iter(R)))
base = []
for r in sorted(R):
    if r == top:
        base.append(r)
        continue
    m = top
    for s in R:
        if s != r and le(r, s):
            m = AND(m, s)
    if m != r:
        base.append(r)
print(len(R), len(base))
print("\n".join(base))
