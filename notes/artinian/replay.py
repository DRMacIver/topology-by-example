"""Audit the Artinian search on the full property alphabet."""

from __future__ import annotations

import argparse
import json
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import batched
from pathlib import Path
from zipfile import ZIP_BZIP2, ZipFile

from pysat.solvers import Solver

from topology_by_example.content import consistency_covered, load_content
from topology_by_example.finite_profiles import COORDINATES
from topology_by_example.profile_clauses import irredundant_prefix
from topology_by_example.profile_dag import (
    OperatorEngine, TheoryCNF, extract_theory_cnf, precompute_space_rows,
)

import anchor
import attachments
import branch_sites
import chains
from classify import Profiles, solve
import cone_marks
import crowns
import ends
import finite
import forest
import generic
import generic_marks
import hidden
import isolated_growth
import large_masks
import marked
import marked_balanced
import marked_bounded
import marked_branches
import marked_cancel
import marked_caps
import marked_commuting
import marked_cuts
import marked_distinguished
import marked_doubled
import marked_equators
import marked_erase
import marked_frames
import marked_infinite
import marked_layers
import marked_lift
import marked_lower
import marked_mixed
import marked_more
import marked_motion
import marked_open_cuts
import marked_partner
import marked_replace
import marked_root
import marked_single
import marked_solo
import marked_sparse
import marked_sums
import marked_support
import marked_tails
import marked_twins
import marked_vertical
import masks
import middle_marks
import mixed
import moving
import normal
import paired
import poles
import products
import sums
import triple
import varied

HERE = Path(__file__).resolve().parent
START = "37b6da041b75f9dd77461b9b5ca03848955ac97c"
# Sorted, distinct unsigned words exported from the compiled catalogue at
# 185ece15fa744afd86085edbaf79ac066016f018, four little-endian bytes each.
WORDS_HASH = "db826baf75a0c67a22b6db9ad79392ad569f38fcb14e81d8add45b9ec78859f6"


def first_counterexample(clauses, targets):
    """Return a failed implication, or None if every target follows."""
    with Solver(name="g4", bootstrap_with=clauses) as solver:
        for clause in targets:
            if solver.solve(assumptions=[-v for v in clause]):
                return clause
    return None


def frozen(th):
    profiles = Profiles()
    assert profiles.props == th.all_props and profiles.var == th.var
    clauses = profiles.initial
    out = TheoryCNF(th.all_props, th.var, clauses, {})
    assert out.nvars == 312
    assert out.count_zfc()[0] == solve(312, clauses)[0] == 146_618_411
    assert out.count_zfc(ambient=["finite"])[0] == 30_857
    assert out.count_zfc(ambient=["finite", "t0"])[0] == 5_623
    return out


def verify_search(th, initial, *, at_start=False):
    """Check the inclusion exactly. Matching counts alone would not establish it."""
    now = (*th.ambient_units(["artinian"]), *th.zfc_clauses)
    failure = first_counterexample(now, initial.zfc_clauses)
    assert failure is None, failure
    if at_start:
        failure = first_counterexample(initial.zfc_clauses, now)
        assert failure is None, failure
    n = solve(th.nvars, irredundant_prefix(now))[0]
    assert n == th.count_zfc(ambient=["artinian"])[0]
    return n


