"""Compare the book's chart claims with pi-Base, through the crosswalk.

Usage::

    uv run python -m topology_by_example.compare_pibase
        [--format text|csv|json] [-o FILE] [--include-uncertain] [--write-disagreements]

For every (example, property) claim of the book (its merged view over all
charts, :mod:`topology_by_example.merged`) whose example and property are both
mapped comparably in ``data/crosswalks/steen-seebach--pi-base/``, the book's
claim is compared with pi-Base's value for each mapped pi-Base space (every
instance, for a family). pi-Base's value is the conjunction of the crosswalk's
literals evaluated on the space's asserted and deduced traits
(:mod:`topology_by_example.pibase`); each literal carries its derivation.

Categories (per example/property/pi-Base space):

* ``agree`` / ``disagree``: the book has 1 or 0 and pi-Base has a value;
* ``pibase-unknown``: the book has 1 or 0 and pi-Base has no value;
* ``book-blank-pibase-known`` / ``book-unreadable-pibase-known``: the book is
  blank (or ``?`` in our scan) and pi-Base has a value;
* ``both-unknown``: neither has a value;
* ``book-dash``: the book prints a dash (inapplicable);
* ``book-conflict``: the book's charts disagree among themselves.

Claims that cannot be compared are counted by reason (example unmapped or
uncertain, property absent from pi-Base, ...). Family rows whose instances get
different pi-Base values are listed.

``disagree`` and ``book-conflict`` entries are pinned in
``disagreements.yaml``; the data-integrity tests fail if the computed set
differs. ``--write-disagreements`` rewrites that file, keeping the ``status``
and ``note`` we have recorded for entries that persist.
"""

from __future__ import annotations

import argparse
import csv
import io
import json
import sys
from collections import Counter
from dataclasses import asdict, dataclass, field
from pathlib import Path

import yaml

from . import SOURCES_DIR
from .crosswalk import STEEN_SEEBACH_PIBASE, Crosswalk, PropertyMapping, load_crosswalk
from .merged import MergedStatus, UnknownReason, merged_view
from .pibase import PiBase, load_pibase
from .sources import Source, load_source
from .yaml_load import safe_load_yaml

#: The book layers compared (the second edition is the only edition used).
BOOKS = ("steen-seebach-2e",)
PIBASE_ID = "pi-base"
DISAGREEMENTS_FILE = "disagreements.yaml"

CATEGORIES = (
    "agree",
    "disagree",
    "pibase-unknown",
    "book-blank-pibase-known",
    "book-unreadable-pibase-known",
    "both-unknown",
    "book-dash",
    "book-conflict",
)
PINNED_CATEGORIES = ("disagree", "book-conflict")
#: Fields of a pinned entry that are ours, not computed.
OUR_FIELDS = ("status", "note")


@dataclass(frozen=True)
class LiteralValue:
    """pi-Base's value for one literal of the crosswalk formula, with its justification."""

    property: str
    wanted: bool  # the literal is ``property`` (True) or ``not property`` (False)
    value: bool | None  # the property's value in pi-Base (None: unknown)
    basis: str | None  # "asserted", "deduced" or None
    reference: str | None  # trait file (asserted) or "T... from P..., ..." (deduced)
    proof: tuple[str, ...] = ()  # deduced: all theorems used, in order
    assumptions: tuple[str, ...] = ()  # deduced: the asserted traits the proof starts from

    @property
    def holds(self) -> bool | None:
        return None if self.value is None else self.value == self.wanted


@dataclass(frozen=True)
class PiValue:
    value: bool | None
    literals: tuple[LiteralValue, ...]

    def deciding(self) -> tuple[LiteralValue, ...]:
        """The literals that decide the value (all for True, the failing ones for False)."""
        if self.value is False:
            return tuple(lit for lit in self.literals if lit.holds is False)
        if self.value is True:
            return self.literals
        return ()

    @property
    def basis(self) -> str | None:
        bases = {lit.basis for lit in self.deciding()}
        if not bases:
            return None
        return bases.pop() if len(bases) == 1 else "mixed"

    @property
    def reference(self) -> str | None:
        refs = [lit.reference for lit in self.deciding() if lit.reference]
        return "; ".join(refs) if refs else None

    @property
    def proof(self) -> list[str]:
        out: dict[str, None] = {}
        for lit in self.deciding():
            out.update(dict.fromkeys(lit.proof))
        return list(out)

    @property
    def assumptions(self) -> list[str]:
        return sorted({a for lit in self.deciding() for a in lit.assumptions})


