"""Project the unconditional pair audit and search for countable T₀ main profiles.

Run with uv run tools/countable_t0.py. The inventory and ranked gaps go to
work/countable-t0/. Empty recipe fields mean this bounded search found no witness.
"""
import csv
from contextlib import closing
from itertools import combinations

from pysat.solvers import Solver
from study_witness_search import search as study_search

from topology_by_example import REPO_ROOT
from topology_by_example.content import load_content
from topology_by_example.pair_coverage import (
    _joint_theory, canonical_rules, catalogue_evidence, constructions, named_profiles,
    recipes, supplemental_rules,
)

AMBIENT = {("countable", True), ("t0", True)}
OUTPUT = REPO_ROOT / "work/countable-t0"


def project(theory, props):
    """Block each main row together with all its secondary extensions."""
    cols = [theory.variables[p] for p in props]
    with Solver(name="m22", bootstrap_with=sorted(theory.rules)) as solver:
        for lit in theory.encode(AMBIENT):
            solver.add_clause([lit])
        while solver.solve():
            model = solver.get_model()
            row = [model[i - 1] for i in cols]
            yield sum(1 << i for i, lit in enumerate(row) if lit > 0)
            solver.add_clause([-lit for lit in row])


def masks(props, facts):
    return tuple(sum(1 << i for i, p in enumerate(props) if (p, b) in facts)
                 for b in (True, False))


def cost(key):
    return key.count("("), len(key), key


def complete(props, pool):
    result = {}
    for key in sorted(pool, key=cost):
        yes, no = masks(props, pool[key])
        if (yes | no).bit_count() == len(props):
            result.setdefault(yes, key)
    return result


def sums(props, rows, pool):
    """Find candidate sums of at least two nonempty spaces for replay.

    Connectedness signs become false. Flip second category to turn OR into
    AND. Each required positive sign then needs to hold on every summand,
    each negative on at least one. Greedily cover the latter signs.
    """
    flip = 1 << props.index("second-category")
    connected = ("connected path-connected strongly-connected ultraconnected "
                 "hyperconnected injectively-path-connected biconnected has-dispersion-point")
    ignore = sum(1 << props.index(p) for p in connected.split())
    active = ((1 << len(props)) - 1) ^ ignore
    factors = {}
    for key in sorted(pool, key=cost):
        if ("?nonempty", True) not in pool[key]:
            continue
        yes, no = masks(props, pool[key])
        delta = (yes | no) & flip
        factors.setdefault(((yes ^ delta) & active, (no ^ delta) & active), key)
    for row in sorted(rows):
        if row & ignore:
            continue
        required = (row ^ flip) & active
        missing = active ^ required
        usable = [(no, key) for (yes, no), key in factors.items() if required & ~yes == 0]
        if not usable:
            continue
        chosen = []
        while missing:
            cover, key = max(usable, key=lambda pair: (pair[0] & missing).bit_count())
            if not cover & missing:
                break
            chosen.append(key)
            missing &= ~cover
        if missing:
            continue
        if not chosen:
            chosen.append(usable[0][1])
        if len(chosen) == 1:
            chosen.append(chosen[0])
        expr = chosen[0]
        for key in chosen[1:]:
            expr = f"sum({expr},{key})"
        yield row, expr


