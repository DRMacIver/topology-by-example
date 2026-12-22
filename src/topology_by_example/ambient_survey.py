"""Survey the unit and pair literals over an ambient: which are witnessed, refuted or open.

An *ambient* is a list of property literals assumed of every space considered (a slice's
``ambient`` list, or literals given on the command line). A property is *free* over the ambient
when both of its literals are consistent with it (a SAT check against the content's implication
theorems, under the assumed axioms). For each free literal (a *unit*) and each pair of free
literals of distinct properties, the survey reports whether some known space with the ambient
has it (*witnessed*, naming the witness), the theory refutes it together with the ambient
(*refuted*), or neither (*open*). Witnesses are the content's spaces, and optionally the rows of
unary constructions ``OP(space)`` of every content space, derived under the assumed axioms.

The pair report also lists the *hubs*: the literals occurring in the most open pairs that no
witness can fill (every witness refutes one of the two literals), and, per witness, the unknown
cells whose settlement would close the most open pairs or units (``--targets``).

Run with ``uv run tools/ambient_survey.py --slice ID [...]``. The output is a research lead:
an open pair is open relative to the recorded content only, and closing it needs a Lean proof.

The classification functions are pure (a witness mapping and a consistency oracle) so they can
be tested on synthetic data.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
import time
from collections import Counter
from collections.abc import Callable, Iterable, Iterator, Mapping, Sequence
from dataclasses import dataclass, field
from itertools import combinations
from pathlib import Path

Literal = tuple[str, bool]
#: a known space's values: property -> value (properties it does not determine are absent)
Values = Mapping[str, bool]
#: a consistency oracle: are these literals jointly consistent with the theory?
Oracle = Callable[[list[Literal]], bool]

WITNESSED, REFUTED, OPEN = "witnessed", "refuted", "open"


def parse_literal(text: str) -> Literal:
    """``p`` -> ``(p, True)``, ``~p`` -> ``(p, False)``."""
    text = text.strip()
    return (text[1:], False) if text.startswith("~") else (text, True)


def literal_str(lit: Literal) -> str:
    return lit[0] if lit[1] else "~" + lit[0]


def has_all(values: Values, literals: Iterable[Literal]) -> bool:
    """Does a witness have every one of the literals?"""
    return all(values.get(p) == v for p, v in literals)


def admits(values: Values, lit: Literal) -> bool:
    """Is the literal not refuted by the witness (it agrees, or the cell is unknown)?"""
    return values.get(lit[0]) in (lit[1], None)


# ---------------------------------------------------------------------------
# Pure classification


def free_properties(properties: Iterable[str], ambient: Sequence[Literal], exclude: Iterable[str],
                    consistent: Oracle) -> list[str]:
    """The properties outside the ambient and ``exclude`` with both literals consistent with it."""
    skip = {p for p, _ in ambient} | set(exclude)
    amb = list(ambient)
    return [p for p in properties if p not in skip
            and consistent(amb + [(p, True)]) and consistent(amb + [(p, False)])]


def literals_of(free: Iterable[str]) -> list[Literal]:
    return [(p, v) for p in free for v in (True, False)]


def classify_units(free: Sequence[str], ambient: Sequence[Literal], witnesses: Mapping[str, Values],
                   consistent: Oracle) -> dict[Literal, tuple[str, str | None]]:
    """Each free literal: ``(witnessed, name)``, ``(refuted, None)`` or ``(open, None)``.

    (A free literal is consistent with the ambient alone, so it is refuted only when the oracle is
    stronger than the one :func:`free_properties` used, e.g. with an extra excluded property.)"""
    out: dict[Literal, tuple[str, str | None]] = {}
    for lit in literals_of(free):
        name = next((n for n, w in witnesses.items() if w.get(lit[0]) == lit[1]), None)
        if name is not None:
            out[lit] = (WITNESSED, name)
        elif not consistent(list(ambient) + [lit]):
            out[lit] = (REFUTED, None)
        else:
            out[lit] = (OPEN, None)
    return out


@dataclass
class PairSurvey:
    witnessed: int = 0
    refuted: int = 0
    open: list[tuple[Literal, Literal]] = field(default_factory=list)


def classify_pairs(free: Sequence[str], ambient: Sequence[Literal], witnesses: Mapping[str, Values],
                   consistent: Oracle) -> PairSurvey:
    """Every pair of free literals of distinct properties: witnessed, refuted or open."""
    lits = literals_of(free)
    having = {lit: {n for n, w in witnesses.items() if w.get(lit[0]) == lit[1]} for lit in lits}
    out = PairSurvey()
    amb = list(ambient)
    for a, b in combinations(lits, 2):
        if a[0] == b[0]:
            continue
        if having[a] & having[b]:
            out.witnessed += 1
        elif not consistent(amb + [a, b]):
            out.refuted += 1
        else:
            out.open.append((a, b))
    return out


def fillable(pair: tuple[Literal, Literal], witnesses: Mapping[str, Values]) -> list[str]:
    """The witnesses refuting neither literal of an open pair (each could still have both)."""
    a, b = pair
    return [n for n, w in witnesses.items() if admits(w, a) and admits(w, b)]


def hubs(open_pairs: Iterable[tuple[Literal, Literal]], witnesses: Mapping[str, Values],
         ) -> tuple[Counter, Counter]:
    """``(hub, fill)``: ``hub`` counts each literal's occurrences among the open pairs no witness
    can fill (the hard pairs); ``fill`` counts, per witness, the open pairs it could fill."""
    hub: Counter = Counter()
    fill: Counter = Counter()
    for pair in open_pairs:
        names = fillable(pair, witnesses)
        if names:
            fill.update(names)
        else:
            hub.update(pair)
    return hub, fill


def unit_targets(values: Values, open_units: Iterable[Literal]) -> Counter:
    """Per unknown property of a witness, how many open units settling that cell would close."""
    return Counter(p for p, _ in open_units if p not in values)


def pair_targets(values: Values, open_pairs: Iterable[tuple[Literal, Literal]]) -> Counter:
    """Per unknown property of a witness, how many open pairs settling that cell (the right way)
    would close: the witness has the other literal of the pair and this cell is unknown."""
    g: Counter = Counter()
    for a, b in open_pairs:
        for x, y in ((a, b), (b, a)):
            if x[0] not in values and values.get(y[0]) == y[1]:
                g[x[0]] += 1
    return g


# ---------------------------------------------------------------------------
# Witnesses from the content


def row_values(row, min_status: str = "lean") -> dict[str, bool] | None:
    """A derived row's values of at least ``min_status``; None for a contradictory row."""
    from .content import STATUS_RANK
    from .frontier import _good

    if row.contradictions:
        return None
    state = row.__dict__
    if "derivations" not in state and "_native" in state:
        min_rank = STATUS_RANK.get(min_status)
        if min_rank is not None:
            given, result, prop_index, _ = state["_native"]
            out = result.min_status_values(min_rank)
            if given:
                for p, d in given.items():
                    if p not in prop_index and _good(d.status, min_status):
                        out[p] = d.value
            return out
    return {p: d.value for p, d in row.derivations.items() if _good(d.status, min_status)}