@dataclass(frozen=True)
class Comparison:
    example: int
    property: str
    book_status: str
    marks: dict[str, str]
    pibase_space: str
    pibase_formula: str
    pibase: PiValue
    category: str


@dataclass(frozen=True)
class NotComparable:
    example: int
    property: str
    reason: str


@dataclass
class Report:
    book: str
    comparisons: list[Comparison] = field(default_factory=list)
    not_comparable: list[NotComparable] = field(default_factory=list)
    #: (example, property) -> {space: value} for family rows whose instances differ
    family_differences: list[tuple[int, str, dict[str, bool | None]]] = field(default_factory=list)

    def counts(self) -> Counter:
        return Counter(c.category for c in self.comparisons)

    def not_comparable_counts(self) -> Counter:
        return Counter(n.reason for n in self.not_comparable)

    def pinned(self) -> list[Comparison]:
        return [c for c in self.comparisons if c.category in PINNED_CATEGORIES]


def pibase_value(pb: PiBase, space: str, mapping: PropertyMapping) -> PiValue:
    d = pb.deduce(space)
    lits = []
    for prop, wanted in mapping.pibase:
        value = d.values.get(prop)
        basis = reference = None
        proof: tuple[str, ...] = ()
        assumptions: tuple[str, ...] = ()
        if value is not None:
            der = d.derivations[prop]
            if der.asserted:
                basis = "asserted"
                reference = pb.traits[(space, prop)].upstream_path
            else:
                basis = "deduced"
                reference = f"{der.theorem} from {', '.join(der.support)}"
                full = d.proof([prop])
                proof, assumptions = full.theorems, full.assumptions
        lits.append(LiteralValue(prop, wanted, value, basis, reference, proof, assumptions))
    holds = [lit.holds for lit in lits]
    value = False if False in holds else (True if all(h is True for h in holds) else None)
    return PiValue(value, tuple(lits))


def _category(status: MergedStatus, reason: UnknownReason | None, value: bool | None) -> str:
    if status is MergedStatus.CONFLICT:
        return "book-conflict"
    if status is MergedStatus.INAPPLICABLE:
        return "book-dash"
    if status is MergedStatus.UNKNOWN:
        if value is None:
            return "both-unknown"
        return "book-unreadable-pibase-known" if reason is UnknownReason.UNREADABLE else "book-blank-pibase-known"
    if value is None:
        return "pibase-unknown"
    return "agree" if (status is MergedStatus.HAS) == value else "disagree"


def compare(book: Source, pb: PiBase, cw: Crosswalk, include_uncertain: bool = False) -> Report:
    report = Report(book=book.id)
    for claim in merged_view(book):
        sm = cw.spaces.get(claim.space)
        pm = cw.properties.get(claim.property)
        reason = None
        if sm is None:
            reason = "example not in crosswalk"
        elif sm.correspondence == "none":
            reason = "example has no pi-Base space"
        elif sm.correspondence == "uncertain" and not include_uncertain:
            reason = "example mapping uncertain"
        elif not sm.pibase:
            reason = "example has no pi-Base space"
        elif pm is None:
            reason = "property not in crosswalk"
        elif not pm.comparable:
            reason = f"property {pm.relation} in pi-Base"
        if reason:
            report.not_comparable.append(NotComparable(claim.space, claim.property, reason))
            continue
        values: dict[str, bool | None] = {}
        for space in sm.pibase:
            pv = pibase_value(pb, space, pm)
            values[space] = pv.value
            report.comparisons.append(
                Comparison(
                    example=claim.space,
                    property=claim.property,
                    book_status=str(claim.status),
                    marks=dict(claim.marks),
                    pibase_space=space,
                    pibase_formula=pm.formula_text,
                    pibase=pv,
                    category=_category(claim.status, claim.unknown_reason, pv.value),
                )
            )
        if len(set(values.values())) > 1:
            report.family_differences.append((claim.space, claim.property, values))
    return report


# ---------------------------------------------------------------------------
# Pinned disagreements


def pinned_entry(edition: str, c: Comparison) -> dict:
    return {
        "edition": edition,
        "example": c.example,
        "property": c.property,
        "kind": c.category,
        "book": dict(c.marks),
        "pibase_space": c.pibase_space,
        "pibase_formula": c.pibase_formula,
        "pibase_value": c.pibase.value,
        "pibase_basis": c.pibase.basis,
        "pibase_reference": c.pibase.reference,
        "pibase_proof": c.pibase.proof,
        "pibase_assumptions": c.pibase.assumptions,
    }


