"""List the finite set of profiles from the dispersion constructions, in pilot row order.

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
BITS = (False, True)


def entry(signs, theorem, recipe):
    assert len(signs) == len(KEYS)
    n = sum(1 << i for i, yes in enumerate(signs) if yes)
    pos = "".join(k for k, yes in zip(KEYS, signs) if yes)
    neg = "".join(k for k in KEYS if k not in pos)
    namespace = "PilotPriorDirect" if theorem.endswith(("_row", "_rows")) else "Pilot"
    return n, pos, neg, f"TopologyByExample.{namespace}.{theorem}", recipe


def undispersed():
    """Enumerate 15 quadruples, each with eleven free signs."""
    for local, m, f, arc in product(BITS, repeat=4):
        if local and m and f and not arc:
            continue
        hub = m and f and not arc
        for a, b, z, p, g, s, c, t, h, w, cut in product(BITS, repeat=11):
            signs = (a, b, z, p, g, False, local, m, s, c, t, h, w, arc, f, cut)
            root = [
                "square" if a else "weak star cylinder",
                "square" if b else "finite-support cube with vertex",
                "square" if p else "compact star cylinder",
                "square" if f else "plane",
                "square" if m else "plain corner" if arc else "restricted corner",
                {
                    (True, True): "square", (True, False): "Klein-Higman prism",
                    (False, True): "five-sheet prism", (False, False): "RP2 prism",
                }[t, h],
            ]
            if not g:
                root.append("bouquet of prisms over suspended RP2")
            fillings = ["interval" if z else "Hilbert cube"]
            if m and not arc and not hub:
                fillings.append("doubled endpoint")
            fillings.extend([
                "interval" if local or hub else "comb",
                "interval" if c else "two-corner cone",
                "interval" if s else "metric star",
                "interval" if w else "large compact star",
            ])
            recipe = f"wedge({', '.join(root)}), insert in order({', '.join(fillings)})"
            if hub:
                recipe += ", bridge to Sierpinski" if cut else ", product with Sierpinski"
            elif cut:
                recipe += ", append interval"
            yield entry(signs, "withoutDispersion", recipe)


def bridge_rows():
    """Select pieces for each combination of the seven dependent signs."""
    for g, m, c, t, h, f, cut in product(BITS, repeat=7):
        if f and not cut:
            continue
        pieces = []
        if not c:
            pieces.append("upper fork")
        if not f:
            pieces.append("real line")
        if not t:
            if c:
                continue
            pieces.append("finite binary icosahedral example")
        if not h:
            if c and f:
                continue
            pieces.append("circle" if c else "finite disc")
        if not m:
            pieces.append("sine bouquet" if cut and not g else "closed sine curve")
        elif cut and not g:
            if f or (c and h):
                continue
            pieces.append("circle bouquet" if c else "double suspension")
        pieces.append("Sierpinski")
        suffix = "" if cut else ", sum with point" if g else ", sum with naturals"
        for a, b, z, p, s, w in product(BITS, repeat=6):
            signs = (a, b, z, p, g, True, False, m, s, c, t, h, w, False, f, cut)
            parts = ["point"]
            for keep, part in zip((a, b, z, p, s, w), (
                "weak star", "open extension of rationals", "open extension of RSW",
                "open extension of discrete reals", "interval with metric star",
                "open extension of sequence with many limits",
            )):
                if not keep:
                    parts.append(part)
            yield entry(signs, "withDispersion", f"bridge({', '.join(parts + pieces)}){suffix}")


def arc_parts(a, b, g, local, m, s, h, w, arc, f):
    parts = ["point"]
    if not a:
        parts.append("weak star")
    if not b:
        parts.append("uniform cone over rationals" if f else "meagre tree")
    if not local and (b or not f):
        parts.append("comb")
    if not f:
        parts.append("real line")
    if not h:
        parts.append("circle" if g else "circle bouquet" if m else "Hawaiian earring")
    if not w:
        parts.append("interval with many origins")
    elif not arc:
        parts.append("doubled endpoint")
    if w and not s:
        parts.append("interval with metric star")
    return f"bridge({', '.join(parts)})"


def arc_rows():
    for a, b, g, local, m, s, h, w, arc, f in product(BITS, repeat=10):
        if not arc and not local:
            continue
        if f and (not arc or not h or (local and not b)):
            continue
        if (h and not g) or (g and not m) or (not w and (s or arc)):
            continue
        signs = (a, b, True, True, g, True, local, m, s, True, True, h, w, arc, f, True)
        part = arc_parts(a, b, g, local, m, s, h, w, arc, f)
        yield entry(signs, "arcRows", f"join two copies of {part}")
    for a, b, p, g, m, s, h, w in product(BITS, repeat=8):
        if g and not p or not m and (g or h) or p and s and not w:
            continue
        signs = (a, b, True, p, g, True, True, m, s, True, True, h, w, False, False, False)
        part = arc_parts(a, b, m, True, m, s, h, not p or w, False, False)
        extra = "point" if g else "naturals" if p else "discrete reals" if w else "discrete power set of reals"
        yield entry(signs, "sumRows", f"two copies of sum({part}, {extra})")


def direct_rows():
    for a, b, z, p, w in product(BITS, repeat=5):
        signs = (a, b, z, p, True, True, False, True, True, True, True, True, w, False, True, False)
        parts = ["point"]
        for keep, part in zip((a, b, z, p, w), (
            "weak star", "open extension of rationals", "open extension of RSW",
            "open extension of discrete reals", "open extension of sequence with many limits",
        )):
            if not keep:
                parts.append(part)
        yield entry(signs, "open_rows", f"open extension of bridge({', '.join(parts)})")
    for s in BITS:
        signs = (True,) * 6 + (False, True, s, False, True, True, True, False, True, False)
        yield entry(signs, "closed_rows", "closed extension of " + ("interval" if s else "real line"))
        signs = (not s, False, True, s, False, True, False, False, s, True, True, True, True, False, True, False)
        yield entry(signs, "countable_rows", "square of OnePoint Q" if s else "free ultrafilter space")
    for f in BITS:
        yield entry((True,) * 14 + (f, False), "tiny_rows", "point" if f else "empty space")
    yield entry((True,) * 11 + (False, True, True, False, False), "circle_row", "circle")


def accepts(n):
    """Read off the signs independently, using unions of the catalogue generators."""
    negative = frozenset(k for i, k in enumerate(KEYS) if not n & (1 << i))
    return any(negative in patterns for patterns in PATTERNS.values())


def unions(initial, generators):
    changes = {frozenset()}
    for term in generators.split():
        changes |= {u | set(term) for u in changes}
    return {u ^ set(initial) for u in changes}


PATTERNS = {
    "undispersed": unions("D", "a b z p g l m s c t h w F C lA mA AF"),
    "bridges": unions("lA", "a b z p m s c w F FC ct ch hF gm gFC gcF ghF"),
    "local": unions("", "a bF s F AF hF ghF gmhF swAF"),
    "global": unions("l", "a b s F hF ghF gmhF"),
    "sums": unions("AFC", "a b pg g s h gmh pgw sw"),
    "open": unions("lAC", "a b z p w"),
    "closed": unions("lcAC", "s"),
    "countable": unions("bpglmsAC", "aps"),
    "tiny": unions("C", "F hF"),
}


def rows():
    return sorted([*bridge_rows(), *undispersed(), *arc_rows(), *direct_rows()])


def lookup(number):
    """Return the qualified Lean declaration and construction for one row."""
    if not accepts(number):
        return None
    # Skip the largest family when looking up a positive dispersion row.
    groups = (bridge_rows, arc_rows, direct_rows) if number & (1 << KEYS.index("D")) else (undispersed,)
    for group in groups:
        for i, _, _, theorem, recipe in group():
            if i == number:
                return theorem, recipe
    raise AssertionError(f"Missing construction for accepted row {number}")


def main():
    result = rows()
    assert len(result) == len({r[0] for r in result}) == sum(map(len, PATTERNS.values())) == 34959
    assert [r[0] for r in result] == [n for n in range(1 << len(KEYS)) if accepts(n)]
    assert Counter(r[3].split(".")[-1] for r in result) == {
        "withoutDispersion": 30720, "withDispersion": 3968, "arcRows": 124, "sumRows": 108,
        "open_rows": 32, "closed_rows": 2, "countable_rows": 2, "tiny_rows": 2, "circle_row": 1,
    }
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(("row_id", "true", "false", "theorem", "recipe"))
    writer.writerows(result)


if __name__ == "__main__":
    main()
