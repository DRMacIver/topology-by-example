"""The book's claim for each (space, property) pair, combined across all charts."""

from __future__ import annotations

from collections import Counter
from dataclasses import dataclass
from enum import StrEnum

from .sources import DEFINITE_MARKS, Source


class MergedStatus(StrEnum):
    HAS = "has"  # every definite mark is 1
    LACKS = "lacks"  # every definite mark is 0
    INAPPLICABLE = "inapplicable"  # every definite mark is -
    CONFLICT = "conflict"  # definite marks differ between charts
    UNKNOWN = "unknown"  # no chart has a definite mark


class UnknownReason(StrEnum):
    BLANK = "blank"  # blank in every chart: the book does not say
    UNREADABLE = "unreadable"  # ? in at least one chart: our scan cannot say


_SINGLE = {"1": MergedStatus.HAS, "0": MergedStatus.LACKS, "-": MergedStatus.INAPPLICABLE}


@dataclass(frozen=True)
class MergedClaim:
    space: int
    space_id: str | None  # None if the space number is not in spaces.yaml
    space_name: str | None
    property: str
    #: chart id -> raw mark ("1", "0", "-", "" or "?"), in chart order; charts
    #: in which the pair does not appear are omitted.
    marks: dict[str, str]
    status: MergedStatus
    #: Set only when status is UNKNOWN.
    unknown_reason: UnknownReason | None = None


def merge_marks(marks: dict[str, str]) -> tuple[MergedStatus, UnknownReason | None]:
    definite = {m for m in marks.values() if m in DEFINITE_MARKS}
    if len(definite) > 1:
        return MergedStatus.CONFLICT, None
    if definite:
        return _SINGLE[definite.pop()], None
    if "?" in marks.values():
        return MergedStatus.UNKNOWN, UnknownReason.UNREADABLE
    return MergedStatus.UNKNOWN, UnknownReason.BLANK


def merged_view(source: Source) -> list[MergedClaim]:
    """One claim per (space, property) pair appearing in at least one chart.

    Ordered by space number, then by property order in properties.yaml
    (properties not in properties.yaml come last, alphabetically).
    """
    marks: dict[tuple[int, str], dict[str, str]] = {}
    for chart in source.charts:
        for cell in chart.long_form():
            marks.setdefault((cell.space, cell.property), {})[chart.id] = cell.mark
    spaces = {s.number: s for s in source.spaces}
    order = {p.id: i for i, p in enumerate(source.properties)}

    def key(k: tuple[int, str]):
        space, prop = k
        return (space, order.get(prop, len(order)), prop)

    out = []
    for space, prop in sorted(marks, key=key):
        m = marks[(space, prop)]
        status, reason = merge_marks(m)
        sp = spaces.get(space)
        out.append(
            MergedClaim(
                space=space,
                space_id=sp.id if sp else None,
                space_name=sp.name if sp else None,
                property=prop,
                marks=m,
                status=status,
                unknown_reason=reason,
            )
        )
    return out


def status_counts(claims) -> Counter:
    """Counts by status, with UNKNOWN split as ``unknown (blank)`` / ``unknown (unreadable)``."""
    c: Counter = Counter()
    for claim in claims:
        if claim.status is MergedStatus.UNKNOWN:
            c[f"unknown ({claim.unknown_reason})"] += 1
        else:
            c[str(claim.status)] += 1
    return c


def format_counts(counts: Counter) -> str:
    keys = ["has", "lacks", "inapplicable", "conflict", "unknown (blank)", "unknown (unreadable)"]
    total = sum(counts.values())
    return f"{total} pairs: " + ", ".join(f"{k}={counts.get(k, 0)}" for k in keys)
