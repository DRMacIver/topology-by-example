"""Split one published bounds gain at measured PR boundaries.

Only the certificate in the award file is needed at site build time. Intermediate
counts never become entries on the public timeline or separate payable intervals.
"""

from __future__ import annotations

import datetime as dt
import math
from dataclasses import replace
from typing import Any, Sequence

from .scoring import (
    POINTS_PER_BIT,
    BoundsSnapshot,
    RowAward,
    ScopeBounds,
    parse_row_award,
    score_award_interval,
)

CREDIT = ("contributor", "github", "agent", "model")
FIELDS = {"number", "createdAt", "depends_on", *CREDIT, "after", "points"}
COUNTS = ("n_props", "u_zfc", "u_cons", "l_zfc", "l_cons")


def ordered_prs(prs: list[dict]) -> list[dict]:
    """Take the earliest ready PR, breaking opening-time ties by number."""
    pending = {}
    for pr in prs:
        if not isinstance(pr, dict) or set(pr) - FIELDS:
            raise ValueError(f"invalid contribution: {pr!r}")
        n = pr.get("number")
        if type(n) is not int or n <= 0 or n in pending:
            raise ValueError(f"invalid or duplicate PR number: {n}")
        stamp = pr.get("createdAt")
        if not isinstance(stamp, str) or not stamp.endswith("Z"):
            raise ValueError(f"#{n}: expected GitHub UTC createdAt")
        opened = dt.datetime.strptime(stamp, "%Y-%m-%dT%H:%M:%SZ")
        deps = pr.get("depends_on", [])
        if not isinstance(deps, list) or any(type(d) is not int for d in deps):
            raise ValueError(f"#{n}: expected PR numbers in depends_on")
        if "contributor" not in pr or any(
            not isinstance(pr[k], str) or not pr[k].strip() for k in CREDIT if k in pr
        ):
            raise ValueError(f"#{n}: missing or invalid contributor details")
        pending[n] = (opened, set(deps), pr)
    done = set()
    result = []
    while pending:
        ready = [(opened, n) for n, (opened, deps, _) in pending.items() if deps <= done]
        if not ready:
            raise ValueError(f"unknown or cyclic dependencies among PRs {sorted(pending)}")
        _, n = min(ready)
        result.append(pending.pop(n)[2])
        done.add(n)
    return result


def boundary(pr: dict, following: dict) -> bool:
    return any(pr.get(key) != following.get(key) for key in CREDIT)


def measurement(snap: BoundsSnapshot) -> dict:
    """Keep integer counts, never the rounded remaining_bits display value."""
    # Every checkpoint in one interval is measured on the base's scoring set,
    # even when this particular PR admits a new property.
    b = snap.before_admission or snap.before_recount or snap.scoring_bounds
    if (snap.all_props is None or not snap.commit or b.backend != "pyganak"
            or b.effective_independent_rows is not None or b.scc_count is not None):
        raise ValueError("expected a full exact bounds measurement with a revision")
    return dict(commit=snap.commit, n_props=b.n_props,
                u_zfc=b.u_zfc_reduced if b.u_zfc_reduced is not None else b.u_zfc,
                u_cons=b.u_cons_reduced if b.u_cons_reduced is not None else b.u_cons,
                l_zfc=b.l_zfc_eff, l_cons=b.l_cons_eff)


def _gap(after: dict, n_props: int) -> float:
    if (not isinstance(after, dict) or set(after) != {"commit", *COUNTS}
            or not isinstance(after["commit"], str) or not after["commit"].strip()
            or any(type(after[k]) is not int or after[k] <= 0 for k in COUNTS)
            or after["n_props"] != n_props):
        raise ValueError("invalid counts or changed property set at an intermediate measurement")
    if not (after["l_zfc"] <= after["l_cons"] <= after["u_cons"] <= after["u_zfc"]):
        raise ValueError("inconsistent intermediate bounds")
    return ScopeBounds(n_props=n_props, u_zfc=after["u_zfc"], u_cons=after["u_cons"],
                       l_zfc_named=after["l_zfc"], l_cons_named=after["l_cons"]).remaining_bits


def apportion(history: Sequence[BoundsSnapshot], base: str, head: str, steps: list[dict],
              *, points_per_bit: int = POINTS_PER_BIT):
    """Yield marginal credits, carrying rounding and any temporary regression forward."""
    if not isinstance(steps, list) or len(steps) < 2 or ordered_prs(steps) != steps:
        raise ValueError("expected at least two PRs in dependency-respecting opening order")
    report = score_award_interval(history, base, head, points_per_bit=points_per_bit)
    end = next(i for i, s in enumerate(history) if s.id == head)
    if history[end - 1].id != base:
        raise ValueError("split adjacent snapshots separately")
    b = history[end - 1].scoring_bounds
    if not report.points:
        raise ValueError("expected a paying global interval")
    # An earlier gain can exceed what survived at publication. Never allocate
    # more than the published gain, or pay twice for a dip and recovery.
    best = report.base_remaining_bits
    bits, paid = 0.0, 0
    group = []
    shares = []
    for i, pr in enumerate(steps):
        group.append(pr["number"])
        if i == len(steps) - 1:
            if "after" in pr:
                raise ValueError("the final measurement must come from the published head")
            cumulative, total = report.effective_delta_bits, report.points
        elif "after" in pr:
            best = min(best, _gap(pr["after"], b.n_props))
            cumulative = min(report.effective_delta_bits, report.base_remaining_bits - best)
            total = math.floor(cumulative * points_per_bit + 1e-12)
        elif boundary(pr, steps[i + 1]) or "points" in pr:
            raise ValueError(f"missing cumulative measurement after #{pr['number']}")
        else:
            continue
        shares.append((pr, tuple(group), cumulative - bits, total - paid))
        bits, paid = cumulative, total
        group = []
    return report, shares


def parse_shared_award(raw: dict[str, Any], history: Sequence[BoundsSnapshot], *,
                       source: str, expected_id: str, points_per_bit: int = POINTS_PER_BIT) -> RowAward:
    """Validate one interval and return its independently recomputed credits."""
    if (raw.get("scope") != "all" or raw.get("waived") or raw.get("delta_bits_cooldown", 0)
            or set(raw).intersection((*CREDIT, "pr"))):
        raise ValueError(f"{source}: shared awards require global scope and per-PR credit")
    record = dict(raw)
    steps = record.pop("steps")
    parent = parse_row_award(dict(record, contributor="Shared"), source=source, expected_id=expected_id)
    report, shares = apportion(history, parent.base_snapshot, parent.head_snapshot, steps,
                               points_per_bit=points_per_bit)
    if parent.points != report.points or not math.isclose(
        parent.delta_bits_mature, report.effective_delta_bits, abs_tol=1e-9
    ):
        raise ValueError(f"{source}: shared total differs from snapshot interval")
    credits = []
    for pr, numbers, bits, points in shares:
        if type(pr.get("points")) is not int or pr["points"] != points:
            raise ValueError(f"{source}: expected {points} points through #{pr['number']}")
        credits.append(replace(parent, **{k: pr[k] for k in CREDIT if k in pr},
                               prs=numbers, points=points, delta_bits_mature=bits))
    return replace(parent, shares=tuple(credits))