def finite_facts(th, table=None, *, refine=False, proofs=False):
    """Group completions by the 32 properties of the checked finite T₀ theorem."""
    formula = (*th.ambient_units(["artinian", "finite", "t0"]), *th.zfc_clauses)
    words = defaultdict(list)
    with Solver(name="g4", bootstrap_with=formula) as solver:
        for model in solver.enum_models():
            assert len(model) == th.nvars
            values = {th.all_props[abs(v) - 1]: v > 0 for v in model}
            values["size-one"] = values["subsingleton"] and not values["empty-space-property"]
            word = sum(1 << i for i, p in enumerate(COORDINATES) if values[p])
            words[word].append(frozenset(model))
    assert len(words) == 2260
    assert sha256(b"".join(w.to_bytes(4, "little") for w in sorted(words))).hexdigest() == WORDS_HASH
    assert sum(map(len, words.values())) == th.count_zfc(ambient=["artinian", "finite", "t0"])[0]
    if table:
        exported = {}
        for line in Path(table).read_text().splitlines():
            record = json.loads(line)
            word = int(record["word"])
            assert word not in exported and record["bits"] == f"{word:032b}"[::-1]
            assert record["declaration"] == f"TopologyByExample.FinitePoset.Catalogue.row{word}"
            exported[word] = record["declaration"]
        assert words.keys() == exported.keys()
    # For each word some witness exists. Use only the signs shared by ALL completions.
    facts = {f"finite-{word}": frozenset.intersection(*rows) for word, rows in words.items()}
    if refine:
        ext = finite.extensions(words)
        if proofs:
            finite.check(ext)
        for (v, cut, stab), (rule, inputs) in ext.items():
            assert all(w in words for w in inputs)
            signs = {th.lit("has-cut-point", cut), th.lit("nontrivial-point-stabilizers", stab)}
            matches = [m for m in words[v] if signs <= m]
            assert matches, (rule, inputs, v, cut, stab)
            label = f"{rule}({','.join(map(str, inputs))},{v},{int(cut)},{int(stab)})"
            facts[label] = frozenset.intersection(*matches)
        for v, cut, stab, pointed in finite.pointed_models():
            signs = {th.lit("has-cut-point", cut), th.lit("nontrivial-point-stabilizers", stab),
                     th.lit("pointed-contractions", pointed)}
            matches = [m for m in words[v] if signs <= m]
            assert matches, (v, cut, stab, pointed)
            label = f"unitWord({v},{int(cut)},{int(stab)},{int(pointed)})"
            facts[label] = frozenset.intersection(*matches)
        facts.update(finite.order_facts(th, words))
    return facts


def backbone(solver, facts):
    """Compute all consequences in the original 312 variables."""
    assumptions = sorted(facts)
    assert solver.solve(assumptions=assumptions)
    model = solver.get_model()
    return frozenset(v for v in model if v in facts
                     or not solver.solve(assumptions=[*assumptions, -v]))


def seeds(c, th, table, *, refine, proofs):
    facts = {}
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as solver:
        for sid, zfc, values in precompute_space_rows(c):
            if not zfc or values.get("artinian") is False:
                continue
            row = {th.lit(p, v) for p, v in values.items() if p in th.var}
            closed = backbone(solver, row)
            if th.var["artinian"] in closed:
                facts[sid] = closed
    facts.update(finite_facts(th, table, refine=refine, proofs=proofs))
    return facts


def full_rows(th, facts):
    witnesses = {}
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as solver:
        for expr, row in facts.items():
            if len(row) == th.nvars and th.var["artinian"] in row:
                assert solver.solve(assumptions=sorted(row)), expr
                witnesses.setdefault(row, expr)
    return witnesses


def packed(row):
    return sum(1 << (v - 1) for v in row if v > 0)


def original_seeds(initial, facts):
    """All complete baseline named inputs and uniquely extended finite table entries."""
    before = finite_facts(initial)
    for line in (HERE / "prior.txt").read_text().splitlines():
        name, bits = line.split()
        row = facts[name]
        assert len(row) == 312 and f"{packed(row):078x}" == bits
        before[name] = row
    witnesses = full_rows(initial, before)
    assert len(witnesses) == 518
    return witnesses