def content_rows(c, axioms: Iterable[str] = (), operators: Sequence[str] = (),
                 min_status: str = "lean") -> Iterator[tuple[str, str, dict[str, bool]]]:
    """``(name, space id, values)`` for every content space (``name`` its id) and, for each
    operator, its application to every content space (``name`` ``OP(id)``). Rows that fail to
    derive or are contradictory are skipped."""
    from .content import evaluate, space_row

    axioms = tuple(axioms)
    for sid in c.spaces:
        try:
            v = row_values(space_row(c, sid, axioms), min_status)
        except Exception:  # noqa: BLE001 - a row that fails to derive is no witness
            v = None
        if v is not None:
            yield sid, sid, v
        for op in operators:
            try:
                v = row_values(evaluate(c, (op, (sid,)), axioms), min_status)
            except Exception:  # noqa: BLE001 - e.g. the operator does not apply to the space
                v = None
            if v is not None:
                yield f"{op}({sid})", sid, v


def collect_witnesses(c, axioms: Iterable[str], ambient: Sequence[Literal], operators: Sequence[str] = (),
                      min_status: str = "lean") -> dict[str, dict[str, bool]]:
    """The known spaces (and constructions) with every literal of the ambient."""
    return {name: v for name, _, v in content_rows(c, axioms, operators, min_status) if has_all(v, ambient)}


