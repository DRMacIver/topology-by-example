"""Find content spaces that witness open generated row problems, including under extra axioms.

The generated existence problems (``FrontierMined`` and its supplements) ask for a space with a
given row of property literals. ``tools/solution_witness_search.py`` looks for ZFC witnesses; this
tool also finds witnesses that need an axiom beyond ZFC: a space whose construction requires one
(``requires``, through its arguments: :func:`content.space_requirements`), or one whose row has
every literal only under ``--assume``d axioms. Rows whose problem is solved or merged are skipped;
rows with a half award are kept and marked ``half``.

A ZFC witness is a candidate for a full resolution; a conditional witness (under axioms) is a
candidate for a half award (one direction consistent), which also needs a certificate of the
axioms' consistency. Either way it is a lead, not a proof: the Lean statement must still be
proved.

Run with ``uv run tools/conditional_row_witnesses.py [--operator OP] [--assume AXIOM] [--json FILE]``.
"""

from __future__ import annotations

import argparse
import json
import sys
from collections.abc import Iterable, Mapping, Sequence
from dataclasses import asdict, dataclass
from pathlib import Path

from .ambient_survey import Literal, content_rows, literal_str

#: problem states the tool reports (``open_problems.derive_state``)
REPORTED_STATES = ("open", "half")


@dataclass(frozen=True)
class Witness:
    problem: str
    state: str
    witness: str
    #: the axioms the witness needs (its construction's, plus any ``--assume``d it needs)
    requires: tuple[str, ...]
    literals: tuple[str, ...]

    @property
    def zfc(self) -> bool:
        return not self.requires


def open_rows(rows: Mapping[str, Sequence[Literal]], states: Mapping[str, str]) -> dict[str, list[Literal]]:
    """The rows whose problem is open or half solved (a problem missing from ``states`` is open)."""
    return {pid: list(lits) for pid, lits in rows.items() if states.get(pid, "open") in REPORTED_STATES}


def match_rows(rows: Mapping[str, Sequence[Literal]], states: Mapping[str, str],
               candidates: Iterable[tuple[str, Mapping[str, bool], tuple[str, ...]]]) -> list[Witness]:
    """Each (problem, candidate) where the candidate has every literal of the row.

    ``candidates`` are ``(name, values, requires)``; a name may occur several times (e.g. its ZFC
    row and its row under assumed axioms, with larger ``requires``): only the first match of a name
    for a problem is kept, so give the weaker requirements first."""
    # Every candidate is tried against every row, so the rows' literals and each candidate's values
    # are compared as bitsets over the rows' properties, bucketed by each row's rarest literal.
    try:
        from . import _query
        _native_match = getattr(_query, "match_row_bitsets", None)
    except Exception:
        _native_match = None
    if _native_match is not None:
        pids = list(rows.keys())
        row_lits = [list(rows[pid]) for pid in pids]
        hits = _native_match(row_lits, candidates)
        lit_strs: dict[str, tuple[str, ...]] = {}
        out_list = []
        for ri, name, requires in hits:
            pid = pids[ri]
            ls = lit_strs.get(pid)
            if ls is None:
                ls = lit_strs[pid] = tuple(literal_str(x) for x in rows[pid])
            out_list.append(Witness(pid, states.get(pid, "open"), name, tuple(sorted(requires)), ls))
        return sorted(out_list, key=lambda w: (w.problem, not w.zfc, w.witness))
    bit: dict[str, int] = {}
    lit_freq: dict[tuple[str, bool], int] = {}
    for lits in rows.values():
        for lit in lits:
            lit_freq[lit] = lit_freq.get(lit, 0) + 1
    always_masks: list[tuple[str, int, int]] = []
    buckets: dict[tuple[str, bool], list[tuple[str, int, int]]] = {}
    for pid, lits in rows.items():
        true = false = 0
        for p, v in lits:
            b = bit.setdefault(p, 1 << len(bit))
            if v:
                true |= b
            else:
                false |= b
        entry = (pid, true, false)
        if not lits:
            always_masks.append(entry)
        else:
            key = min(lits, key=lit_freq.__getitem__)
            buckets.setdefault(key, []).append(entry)
    bit_items = list(bit.items())
    n_bit = len(bit_items)
    out: dict[tuple[str, str], Witness] = {}
    for name, values, requires in candidates:
        true = false = 0
        active_buckets: list[list[tuple[str, int, int]]] = []
        if len(values) > n_bit:
            vget = values.get
            for p, b in bit_items:
                v = vget(p)
                if v is None:
                    continue
                if v == 1:
                    true |= b
                    bkt = buckets.get((p, True))
                    if bkt is not None:
                        active_buckets.append(bkt)
                elif v == 0:
                    false |= b
                    bkt = buckets.get((p, False))
                    if bkt is not None:
                        active_buckets.append(bkt)
        else:
            for p, v in values.items():
                b = bit.get(p)
                if b is not None:
                    if v == 1:  # (as `has_all` compares: equal to True, or to False)
                        true |= b
                        bkt = buckets.get((p, True))
                        if bkt is not None:
                            active_buckets.append(bkt)
                    elif v == 0:
                        false |= b
                        bkt = buckets.get((p, False))
                        if bkt is not None:
                            active_buckets.append(bkt)
        if always_masks:
            active_buckets.append(always_masks)
        for bkt in active_buckets:
            for pid, need_true, need_false in bkt:
                if need_true & true == need_true and need_false & false == need_false and (pid, name) not in out:
                    out[pid, name] = Witness(pid, states.get(pid, "open"), name, tuple(sorted(requires)),
                                             tuple(literal_str(x) for x in rows[pid]))
    return sorted(out.values(), key=lambda w: (w.problem, not w.zfc, w.witness))