def compose(c, th, facts):
    """Only total operators with formal carriers and checked transfer laws are used."""
    products = [
        "indiscrete-double", "indiscrete-countable-prod", "indiscrete-continuum-prod",
        "indiscrete-power-prod", "indiscrete-super-prod", "closed-extension", "open-extension",
    ]
    variants = [(op, None) for op in products]
    variants += [("sum", sid) for sid in [
        "one-point-space", "sierpinski-space", "indiscrete-pair",
        "right-order-reverse-naturals", "left-ray-omega-one",
    ]]
    out = {}
    inputs = {key: {th.all_props[abs(v) - 1]: v > 0 for v in row}
              for key, row in facts.items()}
    with OperatorEngine(c, th, only={op for op, _ in variants}) as engine:
        for op, right in variants:
            assert c.operators[op].lean and not c.operators[op].stub
            assert engine.operators[op].arity == (2 if right else 1)
            arg2 = inputs[right] if right else None
            for left, arg1 in inputs.items():
                values = engine.forced_result_literals(op, arg1, arg2)
                assert values is not None, (op, left, right)
                if values.get("artinian") and len(values) >= th.nvars - 3:
                    row = frozenset(th.lit(p, v) for p, v in values.items())
                    out.setdefault(row, f"{op}({left}{',' + right if right else ''})")
    return {expr: row for row, expr in out.items()}


def cases(c, th, facts, full):
    """Complete the same unconditional constructions separately on both sides of CH."""
    found = {}
    with Solver(name="g4", bootstrap_with=th.zfc_clauses) as zfc:
        for ax in ("ch", "~ch"):
            assert consistency_covered(c, [ax]), ax
            clauses = (*th.zfc_clauses, *th.conditional_clauses[(ax,)])
            with Solver(name="g4", bootstrap_with=clauses) as solver:
                for expr, row in facts.items():
                    if len(row) < th.nvars - 3 or len(row) == th.nvars:
                        continue
                    expanded = backbone(solver, row)
                    if len(expanded) == th.nvars and expanded not in full:
                        assert zfc.solve(assumptions=sorted(expanded))
                        found.setdefault(expanded, {}).setdefault(ax, expr)
    for row, by_case in found.items():
        if len(by_case) == 2:
            full[row] = f"if-ch({by_case['ch']},{by_case['~ch']})"
    conditional = {row: v for row, v in found.items() if row not in full}
    for side in ("ch", "~ch"):
        other = "~ch" if side == "ch" else "ch"
        clauses = (*th.zfc_clauses, *th.conditional_clauses[(other,)])
        with Solver(name="g4", bootstrap_with=clauses) as solver:
            for row, v in conditional.items():
                if side in v:
                    assert not solver.solve(assumptions=sorted(row)), (side, v)
    return conditional


def chain_results(th, path):
    """Classify every surviving hereditarily connected profile, including cardinal gaps."""
    chains.validate_pages(HERE.parents[1] / "content/theorems")
    evidence = chains.classify_bits(th)
    assert len(evidence) == th.count_zfc(ambient=list(chains.AMBIENT))[0]
    result = {}
    if path:
        path.write_text("".join(json.dumps({"key": f"{k:078x}", **v}, sort_keys=True) + "\n"
                                for k, v in sorted(evidence.items())))
    for k, e in evidence.items():
        assert e["kind"] != "excluded"
        guard = chains.AXIOM_LITERALS.get(e["condition"], e["condition"])
        a = e["shape"] or {}
        params = [e["kind"], e["choice"], a.get("level_count", "-"), a.get("tail", "-"),
                  e["default"] or "-", *e["sizes"]]
        result[k] = guard, "chain(" + ",".join(map(str, params)) + ")"
    return result, evidence