def entry_key(e: dict) -> tuple:
    return (e["edition"], e["example"], e["property"], e["pibase_space"])


def computed_disagreements(reports: list[Report]) -> list[dict]:
    out = []
    for r in reports:
        out.extend(pinned_entry(r.book, c) for c in r.pinned())
    order = {b: i for i, b in enumerate(BOOKS)}
    return sorted(out, key=lambda e: (order.get(e["edition"], 99), e["example"], e["property"], e["pibase_space"]))


def strip_ours(e: dict) -> dict:
    return {k: v for k, v in e.items() if k not in OUR_FIELDS}


def load_pinned(path: Path) -> list[dict]:
    if not path.is_file():
        return []
    data = safe_load_yaml(path.read_text(encoding="utf-8"))
    return data or []


DISAGREEMENTS_HEADER = """\
# Pinned disagreements between Counterexamples in Topology and pi-Base.
#
# GENERATED by `uv run python -m topology_by_example.compare_pibase
# --write-disagreements` from the chart layers, the pi-Base snapshot and this
# crosswalk; the data-integrity tests fail if the computed set differs from
# this file (so a pi-Base refresh or a crosswalk change shows up as a diff).
# Only `status` and `note` are ours: they are kept when the file is rewritten.
#
#   edition:          book layer (steen-seebach-2e)
#   example, property: the book's example number and property id
#   kind:             disagree (the book's definite 1/0 differs from pi-Base) or
#                     book-conflict (the book's charts disagree among themselves)
#   book:             the marks as printed, per chart
#   pibase_space:     the pi-Base space compared (one entry per family instance)
#   pibase_formula:   the crosswalk formula evaluated in pi-Base
#   pibase_value:     its value (null: unknown)
#   pibase_basis:     asserted / deduced / mixed (over the deciding literals)
#   pibase_reference: trait file (asserted) or "theorem from properties" (deduced)
#   pibase_proof:     all pi-Base theorems used (deduced values), in order
#   pibase_assumptions: the space's asserted traits that proof starts from
#   status:           unadjudicated | book-wrong | pibase-wrong | crosswalk-wrong |
#                     both-defensible (our adjudication; starts unadjudicated)
#   note:             optional, ours
"""


def write_disagreements(path: Path, reports: list[Report]) -> tuple[int, int]:
    """Rewrite the pinned file; return (entries written, entries dropped)."""
    old = {entry_key(e): e for e in load_pinned(path)}
    out = []
    for e in computed_disagreements(reports):
        prev = old.pop(entry_key(e), {})
        e["status"] = prev.get("status", "unadjudicated")
        if prev.get("note"):
            e["note"] = prev["note"]
        out.append(e)
    text = DISAGREEMENTS_HEADER + yaml.safe_dump(out, sort_keys=False, allow_unicode=True, width=100)
    path.write_text(text, encoding="utf-8")
    return len(out), len(old)


# ---------------------------------------------------------------------------
# Output


def _show(mark: str) -> str:
    return {"": "blank", "?": "?"}.get(mark, mark)


def _val(v: bool | None) -> str:
    return {True: "1", False: "0", None: "unknown"}[v]


def _marks(m: dict[str, str]) -> str:
    return ", ".join(f"{k}={_show(v)}" for k, v in m.items())


def to_text(reports: list[Report]) -> str:
    out = io.StringIO()
    for r in reports:
        counts = r.counts()
        claims = len({(c.example, c.property) for c in r.comparisons})
        out.write(f"== {r.book} vs pi-Base: {len(r.comparisons)} comparisons ({claims} book claims)\n")
        for k in CATEGORIES:
            out.write(f"  {k}: {counts.get(k, 0)}\n")
        nc = r.not_comparable_counts()
        out.write(f"  not comparable: {sum(nc.values())} claims\n")
        for k, v in sorted(nc.items()):
            out.write(f"    {k}: {v}\n")
        out.write(f"\n  Family rows whose instances differ in pi-Base: {len(r.family_differences)}\n")
        for n, p, vals in r.family_differences:
            out.write(f"    #{n} {p}: " + ", ".join(f"{s}={_val(v)}" for s, v in vals.items()) + "\n")
        for cat in ("disagree", "book-conflict"):
            items = [c for c in r.comparisons if c.category == cat]
            out.write(f"\n  {cat}: {len(items)}\n")
            for c in items:
                out.write(
                    f"    #{c.example} {c.property}: book {_marks(c.marks)}; {c.pibase_space} "
                    f"[{c.pibase_formula}] = {_val(c.pibase.value)} ({c.pibase.basis}: {c.pibase.reference})\n"
                )
        out.write("\n")
    return out.getvalue()