def candidate_rows(c, operators: Sequence[str] = (), assume: Sequence[str] = (), min_status: str = "lean"):
    """``(name, values, requires)`` for every content space (and ``OP(space)``): first its row in
    ZFC (requires: the construction's axioms), then, with ``assume``, its row under them."""
    from .content import axiom_closure, prefetch_space_rows, space_requirements

    prefetch_space_rows(c, c.spaces)
    for name, sid, values in content_rows(c, (), operators, min_status):
        yield name, values, space_requirements(c, sid)
    if assume:
        axioms = sorted(axiom_closure(c, assume))
        for name, sid, values in content_rows(c, axioms, operators, min_status):
            yield name, values, tuple(sorted(set(space_requirements(c, sid)) | set(assume)))


def search(c, operators: Sequence[str] = (), assume: Sequence[str] = (),
           min_status: str = "lean") -> tuple[dict[str, list[Literal]], list[Witness]]:
    """The open and half-solved generated rows, and their witnesses among the content's spaces."""
    from .open_problems import load_open_problems_catalogue, read_catalogue_json_digest
    from .reconstruction import DEFAULT_CATALOGUE_PATH, generated_targets

    data, _ = read_catalogue_json_digest(DEFAULT_CATALOGUE_PATH)
    problems = data["problems"]
    rows, _, _ = generated_targets(c, problems)
    states = {p.id: p.state for p in load_open_problems_catalogue().problems}
    rows = open_rows(rows, states)
    return rows, match_rows(rows, states, candidate_rows(c, operators, assume, min_status))


def by_problem(found: Iterable[Witness]) -> dict[str, list[Witness]]:
    """The witnesses grouped by problem (ZFC witnesses first within each)."""
    out: dict[str, list[Witness]] = {}
    for w in found:
        out.setdefault(w.problem, []).append(w)
    return {pid: sorted(ws, key=lambda w: (not w.zfc, len(w.requires), w.witness)) for pid, ws in sorted(out.items())}


#: the report's sections: (title, state, whether some witness is ZFC)
SECTIONS = (
    ("open, with a ZFC witness (full-resolution candidates)", "open", True),
    (("open, with only conditional witnesses (half-award candidates; the axioms need a consistency "
      "certificate)"), "open", False),
    ("half solved, with a ZFC witness (would complete the problem)", "half", True),
    ("half solved, with only conditional witnesses (probably the half award's own witness)", "half", False),
)


def report(rows: Mapping[str, Sequence[Literal]], found: Sequence[Witness], max_witnesses: int = 3,
           verbose: bool = False) -> str:
    """The witnessed problems by section, each with its first ``max_witnesses`` witnesses; the last
    section (already credited, most likely) is only counted unless ``verbose``."""
    groups = by_problem(found)
    lines = [(f"{len(rows)} generated row problems open or half solved; {len(groups)} have a witness "
              "among the content's spaces")]
    for title, state, zfc in SECTIONS:
        pids = [pid for pid, ws in groups.items() if ws[0].state == state and ws[0].zfc == zfc]
        lines.append(f"{title}: {len(pids)}")
        if state == "half" and not zfc and not verbose:
            if pids:
                lines.append("  (listed with --verbose)")
            continue
        for pid in pids:
            ws = groups[pid]
            shown = "; ".join(w.witness + (f" (requires {', '.join(w.requires)})" if w.requires else "")
                              for w in ws[:max_witnesses])
            more = f"; +{len(ws) - max_witnesses} more" if len(ws) > max_witnesses else ""
            lines.append(f"  {pid} [{state}] {shown}{more}")
    lines.append("Each is a lead, not a proof: the problem's Lean statement must still be proved.")
    return "\n".join(lines)


def main(argv: Sequence[str] | None = None) -> int:
    from .content import load_content

    ap = argparse.ArgumentParser(prog="tools/conditional_row_witnesses.py", description=__doc__.split("\n\n")[0])
    ap.add_argument("--operator", action="append", default=[], metavar="OPID",
                    help="also try OPID(space) for every content space (repeatable)")
    ap.add_argument("--assume", action="append", default=[], metavar="AXIOM",
                    help="also try each row under these content axioms (repeatable)")
    ap.add_argument("--status", default="lean", help="minimum status of values (default lean)")
    ap.add_argument("--max-witnesses", type=int, default=3, help="witnesses shown per problem (default 3)")
    ap.add_argument("--verbose", action="store_true",
                    help="also list half-solved problems with only conditional witnesses")
    ap.add_argument("--json", type=Path, metavar="FILE", help="write every witness as JSON")
    args = ap.parse_args(argv)

    c = load_content()
    for kind, ids, known in (("axiom", args.assume, c.axioms), ("operator", args.operator, c.operators)):
        if bad := [x for x in ids if x not in known]:
            ap.error(f"unknown {kind}(s): {', '.join(bad)}")
    rows, found = search(c, args.operator, args.assume, args.status)
    print(report(rows, found, args.max_witnesses, args.verbose))
    if args.json:
        data = [dict(asdict(w), zfc=w.zfc) for w in found]
        args.json.write_text(json.dumps(data, indent=1) + "\n", encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