def verify_decisions(th, decisions):
    """Check the necessary hypothesis and every unconditional clause on every output."""
    active = (*th.ambient_units(["artinian"]), *th.zfc_clauses)
    compact = irredundant_prefix(active)
    assert first_counterexample(compact, active) is None
    assert first_counterexample(active, compact) is None
    checks = products.Decisions(th)
    profiles = Profiles()
    for k, (guard, witness) in decisions.items():
        assert 0 <= k < 1 << th.nvars and checks.needed(k) == guard, (witness, guard)
    # Cross-check the quick lookup on every pattern of cardinal and cofinality signs.
    for pattern, guard in checks.cache.items():
        assert profiles.guard(pattern) == guard, (pattern, guard)
    width = (th.nvars + 7) // 8
    for keys in batched(decisions, 65536):
        # Use one bit per byte to check all the assignments in parallel.
        raw = b"".join(k.to_bytes(width, "little") for k in keys)
        all_set = int.from_bytes(b"\x01" * len(keys), "little")
        columns = {}
        for i in range(width):
            byte = int.from_bytes(raw[i::width], "little")
            for b in range(8):
                j = 8 * i + b + 1
                columns[j] = byte >> b & all_set
                columns[-j] = all_set ^ columns[j]
        assert columns[th.var["artinian"]] == all_set
        for clause in compact:
            valid = 0
            for lit in clause:
                valid |= columns[lit]
            assert valid == all_set, (clause, keys[(valid ^ all_set).bit_length() // 8])


def lines(decisions):
    for k in sorted(decisions):
        g, w = decisions[k]
        yield f"{k:078x} {g} {w}\n"


def export(path, decisions):
    with path.open("w", encoding="utf-8") as out:
        out.writelines(lines(decisions))


def bundle(path, decisions):
    """Make a standalone Python zip application with individually searchable blocks."""
    with ZipFile(path, "w") as out:
        out.write(HERE / "classify.py", "__main__.py")
        for name in ("baseline.cnf", "exclusions.tsv", "coordinates.tsv", "README.md"):
            out.write(HERE / name, name)
        for name in ("LICENSE", "LICENSES/CC-BY-4.0.txt", "LICENSING.md"):
            out.write(HERE.parents[1] / name, name)
        for block in batched(lines(decisions), 4096):
            out.writestr("witnesses/" + block[0][:78], "".join(block), compress_type=ZIP_BZIP2)


def main():
    if not __debug__:
        raise RuntimeError("The replay requires assertions to be enabled")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--table", type=Path, help="JSONL from export_finite_t0_catalogue --profiles")
    parser.add_argument("--at-start", action="store_true", help=f"check both inclusions at {START}")
    parser.add_argument("--proofs", action="store_true", help="recheck the finite refinements in Lean")
    parser.add_argument("--export", type=Path, help="write all complete witnesses by hexadecimal key")
    parser.add_argument("--bundle", type=Path, help="write a portable lookup with all witnesses")
    parser.add_argument("--t0", type=Path, help="also write the T₀ inputs before marking fibres")
    parser.add_argument("--chains", type=Path, help="write detailed ordinal witnesses as JSONL")
    args = parser.parse_args()
    c = load_content()
    assert not c.problems, c.problems[:5]
    th = extract_theory_cnf(c)
    initial = frozen(th)
    remaining = verify_search(th, initial, at_start=args.at_start)
    prior = initial.count_zfc()[0]
    print(f"{prior:,} initial candidates")
    print(f"{prior - remaining:,} excluded by unconditional rules")
    print(f"{remaining:,} survive the unconditional rules")
    robust = th.count_all_conditional_union(ambient=["artinian"])[0]
    print(f"{robust:,} survive all the recorded conditional exclusions")
    facts = seeds(c, th, args.table, refine=not args.at_start, proofs=args.proofs)
    before = original_seeds(initial, facts)
    rows = full_rows(th, facts)
    assert before.keys() <= rows.keys()
    print(f"{len(before):,} distinct complete unconditional witnesses among the original seeds")
    if args.at_start:
        assert rows.keys() == before.keys()
        return
    # The independent query engine postdates the original checkout.
    import decision

    expected = decision.check_partition(c, th)
    print(f"Independent partition of {expected.total():,} survivors", dict(expected))
    print(f"{len(rows):,} distinct complete unconditional witnesses before compositions")
    facts.update(compose(c, th, facts))
    rows = full_rows(th, facts)
    conditional = cases(c, th, facts, rows)
    decisions = {packed(k): ("zfc", v) for k, v in rows.items()}
    for row, v in conditional.items():
        (entry,) = v.items()
        decisions[packed(row)] = entry
    assert len(decisions) == len(rows) + len(conditional)
    mask = sum(1 << (th.var[p] - 1) for p in ("finite", "t0"))
    finite_t0 = sum(k & mask == mask for k, (g, _) in decisions.items() if g == "zfc")
    assert finite_t0 == th.count_zfc(ambient=["artinian", "finite", "t0"])[0]
    print(f"{finite_t0:,} finite T₀ profiles, all realised")
    chain, evidence = chain_results(th, args.chains)
    print(f"{len(chain):,} hereditarily connected cases", dict(Counter(g for g, _ in chain.values())))
    for k, (guard, witness) in chain.items():
        assert k not in decisions or decisions[k][0] == guard, (guard, witness, decisions.get(k))
        decisions[k] = guard, witness

    def record(label, extra):
        before = len(decisions)
        for k, v in extra.items():
            old = decisions.setdefault(k, v)
            assert old[0] == v[0]
        print(f"{len(decisions) - before:,} further cases from {label}")

    record("ordinal products", products.products(c, th, decisions, evidence))
    initial_products = {}
    record("products with initial chains", ends.end_products(c, th, decisions, initial_products))
    record("chain attachments", attachments.extensions(c, th, initial_products))
    record("branches without closed points", attachments.branches(c, th, initial_products))
    record("two-stage chains", attachments.forks(c, th, initial_products))
    del initial_products
    record("paired intervals, rotating levels and arms", paired.extend(c, th, decisions))
    record("paired isolated and closed points", crowns.crowns(c, th, decisions))
    record("two closed tips over finite equators", crowns.tips(c, th, decisions))
    record("two arms over a generic point", generic.generic(c, th, decisions))
    record("changing and doubling components", sums.sums(c, th, decisions))
    record("mixed doubles", mixed.mixed(c, th, decisions))
    record("finite prefixes and changes to cuts", normal.normal(c, th, decisions))
    record("distinct component types", forest.forest(c, th, decisions))
    record("invariant T₀ summands", marked_sums.t0_sums(c, th, decisions))
    if args.t0:
        inputs = {k: v for k, v in decisions.items() if k >> (th.var["t0"] - 1) & 1}
        verify_decisions(th, inputs)
        export(args.t0, inputs)
        del inputs
    for label, fn in [
        ("finite fibre masks", lambda c, th, d: masks.masks(c, th, proofs=args.proofs)),
        ("two masks on finite orders", lambda c, th, d: large_masks.large_masks(
            c, th, proofs=args.proofs)),
        ("uniform products", products.uniform),
        ("marked fibres", marked.marked),
        ("other finite quotient markings", marked_more.marked_more),
        ("framed rigid quotients", lambda c, th, d: marked_frames.marked_frames(
            c, th, d, proofs=args.proofs)),
        ("moving marks on finite quotients", lambda c, th, d: moving.moving(
            c, th, d, proofs=args.proofs)),
        ("moving and distinguished poles", lambda c, th, d: poles.poles(c, th, proofs=args.proofs)),
        ("interchangeable cofinal arms", lambda c, th, d: marked_equators.marked_equators(
            c, th, proofs=args.proofs)),
        ("three fibre sizes", lambda c, th, d: varied.varied(c, th, d, proofs=args.proofs)),
        ("a distinguished summand", lambda c, th, d: anchor.anchor(c, th, d, proofs=args.proofs)),
        ("moving marks on products", marked_motion.marked_motion),
        ("motions with prescribed support", marked_support.marked_support),
        ("omitting closed points", marked_erase.marked_erase),
        ("moving marks on unbounded branches", marked_branches.marked_branches),
        ("moving marks on terminal arms", lambda c, th, d: marked_branches.marked_branches(
            c, th, d, arms=True)),
        ("omitting isolated points", hidden.hidden),
        ("moving closed points above two levels", cone_marks.cone_marks),
        ("exchanging isolated points below a chain", isolated_growth.isolated_growth),
        ("moving lower points", marked_lower.marked_lower),
        ("two arms over a generic point with enlarged fibres", marked_root.marked_root),
        ("chains at moving closed points", branch_sites.branch_sites),
        ("interchangeable branches", marked_twins.marked_twins),
        ("one moving branch", marked_solo.marked_solo),
        ("upper tails at closed points", lambda c, th, d: marked_tails.marked_tails(
            c, th, d, proofs=args.proofs)),
        ("cancelling a discrete pair", lambda c, th, d: marked_cancel.marked_cancel(
            c, th, d, proofs=args.proofs)),
        ("infinite quotient markings", marked_infinite.marked_infinite),
        ("retaining closed points", marked_layers.marked_layers),
        ("bounded finite fibres", marked_bounded.marked_bounded),
        ("finite sets of exceptional fibres", marked_sparse.marked_sparse),
        ("abelian actions with doubletons", marked_commuting.marked_commuting),
        ("marks on product attachments", marked_cuts.marked_cuts),
        ("cuts without closed points", marked_open_cuts.marked_open_cuts),
        ("isolated or closed cuts at closed points", marked_caps.marked_caps),
        ("doubling all closed endpoints", marked_doubled.marked_doubled),
        ("doubling a single closed point", marked_single.marked_single),
        ("a distinguished closed point", marked_distinguished.marked_distinguished),
        ("retaining a single closed point", generic_marks.generic_marks),
        ("retaining one nonisolated point", middle_marks.middle_marks),
        ("a retained pair in a closed triple", triple.triple),
        ("vertical actions and doubletons", marked_vertical.marked_vertical),
        ("contractible summands with finite quotient", marked_replace.marked_replace),
        ("mixed markings on two products", marked_mixed.marked_mixed),
        ("sums distinguished by the quotient", marked_lift.marked_lift),
        ("a connected non-T₀ finite summand", marked_partner.marked_partner),
        ("invariant summands", marked_sums.marked_sums),
        ("sums of two infinite quotients", marked_balanced.marked_balanced),
    ]:
        record(label, fn(c, th, decisions))
    verify_decisions(th, decisions)
    finite_mask = 1 << (th.var["finite"] - 1)
    realized = sum(bool(k & finite_mask) and g == "zfc" for k, (g, _) in decisions.items())
    assert realized == th.count_zfc(ambient=["artinian", "finite"])[0]
    print(f"{realized:,} finite profiles, all realised")
    for names, label in (
        (["t0"], "T₀"),
        (["finitely-many-open-sets"], "with finitely many open sets"),
    ):
        mask = sum(1 << (th.var[p] - 1) for p in names)
        classes = Counter(g for k, (g, _) in decisions.items() if k & mask == mask)
        assert classes.total() == th.count_zfc(ambient=["artinian", *names])[0]
        print(f"{classes.total():,} {label}, all decided ({classes['zfc']:,} unconditional)")
    totals = Counter(g for g, _ in decisions.values())
    print(f"{totals['zfc']:,} distinct complete unconditional witnesses after compositions")
    print(f"{totals.total() - totals['zfc']:,} exact conditional decisions", dict(totals))
    print(f"{remaining - len(decisions):,} further candidates")
    assert len(decisions) == remaining and totals == expected and totals["zfc"] == robust
    decision.check_coverage(decisions)
    statuses = Counter()
    for guard, n in totals.items():
        statuses[decision.status(guard)] += n
    print(f"Complete classification of {prior:,} profiles", dict(statuses, zfc_refuted=prior - remaining))
    if args.export:
        export(args.export, decisions)
    if args.bundle:
        bundle(args.bundle, decisions)


if __name__ == "__main__":
    main()