def to_csv(reports: list[Report]) -> str:
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(
        ["book", "example", "property", "category", "book_status", "marks", "pibase_space", "pibase_formula",
         "pibase_value", "pibase_basis", "pibase_reference"]
    )
    for r in reports:
        for c in r.comparisons:
            w.writerow(
                [r.book, c.example, c.property, c.category, c.book_status, _marks(c.marks), c.pibase_space,
                 c.pibase_formula, _val(c.pibase.value), c.pibase.basis or "", c.pibase.reference or ""]
            )
        for n in r.not_comparable:
            w.writerow([r.book, n.example, n.property, "not-comparable", "", "", "", "", "", "", n.reason])
    return buf.getvalue()


def to_json(reports: list[Report]) -> str:
    data = []
    for r in reports:
        data.append(
            {
                "book": r.book,
                "counts": dict(r.counts()),
                "not_comparable_counts": dict(r.not_comparable_counts()),
                "comparisons": [
                    {
                        "example": c.example,
                        "property": c.property,
                        "category": c.category,
                        "book_status": c.book_status,
                        "marks": c.marks,
                        "pibase_space": c.pibase_space,
                        "pibase_formula": c.pibase_formula,
                        "pibase_value": c.pibase.value,
                        "pibase_literals": [asdict(lit) for lit in c.pibase.literals],
                    }
                    for c in r.comparisons
                ],
                "not_comparable": [asdict(n) for n in r.not_comparable],
                "family_differences": [
                    {"example": n, "property": p, "values": v} for n, p, v in r.family_differences
                ],
            }
        )
    return json.dumps(data, indent=1, ensure_ascii=False) + "\n"


def build_reports(
    books: list[str],
    sources_dir: Path = SOURCES_DIR,
    crosswalk_dir: Path = STEEN_SEEBACH_PIBASE,
    include_uncertain: bool = False,
    pb: PiBase | None = None,
) -> list[Report]:
    if pb is None:
        pb = load_pibase(sources_dir / PIBASE_ID)
    cw = load_crosswalk(crosswalk_dir)
    return [compare(load_source(sources_dir / b), pb, cw, include_uncertain) for b in books]


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(prog="python -m topology_by_example.compare_pibase", description=__doc__.splitlines()[0])
    parser.add_argument("--book", choices=BOOKS, default=None, help=f"book layer (default: {BOOKS[0]})")
    parser.add_argument("--format", choices=["text", "csv", "json"], default="text")
    parser.add_argument("-o", "--output", type=Path, help="write to FILE instead of stdout")
    parser.add_argument("--include-uncertain", action="store_true", help="also compare examples mapped as uncertain")
    parser.add_argument(
        "--write-disagreements",
        action="store_true",
        help=f"rewrite the crosswalk's {DISAGREEMENTS_FILE}, keeping status/note",
    )
    parser.add_argument("--sources-dir", type=Path, default=SOURCES_DIR, help=argparse.SUPPRESS)
    parser.add_argument("--crosswalk-dir", type=Path, default=STEEN_SEEBACH_PIBASE, help=argparse.SUPPRESS)
    args = parser.parse_args(argv)

    if args.write_disagreements:
        if args.include_uncertain:
            print("compare_pibase: --write-disagreements never includes uncertain examples", file=sys.stderr)
            return 1
        reports = build_reports(list(BOOKS), args.sources_dir, args.crosswalk_dir)
        written, dropped = write_disagreements(args.crosswalk_dir / DISAGREEMENTS_FILE, reports)
        print(f"wrote {written} pinned entries to {args.crosswalk_dir / DISAGREEMENTS_FILE}; {dropped} old entries dropped")
        return 0

    reports = build_reports([args.book or BOOKS[0]], args.sources_dir, args.crosswalk_dir, args.include_uncertain)
    text = {"text": to_text, "csv": to_csv, "json": to_json}[args.format](reports)
    if args.output:
        args.output.write_text(text, encoding="utf-8")
    else:
        sys.stdout.write(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
