"""Check that no property in the scope extends the 34-cubes. See notes/full-cubes/maximality.md.

Each entry of the certificate forbids signs on at most one property outside
a cube and names the theorems that exclude them. The checker reads these
theorems from their pages and uses no other clauses. Every theorem must be
proved in Lean for all spaces without side conditions. The theorems of one entry
may use CH, or else PFA with a continuum of size aleph_2. Each of these is
consistent with ZFC (for PFA, if there are suitable large cardinals), so the
excluded signs have no ZFC witness. The two are never combined in one entry.
"""

import argparse
import json
from pathlib import Path
from random import Random

import yaml
from pysat.solvers import Glucose4

from topology_by_example.content import load_content
from topology_by_example.torsion_faces import variants

DIRECTORY = Path(__file__).resolve().parents[1] / "notes/full-cubes"
CERTIFICATE = DIRECTORY / "maximality.json"
WEIGHT_SUPPLEMENT = DIRECTORY / "weight-maximality.json"
TIGHT_CERTIFICATE = DIRECTORY / "tight-maximality.json"
SWITCHES = frozenset({"homeomorphism-fixed-point-property", "euler-characteristic-zero"})
CH = frozenset({"ch"})
PFA = frozenset({"pfa", "continuum-aleph-two"})
#: The certificate concerns the properties counted before the December 2026 retirement.
HISTORY = DIRECTORY.parents[1] / "data/bounds-history"
RETIRED = frozenset((HISTORY / "retired.txt").read_text().split())
ORIGINAL = RETIRED | frozenset(yaml.safe_load((HISTORY / "properties.yaml").read_text())["initial"])
EXPANSION = DIRECTORY.parent / "property-expansion/cube-exclusions.json"


def cubes():
    """The thirty sets of coordinates observing density on the orbit construction."""
    seed = json.loads((DIRECTORY / "orbit-h34.json").read_text())
    out = [frozenset(v["changes"]) | SWITCHES for v in variants(seed)]
    if len(set(out)) != 30 or any(len(q) != 34 for q in out):
        raise ValueError("expected thirty distinct sets of 34 coordinates")
    return out


def weight_cubes():
    """The other thirty orbit cubes, observing weight in place of density."""
    seed = json.loads((DIRECTORY / "orbit-h34.json").read_text())
    out = [frozenset(v["changes"]) | SWITCHES for v in variants(seed, weight=True)
           if "weight-at-most-c" in v["changes"]]
    expected = {q - {"density-at-most-c"} | {"weight-at-most-c"} for q in cubes()}
    if len(out) != 30 or set(out) != expected:
        raise ValueError("expected exactly the thirty exchanges of density for weight")
    return out


def tight_certificates(*, weight=False):
    """The six choices with countable tightness, or twelve including the weight versions.

    The witnesses are only known to have the weakest diagonal property, so
    unlike in the orbit construction that coordinate is fixed.
    """
    seed = json.loads((DIRECTORY / "tight-h34.json").read_text())
    changes = seed["changes"].copy()
    changes["alpha-1"] = changes.pop("alpha-4")
    return [v for v in variants(dict(seed, changes=changes), weight=weight)
            if "alpha-4" in v["changes"]]


def tight_cubes(*, weight=False):
    return [frozenset(v["changes"]) | SWITCHES for v in tight_certificates(weight=weight)]


def theorems(content, axioms=frozenset()):
    """Clauses of the implications using only the given axioms, keyed by theorem."""
    out = {}
    for key, t in content.theorems.items():
        if t.kind == "implication" and t.status == "lean" and axioms.issuperset(t.axioms) \
                and not t.conditions:
            out[key] = frozenset((p, not v) for p, v in t.hypotheses) | {t.conclusion}
    return out


def refuted(clauses, row):
    """Test the signs against the given clauses in a fresh solver."""
    index = {}

    def lit(p, v):
        i = index.setdefault(p, len(index) + 1)
        return i if v else -i

    with Glucose4(bootstrap_with=[[lit(p, v) for p, v in c] for c in clauses]) as sat:
        return not sat.solve(assumptions=[lit(p, v) for p, v in row.items()])


def scope(content):
    """The possible coordinates, including those later dropped from the bounds."""
    if missing := ORIGINAL - content.properties.keys():
        raise ValueError(f"missing historical coordinates: {sorted(missing)}")
    return ORIGINAL


