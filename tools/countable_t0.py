"""Project the unconditional pair audit and search for countable T₀ main profiles.

Run with uv run tools/countable_t0.py. The inventory and ranked gaps go to
work/countable-t0/. Empty recipe fields mean this bounded search found no witness.
Use --replay rows.csv to check the recipes against the current theory without
searching for more constructions or changing the inventory on disk.
"""
import argparse
import csv
from contextlib import closing
from itertools import combinations
from pathlib import Path

from pysat.solvers import Solver
from study_witness_search import search as study_search

from topology_by_example import REPO_ROOT
from topology_by_example.content import load_content
from topology_by_example.large_gaps import maximal_gaps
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


def cover(factors, required, missing):
    """Cover the requested negative signs by factors satisfying every positive."""
    usable = [(no, key) for (yes, no), key in factors.items() if required & ~yes == 0]
    if not usable:
        return []
    chosen = []
    while missing:
        signs, key = max(usable, key=lambda pair: (pair[0] & missing).bit_count())
        if not signs & missing:
            return []
        chosen.append((signs, key))
        missing &= ~signs
    return chosen or usable[:1]


def combine(operator, chosen):
    """Make a binary expression with at least two factors."""
    expr = chosen[0][1]
    for _, key in chosen[1:] or chosen:
        expr = f"{operator}({expr},{key})"
    return expr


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
        chosen = cover(factors, required, active ^ required)
        if chosen:
            yield row, combine("sum", chosen)


def wedges(props, rows, pool):
    """Search by closure under finite wedges of connected closed-point spaces.

    Use only the signs that are easy to predict from the factors. In these
    coordinates a finite wedge takes the intersection, after flipping second
    category. Keep a crowded hyperconnected summand last to force failure of
    semiregularity. These are proposals only. Replay each through the full
    operator rules before using any of its consequences.
    """
    def bit(prop):
        return 1 << props.index(prop)

    coordinates = ("anticompact coherent compact completely-normal first-countable "
                   "frechet-urysohn limit-point-compact locally-compact locally-connected "
                   "locally-path-connected locally-relatively-compact metacompact normal "
                   "paracompact path-connected scattered semiregular sequential t1 "
                   "ultraconnected weakly-locally-compact second-category has-dispersion-point")
    active = sum(map(bit, coordinates.split()))
    flip = bit("second-category")
    regular = bit("semiregular")
    eligible = {("connected", True), ("has-closed-point", True), ("?nontrivial", True)}
    factors = {}
    for key in sorted(pool, key=cost):
        facts = pool[key]
        if not eligible <= facts:
            continue
        yes, no = masks(props, facts)
        delta = (yes | no) & flip
        yes = (yes ^ delta) & active
        no = (no ^ delta) & active
        if not {("hyperconnected", True), ("has-isolated-point", False)} <= facts:
            no &= ~regular
        factors.setdefault((yes, no), key)
    connected = bit("connected")
    skip = bit("hyperconnected") | bit("biconnected")
    targets = {(row ^ flip) & active for row in rows
               if row & connected and not row & skip}
    for required in sorted(targets):
        chosen = cover(factors, required, active ^ required)
        if not chosen:
            continue
        # Failure of semiregularity need not survive another wedge.
        chosen.sort(key=lambda pair: bool(pair[0] & regular))
        yield combine("wedge", chosen)


