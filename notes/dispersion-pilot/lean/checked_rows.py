"""List the finite set of profiles from PilotCoverage, in pilot row order.

This is an external index for readers. Lean proves the count and the realization
theorem without using this script or its output.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
"""

import csv
import json
import sys
from collections import Counter
from itertools import product
from pathlib import Path

KEYS = "".join(json.loads(Path(__file__).with_name("properties.json").read_text()))
assert KEYS == "abzpgDlmscthwAFC"
PAIRS = ((False, False), (False, True), (True, True))


def entry(signs, theorem, recipe):
    assert len(signs) == len(KEYS)
    n = sum(1 << i for i, yes in enumerate(signs) if yes)
    pos = "".join(k for k, yes in zip(KEYS, signs) if yes)
    neg = "".join(k for k in KEYS if k not in pos)
    return n, pos, neg, theorem, recipe


def bridge_rows():
    for a, b, z, p, w in product((False, True), repeat=5):
        for (d, m), (c, s), (f, cut) in product(
            product((False, True), repeat=2), PAIRS, PAIRS
        ):
            signs = (a, b, z, p, True, d, False, m, s, c, True, True, w, False, f, cut)
            # The nesting agrees with Pilot.combine, including its neutral factors.
            alpha = "point" if a else "weak star"
            baire = "point" if b else "open extension of rationals"
            dim = "point" if z else "open extension of RSW"
            pi = "point" if p else "open extension of discrete reals"
            disp = "point" if d else ("square" if m else "plain corner")
            cover = "point" if c else ("upper fork" if s else "closed extension of naturals")
            weight = "point" if w else "open extension of sequence with many limits"
            fixed = "point" if f else "real line"
            h = f"join(join({alpha}, {baire}), {dim})"
            k = f"join(join({pi}, {disp}), {cover})"
            recipe = f"join(join(join(join({h}, {k}), {weight}), {fixed}), Sierpinski)"
            if d and not m:
                recipe = f"join({recipe}, closed sine curve)"
            if not cut:
                recipe = f"sum({recipe}, point)"
            yield entry(signs, "bridgeWitness", recipe)
            if not cut:
                continue
            # One more interval leads to the projective plane. This leaves F free.
            if not d:
                row = (a, b, z, p, True, d, False, m, s, c, False, False, w, False, f, True)
                yield entry(row, "projectiveBridgeWitness", f"join({recipe}, RP2)")
            if not f:
                continue
            # The sum construction always starts from F and C both true.
            for g, nontrivial in PAIRS:
                if g:
                    extra = "circle"
                elif nontrivial:
                    extra = "sum(naturals, circle)"
                else:
                    extra = "naturals"
                row = (a, b, z, p, g, d, False, m, s, c, True, not nontrivial,
                       w, False, False, False)
                yield entry(row, "freeWitness", f"sum({recipe}, {extra})")
            if not d:
                for g in (False, True):
                    extra = "RP2" if g else "sum(RP2, naturals)"
                    row = (a, b, z, p, g, d, False, m, s, c, False, False,
                           w, False, False, False)
                    yield entry(row, "projectiveWitness", f"sum({recipe}, {extra})")


def extra_rows():
    for b, local, m, c, arc, cut in product((False, True), repeat=6):
        if not local and cut:
            continue
        if m:
            if not c or arc != local:
                continue
            recipe = "square" if b else "square with finite-support attachment"
            if not local:
                recipe = f"product({recipe}, Sierpinski)"
            if cut:
                recipe = f"arm({recipe})"
        elif local and not cut:
            if not b or not (c or arc):
                continue
            recipe = ("plain" if arc else "restricted") + " corner" if c else "double corner"
        else:
            if not local and arc:
                continue
            first = "plain corner" if c else "double corner"
            second = "plain corner" if not local or arc else "restricted corner"
            recipe = f"join({first}, {second})"
            if not b:
                recipe = f"join(finite-support space, {recipe})"
            if not local:
                recipe = f"product({recipe}, Sierpinski)"
        signs = (True, b, True, True, True, False, local, m, True, c, True, True, True,
                 arc, True, cut)
        yield entry(signs, "extraWitness", recipe)


def accepts(n):
    """Read the membership test in PilotRecognize independently of the recipes."""
    a, b, z, p, g, d, local, m, s, c, t, h, w, arc, f, cut = (
        bool(n & (1 << i)) for i in range(16)
    )
    if not local and not arc and (not c or s):
        if t and ((g and h and (not f or cut)) or (not f and not cut)):
            return True
        if not (t or h or d) and ((cut and g) or (not cut and not f)):
            return True
    if not (a and z and p and g and not d and s and t and h and w and f):
        return False
    if not local and cut:
        return False
    if m:
        return c and arc == local
    return (not local and not arc) or (local and (cut or (b and (c or arc))))


def main():
    rows = sorted([*bridge_rows(), *extra_rows()])
    assert len(rows) == len({r[0] for r in rows}) == 3093
    assert [r[0] for r in rows] == [n for n in range(1 << len(KEYS)) if accepts(n)]
    assert Counter(r[3] for r in rows) == {
        "bridgeWitness": 1152, "extraWitness": 21, "freeWitness": 1152,
        "projectiveWitness": 384, "projectiveBridgeWitness": 384,
    }
    assert sum("D" in r[1] for r in rows) == 1152
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("row_id", "true", "false", "theorem", "recipe"))
    writer.writerows(rows)


if __name__ == "__main__":
    main()
