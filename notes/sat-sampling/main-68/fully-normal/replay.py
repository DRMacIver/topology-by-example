"""Check each complete fully normal assignment from catalogue evidence."""

import csv
from collections import Counter, defaultdict
from contextlib import closing
from pathlib import Path

from pysat.formula import CNF
from pysat.solvers import Solver

from topology_by_example import pair_coverage as p
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.content import axiom_closure, consistency_covered, load_content
from topology_by_example.open_problems import load_open_problems_catalogue

HERE = Path(__file__).resolve().parent
RENAMED = {
    "arc-connected": "injectively-path-connected",
    "locally-arc-connected": "locally-injectively-path-connected",
}


def read(filename):
    with (HERE / filename).open() as f:
        return list(csv.DictReader(f))


def normalize_row(row):
    return {RENAMED.get(k, k): v for k, v in row.items()}


def leaves(expr):
    if isinstance(expr, str):
        yield expr
    else:
        for arg in expr[1]:
            yield from leaves(arg)


def frozen_models():
    """Recover the fully normal part of the search after the metric batch."""
    cnf = CNF(from_file=str(HERE.parent / "quadruples/resolutions/search.cnf"))
    names = [RENAMED.get(line.split()[2], line.split()[2]) for line in cnf.comments]
    assert len(names) == len(set(names)) == cnf.nv == 68
    cnf.append([1 + names.index("fully-normal")])
    with Solver(bootstrap_with=cnf.clauses) as solver:
        for model in solver.enum_models():
            yield frozenset((names[abs(i) - 1], i > 0) for i in model)