def search(content, theory, profiles, minimum=100):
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
                   "private-extension", "private-star", "finite-support-extension",
                   "finite-leaf-extension", "finite-lower", "finite-upper", "leaf-limit", "double-lower",
                   "cofinite-row", "right-attachment"):
            extra.add(f"{op}({key})")
        # Keep productive two-step families independent of the balanced search cut-off.
        extra.add(f"open-extension(closed-extension({key}))")
        extra.add(f"product(shared-extension({key}),binary-prefix)")
        extra.add(f"wedge({key},prime-ideal-topology)")
        extra.add(f"wedge(almost-disjoint-noetherian-nat,{key})")
        for op in ("private-extension", "private-star"):
            extra.add(f"open-extension({op}({key}))")
            extra.add(f"product({op}({key}),binary-prefix)")
        if key in content.spaces:
            for op in ("private-extension", "private-star", "shared-extension",
                       "open-extension", "closed-extension", "finite-lower"):
                extra.add(f"product({op}({key}),descending-comb)")
                extra.add(f"product({op}({key}),gap-grid)")
                extra.add(f"wedge({op}({key}),dispersion-tail-nat)")
            extra.add(f"product(discrete-naturals,product({key},binary-prefix))")
            extra.add(f"product(discrete-naturals,product({key},right-order-integers))")
            extra.add(f"product(product({key},binary-prefix),descending-comb)")
            extra.add(f"product({key},product(discrete-naturals,descending-comb))")
        for partner in ("descending-comb", "branch-pair", "thick-ultrafilter-fan",
                        "thick-sequential-fan", "dyadic-cofinite", "dyadic-ultrafilter",
                        "selector-ladder", "private-star(discrete-naturals)",
                        "cofinite-tree", "cone-tree", "upper-faces", "cofinite-spokes",
                        "branch-tip-private", "split-spokes", "compact-leaves",
                        "khalimsky-fan-binary-prefix", "lower-mad-private-tree",
                        "lower-branch-mad-private-tree", "kirch-private-tree",
                        "marked-rationals", "ray-tip", "golomb-fan", "compact-leaf-limit",
                        "ultrafilter-block-tree", "cofinite-chain-fan",
                        "rational-chain-fan", "dyadic-bouquet", "shrinking-tree-wedge",
                        "parity-tree-private", "parity-tree-private-binary", "double-lower-mad"):
            extra.add(f"product({key},{partner})")
            extra.add(f"wedge({key},{partner})")
        for partner in ("antipodal-sign-triples", "binary-prefix", "rooted-fork", "khalimsky-fan",
                        "shared-ultrafilter", "ultrafilter-faces", "branch-mad", "noetherian-mad",
                        "sierpinski-space", "khalimsky-line", "appert-space", "rationals",
                        "gap-grid", "right-order-integers", "discrete-naturals",
                        "cofinite-naturals", "finite-support-extension(discrete-naturals)"):
            extra.add(f"product({key},{partner})")
    for key in ("lower-mad-private-tree", "lower-branch-mad-private-tree",
                "lower-mad-private", "lower-branch-mad-private", "parity-tree-private",
                "parity-tree-private-binary", "double-lower-mad"):
        for partner in ("discrete-naturals", "product(discrete-naturals,binary-prefix)",
                        "product(second-limit-ordinal,binary-prefix)", "second-limit-ordinal",
                        "private-star(discrete-naturals)", "ray-tip"):
            for op in ("sum", "wedge"):
                extra.add(f"{op}({key},{partner})")
    expanded = constructions(content, theory, profiles, extra)
    pool.update((key, f) for key, f in expanded.items() if AMBIENT <= f)
    found = complete(props, pool)
    print(f"{len(found)} complete rows after bounded closure and partners", flush=True)
    candidates = wedges(props, rows - found.keys(), pool)
    glued = constructions(content, theory, profiles, candidates)
    pool.update((key, f) for key, f in glued.items() if AMBIENT <= f)
    found = complete(props, pool)
    print(f"{len(found)} complete rows after wedges", flush=True)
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
    print(f"{len(found)} complete rows after extending complete profiles", flush=True)
    # Recombine the extensions, first in connected wedges, then in disjoint sums.
    for operator in ("wedge", "sum"):
        remaining = rows - found.keys()
        candidates = (wedges(props, remaining, pool) if operator == "wedge" else
                      dict(sums(props, remaining, pool)).values())
        more = constructions(content, theory, profiles, candidates)
        pool.update((key, f) for key, f in more.items() if AMBIENT <= f)
        found = complete(props, pool)
    if not found.keys() <= rows:
        raise ValueError("A complete witness conflicts with the projection")
    print(f"{len(found)} complete rows after final wedges and sums", flush=True)
    OUTPUT.mkdir(exist_ok=True, parents=True)
    with (OUTPUT / "rows.csv").open("w") as stream:
        writer = csv.writer(stream)
        writer.writerow(["recipe", *props])
        for x in sorted(rows):
            writer.writerow([found.get(x, ""), *(x >> i & 1 for i in range(len(props)))])
    unresolved = sorted(rows - found.keys())
    gaps(props, unresolved, pool)
    groups = maximal_gaps(props, unresolved, (masks(props, f) for f in pool.values()), minimum)
    with (OUTPUT / "large-gaps.csv").open("w") as stream:
        writer = csv.writer(stream)
        writer.writerow(["rows", "signs"])
        for hits, signs in groups.items():
            writer.writerow([hits.bit_count(), " ".join(signs)])
    print(f"{len(groups)} maximal unwitnessed groups affecting at least {minimum} rows")


