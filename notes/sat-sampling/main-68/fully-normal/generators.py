"""Rank hypothetical examples by closure under ordinary binary sums and wedges.

Run replay.py first to check the ledger. This report never changes it.
"""

import argparse
from collections import defaultdict
from contextlib import closing

from replay import normalize_row, read

from topology_by_example import pair_coverage as coverage
from topology_by_example.content import load_content


def candidates(rows, pending, witnessed):
    """Suggest possible edges cheaply. Only the transfer checker can accept a plan."""
    bits = {k: 1 << n for n, k in enumerate(rows[0])}
    masks = [sum(bits[k] for k, value in row.items() if value) for row in rows]
    target = {masks[i]: i for i in pending}
    conn = bits["connected"]
    tip = bits["has-dispersion-point"]
    bic = bits["biconnected"]
    category = bits["second-category"]
    continuum = bits["cardinality-c"]
    small = continuum | bits["cardinality-less-than-c"]
    lost = conn | tip | bic | sum(bits[k] for k in (
        "injectively-path-connected", "path-connected", "strongly-connected", "hyperconnected",
        "ultraconnected",
    ))
    # All 9,943 rows are non-discrete, so both operands are nontrivial.
    operands = sorted(witnessed | pending)
    assert all(not rows[i]["discrete"] for i in operands)
    edges = {}
    for i in sorted(pending):
        a = masks[i]
        for j in operands:
            if j < i and j in pending:
                continue
            b = masks[j]
            common = a & b
            out = (common & ~lost) | ((a | b) & category)
            if (a | b) & continuum and a & small and b & small:
                out |= continuum
            k = target.get(out)
            if k is not None and k != i and k != j:
                edges.setdefault((k, i, j if j in pending else i), ("sum", i, j))
            if common & conn:
                out |= common & lost
                if not out & tip:
                    out &= ~bic
                k = target.get(out)
                if k is not None and k != i and k != j:
                    edges.setdefault((k, i, j if j in pending else i), ("wedge", i, j))
    return edges


def plan(pending, edges, limit, focus):
    """Use only edges whose two prerequisites are already available."""
    uses = defaultdict(list)
    for edge in edges:
        k, i, j = edge
        uses[i].append((j, edge))
        if i != j:
            uses[j].append((i, edge))

    def extend(done, seeds):
        added = dict.fromkeys(seeds)
        todo = list(added)
        while todo:
            for other, edge in uses[todo.pop()]:
                k = edge[0]
                if k in done or k in added:
                    continue
                if other in added or other in done:
                    added[k] = edge
                    todo.append(k)
        return added

    direct = pending - {k for k, _, _ in edges}
    full = extend(set(), sorted(direct))
    # A cycle needs another seed. Keep these rows visible in the report.
    leftover = pending - full.keys()
    ranked = {}
    ranking = []
    for _ in range(limit):
        pool = ((direct | leftover) & focus) - ranked.keys()
        if not pool:
            break
        gain, seed, steps = max(
            (len(extra := extend(ranked, [i])), i, extra) for i in pool
        )
        ranked.update(steps)
        ranking.append((seed, gain, len(ranked)))
    return full, leftover, ranked, ranking


def checked_plan(rows, pending, witnessed, limit, focus):
    edges = candidates(rows, pending, witnessed)
    content = load_content()
    assert set(rows[0]) == set(content.main_properties)
    profiles = {
        f"row-{i}": set(rows[i].items()) | {("?nonempty", True), ("?nontrivial", True)}
        for i in pending | witnessed
    }
    with closing(coverage.Theory(*coverage.canonical_rules(content))) as theory:
        while True:
            result = plan(pending, edges, limit, focus)
            full, _, ranked, _ = result
            selected = (set(full.values()) | set(ranked.values())) - {None}
            expressions = {}
            for edge in selected:
                op, i, j = edges[edge]
                expressions[f"{op}(row-{i}, row-{j})"] = edge
            facts = coverage.constructions(content, theory, profiles, expressions)
            failed = [
                edge for expr, edge in expressions.items()
                if not set(rows[edge[0]].items()) <= facts[expr]
            ]
            if not failed:
                return result, edges
            for edge in failed:
                del edges[edge]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--limit", type=int, default=20)
    parser.add_argument("--steps", action="store_true", help="print the ranked recipes")
    parser.add_argument("focus", nargs="*", help="restrict seeds by signed properties (~ for false)")
    args = parser.parse_args()
    rows = [{k: v == "1" for k, v in normalize_row(row).items()} for row in read("rows.csv")]
    ledger = read("coverage.csv")
    assert len(rows) == len(ledger)
    witnessed = {i for i, entry in enumerate(ledger) if entry["witness"]}
    pending = {i for i, entry in enumerate(ledger) if not entry["exclusion"]} - witnessed
    focus = pending
    for literal in args.focus:
        key = literal.removeprefix("~")
        if key not in rows[0]:
            parser.error(f"unknown property {key}")
        focus = {i for i in focus if rows[i][key] == (key == literal)}
    (full, leftover, ranked, ranking), edges = checked_plan(
        rows, pending, witnessed, args.limit, focus
    )
    direct = {i for i, edge in full.items() if edge is None}
    print("Pending / direct / conditional / cyclic")
    for label, group in [("all", pending), ("focus", focus)]:
        print(label, len(group), len(group & direct), len(group & (full.keys() - direct)),
              len(group & leftover))
    print("Seed / additional rows including seed / cumulative")
    for step in ranking:
        print(*step)
    if args.steps:
        for k, edge in ranked.items():
            if edge is None:
                print(k, "assume witness")
            else:
                op, i, j = edges[edge]
                print(k, op, i, j)


if __name__ == "__main__":
    main()