def check(content, certificate, family=None, *, coordinates=None):
    """Return the additions, indexed by cube and property, left by the certificate."""
    coordinates = scope(content) if coordinates is None else set(coordinates)
    if missing := coordinates - content.properties.keys():
        raise ValueError(f"unknown coordinates: {sorted(missing)}")
    contexts = [theorems(content, axioms) for axioms in (CH, PFA)]
    for entry in certificate:
        known = next((c for c in contexts if c.keys() >= set(entry["theorems"])), None)
        if known is None:
            raise ValueError(f"not a Lean implication from CH or from PFA: {entry['theorems']}")
        if not refuted([known[t] for t in entry["theorems"]], entry["forbidden"]):
            raise ValueError(f"signs not excluded: {entry['forbidden']}")
    left = []
    for q in cubes() if family is None else family:
        done = set()
        for entry in certificate:
            outside = entry["forbidden"].keys() - q
            if not outside:
                raise ValueError(f"excluded signs inside a full cube: {entry['forbidden']}")
            if len(outside) == 1:
                done |= outside
        left.extend((q, p) for p in sorted(coordinates - q - done))
    return left


def _shrink(sat, core, fixed=()):
    for x in core.copy():
        if x in core and not sat.solve(assumptions=[*fixed, *(y for y in core if y != x)]):
            core = [y for y in sat.get_core() if y not in fixed]
    return core


def _used(keys, lits, row, n):
    """An irredundant set of theorems excluding the row, with one selector per theorem."""
    with Glucose4(bootstrap_with=[[-n - i, *c] for i, c in enumerate(lits, 1)]) as sat:
        sat.solve(assumptions=[*row, *range(n + 1, n + len(keys) + 1)])
        core = [x for x in sat.get_core() if x > n]
        return [keys[x - n - 1] for x in sorted(_shrink(sat, core, tuple(row)))]


def _search(content, todo, axioms, rng, tries):
    """Find excluded sign patterns by random assignments, giving up on a property after `tries`."""
    known = theorems(content, axioms)
    keys = sorted(known)
    # The theorems may pass through uncounted properties.
    props = sorted(content.properties)
    index = {p: i for i, p in enumerate(props, 1)}
    lits = [[index[p] if v else -index[p] for p, v in sorted(known[key])] for key in keys]
    found, left = [], set()
    with Glucose4(bootstrap_with=lits) as sat:
        while todo:
            q, p = min(todo, key=lambda t: (t[1], sorted(t[0])))
            for _ in range(tries):
                density = rng.random()
                signs = [index[x] * (1 if rng.random() < density else -1) for x in sorted(q)]
                signs.append(index[p] * rng.choice((1, -1)))
                if not sat.solve(assumptions=signs):
                    break
            else:
                left.add((q, p))
                todo.remove((q, p))
                continue
            row = _shrink(sat, sat.get_core())
            forbidden = {props[abs(x) - 1]: x > 0 for x in sorted(row, key=abs)}
            found.append({"forbidden": forbidden, "theorems": _used(keys, lits, row, len(props))})
            todo = {(c, r) for c, r in todo if forbidden.keys() - c != {r}}
    return found, left


def generate(content, *, seed=3, tries=2000):
    """Search without set-theoretic axioms first, then use CH for the additions left."""
    rng = Random(seed)
    todo = {(q, p) for q in cubes() for p in scope(content) if p not in q}
    certificate, left = _search(content, todo, frozenset(), rng, tries)
    more, left = _search(content, left, CH, rng, tries)
    if left:
        raise ValueError(f"no excluded signs found for {len(left)} additions")
    return certificate + more


def weight_supplement(content, certificate, *, seed=3, tries=2000):
    """Find unconditional exclusions only where the density certificate no longer applies."""
    todo = set(check(content, certificate, weight_cubes()))
    more, left = _search(content, todo, frozenset(), Random(seed), tries)
    if left:
        raise ValueError(f"no excluded signs found for {len(left)} weight-cube additions")
    return more


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate the certificate first")
    parser.add_argument("--write-weight", action="store_true", help="regenerate only the weight supplement")
    args = parser.parse_args()
    content = load_content(study_manifests=False)
    if content.problems:
        raise ValueError(content.problems)
    if args.write:
        CERTIFICATE.write_text(json.dumps(generate(content), indent=1) + "\n")
    certificate = json.loads(CERTIFICATE.read_text())
    if args.write or args.write_weight:
        more = weight_supplement(content, certificate)
        WEIGHT_SUPPLEMENT.write_text(json.dumps(more, indent=1) + "\n")
    certificate += json.loads(WEIGHT_SUPPLEMENT.read_text())
    family = cubes() + weight_cubes() + tight_cubes(weight=True)
    certificate += json.loads(TIGHT_CERTIFICATE.read_text())
    left = check(content, certificate, family)
    used = {t for e in certificate for t in e["theorems"]}
    print(f"{len(family)} cubes, {len(certificate)} certificate entries, {len(used)} theorems "
          f"({len(used - theorems(content).keys())} conditional), "
          f"{len(left)} additions left among {len(scope(content))} properties")
    if left:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