def replay_inventory(content, theory, profiles, inventory, supplements, minimum):
    """Use only the recipe column and optional additional partial witnesses."""
    props = list(content.main_properties)
    rows = set(project(theory, props))
    with inventory.open(newline="") as stream:
        keys = {row["recipe"] for row in csv.DictReader(stream) if row["recipe"]}
    keys.update(supplements)
    profiles.update(constructions(content, theory, profiles, recipes(content)[()]))
    pool = constructions(content, theory, profiles, keys)
    for key, facts in pool.items():
        if not AMBIENT <= facts:
            raise ValueError(f"Cannot establish countable T₀ for {key}")
    found = complete(props, pool)
    if not found.keys() <= rows:
        raise ValueError("A complete witness conflicts with the projection")
    remaining = sorted(rows - found.keys())
    print(f"{len(rows)} candidates, {len(found)} complete rows, {len(remaining)} unresolved")
    groups = maximal_gaps(props, remaining, (masks(props, f) for f in pool.values()), minimum)
    print(f"{len(groups)} maximal unwitnessed groups affecting at least {minimum} rows")
    for hits, signs in groups.items():
        print(hits.bit_count(), *signs)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--minimum-rows", type=int, default=100,
                        help="minimum support for the audit without a bound on signs")
    parser.add_argument("--replay", type=Path, help="read recipes from a previous rows.csv")
    parser.add_argument("--also", action="append", default=[], metavar="RECIPE",
                        help="include an additional recipe during replay (repeatable)")
    args = parser.parse_args()
    if args.minimum_rows < 1:
        parser.error("--minimum-rows must be positive")
    if args.also and not args.replay:
        parser.error("--also requires --replay")
    content = load_content(REPO_ROOT / "content")
    variables, rules = canonical_rules(content)
    profiles = dict(named_profiles(content))
    guards = supplemental_rules(variables, profiles, REPO_ROOT / "notes/forbidden-triples")
    rules.extend(guards[""])
    catalogue_evidence(content, variables, profiles, rules)
    with closing(_joint_theory(content, variables, rules, guards)) as theory:
        if args.replay:
            replay_inventory(content, theory, profiles, args.replay, args.also, args.minimum_rows)
        else:
            search(content, theory, profiles, args.minimum_rows)


def gaps(props, rows, pool):
    """Count remaining rows hit by each minimal unwitnessed conjunction."""
    supports = {}
    for i, p in enumerate(props):
        for b in (True, False):
            hits = int("0" + "".join("1" if bool(x & (1 << i)) == b else "0" for x in rows), 2)
            if hits:
                # Construct each column in one pass. Repeated addition of
                # successively larger integers is quadratic in the pool size.
                known = int("0" + "".join("1" if (p, b) in f else "0" for f in pool.values()), 2)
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