def main():
    rows = [normalize_row(row) for row in read("rows.csv")]
    ledger = read("coverage.csv")
    assert len(rows) == len(ledger) == 9943
    assert len({tuple(row.items()) for row in rows}) == len(rows)
    c = load_content()
    assert not c.problems, c.problems[:5]
    assert len(c.main_properties) == 68
    expressions = {entry["witness"] for entry in ledger if entry["witness"]}
    prior = (HERE / "prior.txt").read_text().splitlines()
    expressions.update(prior)
    operands = {key for recipe in expressions for key in leaves(parse_recipe(recipe))}
    profiles = {}
    for key in sorted(operands):
        assert c.spaces[key].lean and not p.space_requirements(c, key), key
        row = p.space_row(c, key)
        assert not row.contradictions, key
        profiles[key] = set(p._row_bool_map(row).items())
        profiles[key].update(("?" + cid, True) for cid, status in
                             p.established_conditions(c, key).items() if status == "lean")

    variables, rules = p.canonical_rules(c)
    problems = load_open_problems_catalogue().by_id
    g4 = problems["TBE-OP-2949"]
    assert g4.state == "half" and g4.lean_name.endswith(
        ".TallFirstCountableT5CccNotHereditarilySeparableZfc")
    a8 = problems["TBE-OP-1681"]
    assert a8.state == "half" and a8.lean_name.endswith(
        ".RudinA8HereditarilyNormalCccCountablyTightCardLeC")
    core = problems["TBE-OP-5151"]
    assert core.state == "half" and core.lean_name.endswith(
        ".OtherPropertiesRowMUA4x001RegularAndCompletelyNormalAndNotPerfectlyNormalHD66C26")
    t6_tight = problems["TBE-OP-8958"]
    assert t6_tight.state == "open" and t6_tight.lean_name.endswith(
        ".Curated100Frontier8958")
    rudin = problems["TBE-OP-0399"]
    assert rudin.state == "half" and rudin.lean_name.endswith(
        ".RudinLocallyConnectedPerfectCompactumMetrizable")
    open_cases = Counter()
    witnessed = 0
    exclusions = defaultdict(list)
    pending = []
    with closing(p.Theory(variables, rules)) as theory:
        facts = p.constructions(c, theory, profiles, expressions)
        previous = set()
        for recipe in prior:
            profile = frozenset((k, b) for k, b in facts[recipe] if k in c.main_properties)
            assert len(profile) == 68 and ("fully-normal", True) in profile, recipe
            previous.add(profile)
        assert len(previous) == len(prior) == 773
        targets = set()
        for i, (row, entry) in enumerate(zip(rows, ledger, strict=True)):
            assert entry["row"] == str(i)
            assert row.keys() == set(c.main_properties) and set(row.values()) <= {"0", "1"}
            assert row["fully-normal"] == "1" and row["metrizable"] == "0"
            target = frozenset((k, v == "1") for k, v in row.items())
            targets.add(target)
            witness, exclusion = entry["witness"], entry["exclusion"]
            if witness:
                assert not exclusion and target <= facts[witness], (i, witness, target - facts[witness])
                witnessed += 1
            elif exclusion in c.open_problems:
                problem = c.open_problems[exclusion]
                assert theory.solver.solve(assumptions=theory.encode(target)), i
                closed = theory.consequences(target)
                assert problem.status == "open" and any(
                    set(pattern) <= closed for pattern in problem.combinations), (i, exclusion)
                open_cases[exclusion] += 1
            elif exclusion == core.id:
                # Both reductions give a separable, regular, completely
                # normal subspace failing perfect normality.
                assert {("completely-normal", True), ("perfectly-normal", False)} <= target
                assert ({("locally-connected", True), ("has-countable-dispersion-set", True),
                         ("t1", True)} <= target or
                        {("extremally-disconnected", True), ("scattered", True),
                         ("countable-tightness", True), ("regular", True),
                         ("paracompact", True)} <= target)
                assert theory.solver.solve(assumptions=theory.encode(target)), i
                open_cases[core.id] += 1
            elif exclusion == t6_tight.id:
                # DispersionTightness gives a clopen separable perfectly normal subspace
                # failing countable tightness.
                assert {("perfectly-normal", True), ("countable-tightness", False),
                        ("locally-connected", True), ("has-countable-dispersion-set", True),
                        ("t1", True)} <= target
                assert theory.solver.solve(assumptions=theory.encode(target)), i
                open_cases[t6_tight.id] += 1
            elif exclusion == rudin.id:
                # SigmaCompactPathlessRudin gives a compact Hausdorff locally connected
                # perfectly normal non-metrizable space.
                assert {("sigma-compact", True), ("t2", True), ("second-category", True),
                        ("perfectly-normal", True), ("connected", True),
                        ("locally-connected", True), ("totally-path-disconnected", True),
                        ("discrete", False)} <= target
                assert theory.solver.solve(assumptions=theory.encode(target)), i
                open_cases[rudin.id] += 1
            elif exclusion == g4.id:
                assert {("completely-normal", True), ("t2", True),
                        ("countable-chain-condition", True), ("first-countable", True)} <= target
                seed = theory.encode(target)
                assert theory.solver.solve(assumptions=seed), i
                assert not theory.solver.solve(
                    assumptions=seed + [variables["hereditarily-separable"]]), i
                open_cases[g4.id] += 1
            elif exclusion == a8.id:
                # Countable cellularity is the ccc. The two negative cardinal
                # signs together give strict inequality by trichotomy.
                assert {("completely-normal", True), ("t2", True),
                        ("countable-chain-condition", True), ("countable-tightness", True),
                        ("cardinality-less-than-c", False), ("cardinality-c", False)} <= target
                assert theory.solver.solve(assumptions=theory.encode(target)), i
                open_cases[a8.id] += 1
            elif exclusion:
                assert exclusion in c.theorems
                exclusions[exclusion].append((i, target))
            else:
                pending.append(i)
        assert len(targets) == 9943 and not targets.intersection(previous)
        initial = set(frozen_models())
        assert targets | previous <= initial
        removed = initial - targets - previous
        assert len(removed) == 1256, len(removed)
        for target in removed:
            assert not theory.solver.solve(assumptions=theory.encode(target)), target
    # The diamond example establishes one consistency direction for the
    # partial assignment only. Never import its facts into the witness pool.
    problem = c.open_problems["lindelof-ccc-complete-normality"]
    assert consistency_covered(c, ["diamond"])
    diamond = axiom_closure(c, ["diamond"])
    key = "ostaszewski-compactification"
    with closing(p.Theory(*p.canonical_rules(c, diamond))) as context:
        example = p.space_row(c, key, diamond)
        assert not example.contradictions and set(p.space_requirements(c, key)) <= diamond
        pattern, = problem.combinations
        assert set(pattern) <= context.consequences(p._row_bool_map(example).items())
    # Check each cited rule in isolation from the other ledger exclusions.
    counts = Counter()
    for label, group in exclusions.items():
        axioms = tuple(c.theorems[label].axioms)
        assert not axioms or consistency_covered(c, axioms), label
        _, active = p.canonical_rules(c, axiom_closure(c, axioms))
        active = [(k, clause) for k, clause in active if k == label or k not in exclusions]
        assert any(k == label for k, _ in active), label
        with closing(p.Theory(variables, active)) as context:
            for i, target in group:
                assert not context.solver.solve(assumptions=context.encode(target)), (i, label)
        counts[axioms] += len(group)
    excluded = sum(counts.values())
    print("Exclusions by assumption", dict(counts))
    print("Open cases by problem", dict(open_cases))
    print(f"{witnessed} witnessed, {excluded} excluded, "
          f"{sum(open_cases.values())} open, {len(pending)} remaining")
    print("Countable rows left", [i for i in pending if rows[i]["countable"] == "1"])


if __name__ == "__main__":
    main()