# ---------------------------------------------------------------------------
# The tool


@dataclass
class Survey:
    ambient: list[Literal]
    exclude: list[str]
    assume: list[str]
    operators: list[str]
    witnesses: dict[str, dict[str, bool]]
    free: list[str]
    units: dict[Literal, tuple[str, str | None]]
    pairs: PairSurvey | None = None
    hub: Counter = field(default_factory=Counter)
    fill: Counter = field(default_factory=Counter)
    seconds: float = 0.0

    @property
    def open_units(self) -> list[Literal]:
        return [lit for lit, (kind, _) in self.units.items() if kind == OPEN]

    def targets(self, name: str) -> Counter:
        w = self.witnesses[name]
        free = set(self.free)
        if self.pairs is not None:
            g = pair_targets(w, self.pairs.open)
        else:
            g = unit_targets(w, self.open_units)
        return Counter({p: n for p, n in g.items() if p in free})

    def to_json(self, top: int | None = None) -> dict:
        def pair(p):
            return [literal_str(p[0]), literal_str(p[1])]

        out = {
            "ambient": [literal_str(x) for x in self.ambient],
            "exclude": self.exclude,
            "assume": self.assume,
            "operators": self.operators,
            "witnesses": sorted(self.witnesses),
            "free": self.free,
            "units": {literal_str(lit): {"kind": kind, "witness": name}
                      for lit, (kind, name) in self.units.items()},
            "seconds": round(self.seconds, 1),
        }
        if self.pairs is not None:
            out["pairs"] = {
                "witnessed": self.pairs.witnessed,
                "refuted": self.pairs.refuted,
                "open": [pair(p) for p in self.pairs.open],
                "fillable": sum(1 for p in self.pairs.open if fillable(p, self.witnesses)),
            }
            out["hubs"] = [[literal_str(lit), n] for lit, n in self.hub.most_common(top)]
            out["fill"] = [[name, n] for name, n in self.fill.most_common(top)]
        return out


def survey(c, ambient: Sequence[Literal], *, exclude: Iterable[str] = (), assume: Sequence[str] = (),
           operators: Sequence[str] = (), pairs: bool = False, min_status: str = "lean") -> Survey:
    from .content import axiom_closure
    from .frontier import Theory

    t0 = time.time()
    ambient = list(ambient)
    axioms = sorted(axiom_closure(c, assume))
    theory = Theory(c, min_status, assume=assume)
    witnesses = collect_witnesses(c, axioms, ambient, operators, min_status)
    free = free_properties(c.properties, ambient, exclude, theory.consistent)
    units = classify_units(free, ambient, witnesses, theory.consistent)
    out = Survey(ambient, sorted(set(exclude)), list(assume), list(operators), witnesses, free, units)
    if pairs:
        out.pairs = classify_pairs(free, ambient, witnesses, theory.consistent)
        out.hub, out.fill = hubs(out.pairs.open, witnesses)
    out.seconds = time.time() - t0
    return out


def report(s: Survey, top: int = 20) -> str:
    lines = [
        "ambient: " + ", ".join(literal_str(x) for x in s.ambient),
        f"axioms assumed: {', '.join(s.assume) or 'none (ZFC)'}; operators: {', '.join(s.operators) or 'none'}",
        f"{len(s.witnesses)} witnesses; {len(s.free)} free properties",
    ]
    kinds = Counter(kind for kind, _ in s.units.values())
    lines.append(f"units: {kinds[WITNESSED]} witnessed, {kinds[REFUTED]} refuted, {kinds[OPEN]} open")
    for lit in s.open_units:
        lines.append(f"  open unit: {literal_str(lit)}")
    if s.pairs is not None:
        p = s.pairs
        nfill = sum(1 for x in p.open if fillable(x, s.witnesses))
        lines.append(f"pairs: {p.witnessed} witnessed, {p.refuted} refuted, {len(p.open)} open "
                     f"({nfill} fillable: some witness refutes neither literal)")
        lines.append("top hubs (literals in the most open pairs no witness can fill):")
        for lit, n in s.hub.most_common(top):
            lines.append(f"  {literal_str(lit)} {n}")
        lines.append("witnesses that could fill the most open pairs:")
        for name, n in s.fill.most_common(top):
            lines.append(f"  {name} {n}")
    lines.append(f"({s.seconds:.0f}s; open means open relative to the recorded content: a lead, not a result)")
    return "\n".join(lines)