def search(content, theory, profiles):
    props = list(content.main_properties)
    rows = set(project(theory, props))
    print(f"{len(rows)} candidates on {len(props)} properties", flush=True)
    profiles.update(constructions(content, theory, profiles, recipes(content)[()]))
    pool = {}
    for key, facts in profiles.items():
        closed = theory.consequences(facts, key)
        if AMBIENT <= closed:
            pool[key] = closed
    print(f"{len(pool)} ambient profiles, {len(complete(props, pool))} complete rows", flush=True)
    discovery = study_search(content, props, seed_ids=pool.keys() & content.spaces.keys(),
                             rounds=2, balance=True, max_nodes=5000,
                             progress=lambda info: print(info, flush=True))
    extra = set(discovery["recipes"])
    extra.add("finite-support-extension(discrete-naturals)")
    for key in pool:
        for op in ("closed-extension", "open-extension", "one-point-compactification",
                   "alexandroff-duplicate", "cofinite-point", "shared-extension",
                   "finite-support-extension", "cofinite-row", "right-attachment"):
            extra.add(f"{op}({key})")
        # Keep productive two-step families independent of the balanced search cut-off.
        extra.add(f"open-extension(closed-extension({key}))")
        extra.add(f"product(shared-extension({key}),binary-prefix)")
        extra.add(f"wedge({key},prime-ideal-topology)")
        for partner in ("descending-comb", "branch-pair", "thick-ultrafilter-fan",
                        "thick-sequential-fan", "dyadic-cofinite", "dyadic-ultrafilter"):
            extra.add(f"product({key},{partner})")
            extra.add(f"wedge({key},{partner})")
        for partner in ("antipodal-sign-triples", "binary-prefix", "rooted-fork", "khalimsky-fan",
                        "shared-ultrafilter", "ultrafilter-faces", "branch-mad", "noetherian-mad",
                        "sierpinski-space", "khalimsky-line", "appert-space", "rationals",
                        "cofinite-naturals", "finite-support-extension(discrete-naturals)"):
            extra.add(f"product({key},{partner})")
    expanded = constructions(content, theory, profiles, extra)
    pool.update((key, f) for key, f in expanded.items() if AMBIENT <= f)
    found = complete(props, pool)
    print(f"{len(found)} complete rows after bounded closure and partners", flush=True)
    proposals = dict(sums(props, rows - found.keys(), pool))
    replay = constructions(content, theory, profiles, proposals.values())
    for row, key in proposals.items():
        if masks(props, replay[key]) != (row, ((1 << len(props)) - 1) ^ row):
            raise ValueError(f"Sum did not replay: {key}")
    pool.update(replay)
    found.update(proposals)
    print(f"{len(found)} complete rows after sums", flush=True)
    # A new product can replace a sum for the same profile. Extend either witness.
    extensions = {f"{op}({key})" for key in found.values()
                  for op in ("closed-extension", "open-extension")}
    more = constructions(content, theory, profiles, extensions)
    pool.update((key, f) for key, f in more.items() if AMBIENT <= f)
    found = complete(props, pool)
    if not found.keys() <= rows:
        raise ValueError("A complete witness conflicts with the projection")
    print(f"{len(found)} complete rows after extending complete profiles", flush=True)
    OUTPUT.mkdir(exist_ok=True, parents=True)
    with (OUTPUT / "rows.csv").open("w") as stream:
        writer = csv.writer(stream)
        writer.writerow(["recipe", *props])
        for x in sorted(rows):
            writer.writerow([found.get(x, ""), *(x >> i & 1 for i in range(len(props)))])
    gaps(props, sorted(rows - found.keys()), pool)


def main():
    content = load_content(REPO_ROOT / "content")
    variables, rules = canonical_rules(content)
    profiles = dict(named_profiles(content))
    guards = supplemental_rules(variables, profiles, REPO_ROOT / "notes/forbidden-triples")
    rules.extend(guards[""])
    catalogue_evidence(content, variables, profiles, rules)
    with closing(_joint_theory(content, variables, rules, guards)) as theory:
        search(content, theory, profiles)


def gaps(props, rows, pool):
    """Count remaining rows hit by each minimal unwitnessed conjunction."""
    supports = {}
    for i, p in enumerate(props):
        for b in (True, False):
            hits = int("0" + "".join("1" if bool(x & (1 << i)) == b else "0" for x in rows), 2)
            if hits:
                known = sum(1 << j for j, f in enumerate(pool.values()) if (p, b) in f)
                supports[p if b else "~" + p] = known, hits
    missing = set()
    covered = 0
    with (OUTPUT / "gaps.csv").open("w") as stream:
        writer = csv.writer(stream)
        writer.writerow(["size", "rows", "signs"])
        for n in range(1, 4):
            ranked = []
            for group in combinations(supports, n):
                known = hits = -1
                for sign in group:
                    known &= supports[sign][0]
                    hits &= supports[sign][1]
                if known or not hits:
                    continue
                if not any(sub in missing for k in range(1, n) for sub in combinations(group, k)):
                    missing.add(group)
                    ranked.append((hits.bit_count(), " ".join(group)))
                    covered |= hits
            for total, signs in sorted(ranked, key=lambda item: (-item[0], item[1])):
                writer.writerow([n, total, signs])
            print(f"{len(ranked)} minimal gaps of size {n}, {covered.bit_count()} rows hit so far")


if __name__ == "__main__":
    main()