def write_targets(s: Survey, directory: Path, names: Sequence[str] = ()) -> list[Path]:
    """One ``targets-<witness>.txt`` per witness (``names``, default all) with any target: its
    unknown free cells, ranked by how many open pairs (or open units) settling each would close."""
    directory.mkdir(parents=True, exist_ok=True)
    written = []
    for name in names or sorted(s.witnesses):
        if name not in s.witnesses:
            raise SystemExit(f"unknown witness {name!r}")
        g = s.targets(name)
        if not g:
            continue
        path = directory / f"targets-{re.sub(r'[^A-Za-z0-9_.-]+', '_', name).strip('_')}.txt"
        path.write_text("".join(f"{p} {n}\n" for p, n in g.most_common()), encoding="utf-8")
        written.append(path)
    return written


def main(argv: Sequence[str] | None = None) -> int:
    from .content import load_content

    ap = argparse.ArgumentParser(prog="tools/ambient_survey.py", description=__doc__.split("\n\n")[0])
    ap.add_argument("--slice", help="take the ambient from this slice's `ambient` list")
    ap.add_argument("--ambient", action="append", default=[], metavar="[~]PROP",
                    help="an ambient literal (repeatable; added to the slice's)")
    ap.add_argument("--exclude", action="append", default=[], metavar="PROP",
                    help="a property left out of the free properties (repeatable)")
    ap.add_argument("--assume", action="append", default=[], metavar="AXIOM",
                    help="a content axiom assumed for witnesses and the SAT theory (repeatable)")
    ap.add_argument("--operator", action="append", default=[], metavar="OPID",
                    help="also use OPID(space) for every content space as a witness (repeatable)")
    ap.add_argument("--pairs", action="store_true", help="also survey pairs (about 10 s on the real content)")
    ap.add_argument("--status", default="lean", help="minimum status of theorems and values (default lean)")
    ap.add_argument("--top", type=int, default=20, help="how many hubs and fillers to print")
    ap.add_argument("--json", type=Path, metavar="FILE", help="write the full result as JSON")
    ap.add_argument("--targets", type=Path, metavar="DIR",
                    help="write per witness its unknown cells ranked by the open pairs/units they would close")
    ap.add_argument("--target-witness", action="append", default=[], metavar="NAME",
                    help="with --targets: only these witnesses (repeatable; default all)")
    args = ap.parse_args(argv)

    c = load_content()
    ambient: list[Literal] = []
    if args.slice:
        if args.slice not in c.slices:
            ap.error(f"unknown slice {args.slice!r}")
        ambient += [parse_literal(x) for x in c.slices[args.slice].ambient]
    ambient += [parse_literal(x) for x in args.ambient]
    if not ambient:
        ap.error("give --slice (with an ambient list) or --ambient")
    for name, ids, known in (("property", [p for p, _ in ambient] + args.exclude, c.properties),
                             ("axiom", args.assume, c.axioms), ("operator", args.operator, c.operators)):
        if bad := [x for x in ids if x not in known]:
            ap.error(f"unknown {name}(s): {', '.join(bad)}")

    s = survey(c, ambient, exclude=args.exclude, assume=args.assume, operators=args.operator,
               pairs=args.pairs, min_status=args.status)
    print(report(s, args.top))
    if args.json:
        args.json.write_text(json.dumps(s.to_json(), indent=1) + "\n", encoding="utf-8")
        print(f"wrote {args.json}")
    if args.targets:
        paths = write_targets(s, args.targets, args.target_witness)
        print(f"wrote {len(paths)} target lists to {args.targets}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
