"""Logarithmic row-resolution scoring, bounds history snapshots, and obstruction bounties.

This module implements the combinatorial bounds-and-scoring infrastructure for
*Topology by Example*:

1. **Logarithmic telescoping bounds (`ScopeBounds`, `BoundsSnapshot`)**:
   For any property set ``S``, tracks exact ``#SAT`` upper bounds (``u_zfc``,
   ``u_zfc_reduced`` after SAT-verified symbolic SCC/disjunctive collapses, and
   ``u_cons``), operator-closure lower bounds (``l_zfc``, ``l_cons``), and (on
   enumerable slices) exact meta-``#SAT`` effective independent rows capturing
   partial credit for one-way directed DAG edges.

   The remaining log-gap potential is

       G(S) = max(0, u_eff(S) - l_eff(S))

   where

       u_eff = 0.5 * log2(U_ZFC_eff) + 0.5 * log2(U_cons_eff)
       l_eff = 0.5 * log2(L_ZFC_eff) + 0.5 * log2(L_cons_eff).

   Consequently:
   - A ZFC impossibility theorem or ZFC witness construction moves both sides
     and earns **100% credit** (``ΔG`` bits).
   - A one-sided consistency exclusion or conditional space moves only the
     consistency side and earns **50% (half) credit**.
   - A row resolved *pending* other rows (its existence is equivalent to that
     of a T0 row, see ``pending.py``) leaves ``U_ZFC_eff`` and ``U_cons_eff``
     as if it had been excluded, and earns full credit. Witnessed rows stay in
     both bounds.
   - A two-sided SCC collapse between unresolved rows of a study also earns
     full credit for the collapsed rows.
   - A one-way directed implication ``A -> B`` between two unresolved rows
     reduces the meta-``#SAT`` world count from ``2^2 = 4`` to ``3``, earning
     ``2 - log2(3) ≈ 0.415`` of an SCC collapse (fan-out proof and telescoping
     to 1.0 when the reverse edge closes the SCC).

2. **Reviewed property admissions (`score_award_interval`)**:
   The public bounds cover every counted property. Awards track the reviewed set in
   data/bounds-history/properties.yaml. An admission measures the same theory
   on both sets. Progress on the old set earns credit, and the new measurement
   starts the next comparison. Dates never affect the score. A change of
   method (``before_recount``) is handled the same way, so that counting
   pending rows earned nothing when it was introduced.

3. **Curated Obstruction Bounties (`data/bounties/<ID>.yaml`)** and
   **Row-Resolution Awards (`data/row-awards/<ID>.yaml`)**:
   Immutable per-item YAML ledgers (conflict-free across concurrent PRs) that
   aggregate cleanly with the existing open-problems leaderboard.

4. **Static inline SVG logarithmic progress charts (`render_bounds_svg`)**:
   Zero-JavaScript, accessible, light/dark-theme SVG plots of upper vs lower
   bounds over time for global scopes and individual studies.
"""

from __future__ import annotations

import datetime as dt
import html
import math
import re
import warnings
from collections import defaultdict
from dataclasses import asdict, dataclass, field, replace
from functools import cached_property
from pathlib import Path
from typing import Any, Iterable, Mapping, Sequence

import yaml
from pysat.solvers import Solver

from .content import Content
from .open_problems import OpenProblemsCatalogue
from .pending import pending_cubes
from .profile_dag import (
    OperatorEngine,
    SpaceRowCache,
    TheoryCNF,
    assess_global_bounds,
    build_profile_dag,
    count_study_distinct_profiles,
    exact_sum_semilattice_count,
    extract_theory_cnf,
    has_pyganak,
    precompute_space_rows,
)
from .yaml_load import safe_load_yaml

# ---------------------------------------------------------------------------
# Scoring policy constants
# ---------------------------------------------------------------------------

#: Points per effective bit closed across the full tracked property set.
#: Calibrated against the remaining ~46.7 effective bits on the full 305-property
#: set so that clearing the entire remaining set on its own yields ~140,000 points —
#: comfortably but not unassailably ahead of the top open-problems standings,
#: while reserving major headline awards for curated obstruction bounties.
POINTS_PER_BIT: int = 3_000
#: Compatibility alias for the primary scoring rate.
POINTS_PER_BIT_MAIN: int = POINTS_PER_BIT

#: Row cap for enumerating a study's candidate rows in a bounds snapshot. It must exceed the U
#: of every study not marked ``in_progress`` (those are skipped): a truncated enumeration drops
#: witnesses and the partial-profile and meta-DAG counts. Both enumerations in
#: :meth:`SnapshotMeasurement._measure_study` use it.
STUDY_ROW_CAP: int = 50_000

#: Default repository data paths (relative to repo root).
DEFAULT_SNAPSHOTS_REL = Path("data/bounds-history/snapshots.yaml")
#: The snapshots as first recorded, before 39 properties were dropped from the whole history.
ORIGINAL_SNAPSHOTS_REL = Path("data/bounds-history/original-snapshots.yaml")
DEFAULT_PROPERTIES_REL = Path("data/bounds-history/properties.yaml")
DEFAULT_BOUNTIES_REL = Path("data/bounties")
DEFAULT_CATALOGUE_BOUNTIES_REL = Path("data/bounties/catalogue-bounties.yaml")
DEFAULT_ROW_AWARDS_REL = Path("data/row-awards")

#: Core priority studies receiving higher bounty multipliers.
PRIORITY_STUDIES: frozenset[str] = frozenset(
    {
        "compact-hausdorff",
        "weak-separation",
        "non-hausdorff-domain-theory",
        "metrizability-normality-compactness",
        "countability-and-compactness",
        "connectedness-separation-covering",
        "other-properties",
    }
)


def bounty_multiplier(tier: str | None, *, priority: bool) -> int:
    """Multiplier applied to catalogue-linked obstruction bounties.

    - Tier S: ``5x`` (flagship classical obstructions such as Efimov, van Douwen, Nyikos #1)
    - Tier A: ``4x`` if in a priority study or ``main``, else ``3x``
    - Tier B: ``2x`` if in a priority study or ``main``, else ``1x``
    - Tier C / other: ``1x``
    """
    if tier == "S":
        return 5
    if tier == "A":
        return 4 if priority else 3
    if tier == "B":
        return 2 if priority else 1
    return 1

_DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")
_BOUNTY_ID_RE = re.compile(r"^TBE-OP-\d{4,}$")
_ROW_AWARD_ID_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._-]{1,80}$")

BOUNTY_STATUSES = frozenset({"open", "half_claimed", "claimed", "retired"})
BOUNTY_CLAIM_RESOLUTIONS = frozenset(
    {"proved", "disproved", "consistent", "consistent_not", "independent", "literature_resolution"}
)

BOUNTY_KEYS = frozenset(
    {
        "id",
        "title",
        "status",
        "literals",
        "study",
        "priority_study",
        "points",
        "blocked_rows_at_creation",
        "created_date",
        "rationale",
        "related_open_problems",
        "claims",
    }
)
BOUNTY_CLAIM_KEYS = frozenset(
    {
        "contributor",
        "github",
        "agent",
        "model",
        "date",
        "resolution",
        "side",
        "points",
        "lean_declaration",
        "forcing_declaration",
        "notes",
    }
)
ROW_AWARD_KEYS = frozenset(
    {
        "id",
        "date",
        "contributor",
        "github",
        "agent",
        "model",
        "scope",
        "base_snapshot",
        "head_snapshot",
        "delta_bits_mature",
        "delta_bits_cooldown",
        "points",
        "waived",
        "pr",
        "commit",
        "notes",
    }
)


def _safe_log2(n: float | int | None) -> float:
    if n is None or n <= 0:
        return 0.0
    return math.log2(float(n))


def _parse_iso_date(text: str, *, field_name: str = "date") -> dt.date:
    if not isinstance(text, str) or not _DATE_RE.match(text):
        raise ValueError(f"{field_name} must be YYYY-MM-DD, got {text!r}")
    return dt.date.fromisoformat(text)


# ---------------------------------------------------------------------------
# 1. Bounds Snapshots
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class ScopeBounds:
    """Exact combinatorial upper and lower bounds for one property scope or study."""

    n_props: int
    u_zfc: int
    u_cons: int
    l_zfc_named: int
    u_zfc_reduced: int | None = None
    u_cons_reduced: int | None = None
    l_zfc_closure: int | None = None
    l_cons_named: int | None = None
    l_cons_closure: int | None = None
    scc_count: int | None = None
    effective_independent_rows: float | None = None
    collapsed_rows: int = 0
    #: Unwitnessed rows equivalent to T0 rows. ``None`` in snapshots that predate the count.
    pending_rows: int | None = None
    #: Study rows ruled out by the transfer theorems for the T0 quotient.
    quotient_excluded_rows: int = 0
    backend: str = "unknown"
    #: Properties kept by the best sum-semilattice lower bound, carried into the next
    #: snapshot as an additional projection to try alongside the full one.
    semilattice_keep: tuple[str, ...] | None = None

    @property
    def u_zfc_eff(self) -> int | float:
        """Best verified ZFC upper bound (using meta-DAG or symbolic SCC reduction)."""
        l_z = self.l_zfc_eff
        # A meta-DAG estimate can be fractional. Keep exact counts as integers
        # until taking logarithms, even when they exceed 53 significant bits.
        cap = self.u_zfc
        if self.effective_independent_rows is not None:
            return max(l_z, min(cap, l_z + self.effective_independent_rows))
        if self.scc_count is not None:
            return max(l_z, min(cap, l_z + self.scc_count))
        if self.u_zfc_reduced is not None:
            return max(l_z, min(cap, self.u_zfc_reduced))
        return max(l_z, cap)

    @property
    def u_zfc_eff_text(self) -> str:
        """Display every digit of a count and round fractional estimates to whole rows."""
        return f"{round(self.u_zfc_eff):,}"

    @property
    def u_cons_eff(self) -> int | float:
        """Best verified consistency upper bound (incorporating symbolic reductions)."""
        l_c = self.l_cons_eff
        base = self.u_cons_reduced if self.u_cons_reduced is not None else self.u_cons
        # Never exceed u_zfc_eff (consistent rows are a subset of ZFC-consistent rows)
        return max(l_c, min(base, self.u_zfc_eff))

    @property
    def l_zfc_eff(self) -> int:
        return max(1, self.l_zfc_closure if self.l_zfc_closure is not None else self.l_zfc_named)

    @property
    def l_cons_eff(self) -> int:
        cands = [self.l_zfc_eff]
        if self.l_cons_named is not None:
            cands.append(self.l_cons_named)
        if self.l_cons_closure is not None:
            cands.append(self.l_cons_closure)
        return max(cands)

    @property
    def log2_u_zfc(self) -> float:
        return _safe_log2(self.u_zfc)

    @property
    def log2_u_zfc_reduced(self) -> float:
        return _safe_log2(self.u_zfc_reduced if self.u_zfc_reduced is not None else self.u_zfc)

    @property
    def log2_u_zfc_eff(self) -> float:
        return _safe_log2(self.u_zfc_eff)

    @property
    def log2_u_cons(self) -> float:
        return _safe_log2(self.u_cons)

    @property
    def log2_u_cons_eff(self) -> float:
        return _safe_log2(self.u_cons_eff)

    @property
    def log2_l_zfc(self) -> float:
        return _safe_log2(self.l_zfc_eff)

    @property
    def log2_l_cons(self) -> float:
        return _safe_log2(self.l_cons_eff)

    @property
    def effective_upper_bits(self) -> float:
        """Blended upper bound in bits: 0.5 * log2(U_ZFC_eff) + 0.5 * log2(U_cons_eff)."""
        return 0.5 * self.log2_u_zfc_eff + 0.5 * self.log2_u_cons_eff

    @property
    def effective_lower_bits(self) -> float:
        """Blended lower bound in bits: 0.5 * log2(L_ZFC_eff) + 0.5 * log2(L_cons_eff)."""
        return 0.5 * self.log2_l_zfc + 0.5 * self.log2_l_cons

    @property
    def remaining_bits(self) -> float:
        """Telescoping remaining gap in bits (gives 50% credit to one-sided consistency)."""
        return max(0.0, self.effective_upper_bits - self.effective_lower_bits)

    @property
    def remaining_bits_zfc(self) -> float:
        """Pure ZFC remaining gap: log2(U_ZFC_eff) - log2(L_ZFC_eff)."""
        return max(0.0, self.log2_u_zfc_eff - self.log2_l_zfc)

    def to_dict(self) -> dict[str, Any]:
        out: dict[str, Any] = {
            "n_props": self.n_props,
            "u_zfc": self.u_zfc,
            "u_cons": self.u_cons,
            "l_zfc_named": self.l_zfc_named,
        }
        if self.u_zfc_reduced is not None:
            out["u_zfc_reduced"] = self.u_zfc_reduced
        if self.u_cons_reduced is not None:
            out["u_cons_reduced"] = self.u_cons_reduced
        if self.l_zfc_closure is not None:
            out["l_zfc_closure"] = self.l_zfc_closure
        if self.l_cons_named is not None:
            out["l_cons_named"] = self.l_cons_named
        if self.l_cons_closure is not None:
            out["l_cons_closure"] = self.l_cons_closure
        if self.scc_count is not None:
            out["scc_count"] = self.scc_count
        if self.effective_independent_rows is not None:
            out["effective_independent_rows"] = round(self.effective_independent_rows, 4)
        if self.collapsed_rows:
            out["collapsed_rows"] = self.collapsed_rows
        if self.pending_rows is not None:
            out["pending_rows"] = self.pending_rows
        if self.quotient_excluded_rows:
            out["quotient_excluded_rows"] = self.quotient_excluded_rows
        out["backend"] = self.backend
        if self.semilattice_keep is not None:
            out["semilattice_keep"] = list(self.semilattice_keep)
        out["remaining_bits"] = round(self.remaining_bits, 4)
        out["remaining_bits_zfc"] = round(self.remaining_bits_zfc, 4)
        return out

    @classmethod
    def from_dict(cls, raw: Mapping[str, Any]) -> ScopeBounds:
        return cls(
            n_props=int(raw["n_props"]),
            u_zfc=int(raw["u_zfc"]),
            u_cons=int(raw["u_cons"]),
            l_zfc_named=int(raw["l_zfc_named"]),
            u_zfc_reduced=int(raw["u_zfc_reduced"]) if raw.get("u_zfc_reduced") is not None else None,
            u_cons_reduced=int(raw["u_cons_reduced"]) if raw.get("u_cons_reduced") is not None else None,
            l_zfc_closure=int(raw["l_zfc_closure"]) if raw.get("l_zfc_closure") is not None else None,
            l_cons_named=int(raw["l_cons_named"]) if raw.get("l_cons_named") is not None else None,
            l_cons_closure=int(raw["l_cons_closure"]) if raw.get("l_cons_closure") is not None else None,
            scc_count=int(raw["scc_count"]) if raw.get("scc_count") is not None else None,
            effective_independent_rows=(
                float(raw["effective_independent_rows"])
                if raw.get("effective_independent_rows") is not None
                else None
            ),
            collapsed_rows=int(raw.get("collapsed_rows", 0)),
            pending_rows=int(raw["pending_rows"]) if raw.get("pending_rows") is not None else None,
            quotient_excluded_rows=int(raw.get("quotient_excluded_rows", 0)),
            backend=str(raw.get("backend", "unknown")),
            semilattice_keep=(
                tuple(str(x) for x in raw["semilattice_keep"])
                if raw.get("semilattice_keep") is not None
                else None
            ),
        )


@dataclass(frozen=True)
class BoundsSnapshot:
    """One dated checkpoint in ``data/bounds-history/snapshots.yaml``."""

    id: str
    date: str
    commit: str
    label: str
    main: ScopeBounds
    all_props: ScopeBounds | None = None
    studies: dict[str, ScopeBounds] = field(default_factory=dict)
    notes: str = ""
    timestamp: str | None = None
    # Only store the extra counts when the scoring set differs from the full
    # catalogue, or changes at this snapshot. Legacy snapshots need neither.
    pending: tuple[str, ...] = ()
    scored: ScopeBounds | None = None
    admitted: tuple[str, ...] = ()
    before_admission: ScopeBounds | None = None
    # The same theory and properties measured without pending rows, at the
    # snapshot that first counts them. ``before_admission`` plays this part
    # if properties are admitted at the same time.
    before_recount: ScopeBounds | None = None
    # Only the named historical expansions predating reviewed admission.
    legacy_change: bool = False

    @property
    def scoring_bounds(self) -> ScopeBounds:
        return self.scored or self.all_props or self.main

    @property
    def effective_timestamp(self) -> str:
        """ISO-8601 UTC timestamp for this snapshot (falls back to ``date`` at 00:00:00Z)."""
        return self.timestamp or f"{self.date}T00:00:00Z"

    def to_dict(self) -> dict[str, Any]:
        out: dict[str, Any] = {
            "id": self.id,
            "date": self.date,
        }
        if self.timestamp:
            out["timestamp"] = self.timestamp
        out["commit"] = self.commit
        out["label"] = self.label
        out["main"] = self.main.to_dict()
        if self.all_props is not None:
            out["all"] = self.all_props.to_dict()
        if self.pending:
            out["pending"] = list(self.pending)
        if self.scored is not None:
            out["scored"] = self.scored.to_dict()
        if self.admitted:
            out["admitted"] = list(self.admitted)
        if self.before_admission is not None:
            out["before_admission"] = self.before_admission.to_dict()
        if self.before_recount is not None:
            out["before_recount"] = self.before_recount.to_dict()
        if self.studies:
            out["studies"] = {sid: sb.to_dict() for sid, sb in sorted(self.studies.items())}
        if self.notes:
            out["notes"] = self.notes
        return out

    @classmethod
    def from_dict(cls, raw: Mapping[str, Any], *, legacy_change: bool = False) -> BoundsSnapshot:
        _parse_iso_date(str(raw["date"]), field_name=f"snapshot {raw.get('id')}.date")
        studies_raw = raw.get("studies") or {}
        ts_raw = raw.get("timestamp")
        return cls(
            id=str(raw["id"]),
            date=str(raw["date"]),
            timestamp=str(ts_raw) if ts_raw else None,
            commit=str(raw.get("commit", "")),
            label=str(raw.get("label", raw["id"])),
            main=ScopeBounds.from_dict(raw["main"]),
            all_props=ScopeBounds.from_dict(raw["all"]) if raw.get("all") else None,
            legacy_change=legacy_change,
            pending=_property_ids(raw.get("pending", []), "pending"),
            scored=ScopeBounds.from_dict(raw["scored"]) if raw.get("scored") else None,
            admitted=_property_ids(raw.get("admitted", []), "admitted"),
            before_admission=(
                ScopeBounds.from_dict(raw["before_admission"]) if raw.get("before_admission") else None
            ),
            before_recount=(
                ScopeBounds.from_dict(raw["before_recount"]) if raw.get("before_recount") else None
            ),
            studies={sid: ScopeBounds.from_dict(sraw) for sid, sraw in studies_raw.items()},
            notes=str(raw.get("notes", "")),
        )


def _property_ids(raw: Any, field: str) -> tuple[str, ...]:
    if (not isinstance(raw, list) or not all(isinstance(p, str) and p.strip() for p in raw)
            or len(set(raw)) != len(raw)):
        raise ValueError(f"{field} must be a list of distinct IDs")
    return tuple(raw)


def scoring_properties(
    c: Content, history: Sequence[BoundsSnapshot], path: Path = DEFAULT_PROPERTIES_REL,
) -> tuple[tuple[str, ...], tuple[str, ...]]:
    """Return the last scoring set and the reviewed additions due at the next capture.

    Check the ordered admission log against the snapshot sequence. Completeness of
    the defining relationships is a review decision. Every cited implication must
    actually connect the property to the reviewed set in the unconditional theory.
    """
    raw = safe_load_yaml(path.read_text(encoding="utf-8"))
    if not isinstance(raw, dict) or set(raw) != {"initial", "admissions"}:
        raise ValueError(f"{path}: expected initial and admissions")
    initial = _property_ids(raw["initial"], "initial")
    entries = raw["admissions"]
    if not initial or not isinstance(entries, list) or not all(isinstance(e, dict) for e in entries):
        raise ValueError(f"{path}: expected a nonempty initial set and a list of admissions")
    additions = _property_ids([e.get("property") for e in entries], "admissions")
    approved = set(initial) | set(additions)
    if set(initial).intersection(additions):
        raise ValueError("cannot readmit an initial scoring property")
    if missing := approved.difference(c.properties):
        raise ValueError(f"missing scoring properties: {sorted(missing)}")
    if uncounted := approved.difference(c.counted_properties):
        raise ValueError(f"scoring properties marked 'counted: false': {sorted(uncounted)}")
    variables = {pid: i for i, pid in enumerate(initial, 1)}
    for pid, entry in zip(additions, entries):
        review = entry.get("review")
        if not isinstance(review, str) or not review.strip():
            raise ValueError(f"{pid}: admission requires a review of the defining implications")
        if not isinstance(entry.get("defined"), bool):
            raise ValueError(f"{pid}: specify whether earlier properties define this one (defined: true/false)")
        residues = []
        ids = _property_ids(entry.get("theorems"), f"{pid}.theorems")
        if not ids:
            raise ValueError(f"{pid}: admission requires at least one Lean implication")
        for tid in ids:
            t = c.theorems.get(tid)
            if (not t or t.kind != "implication" or t.status != "lean" or t.axioms or t.conditions):
                raise ValueError(f"{pid}: {tid} must be an unconditional Lean implication")
            clause = {(p, not v) for p, v in t.hypotheses}
            if t.conclusion:
                clause.add(t.conclusion)
            props = {p for p, _ in clause}
            if (pid not in props or len(props) < 2 or len(props) != len(clause)
                    or not (props - {pid}) <= variables.keys()):
                raise ValueError(f"{pid}: {tid} must link {pid} to earlier scoring properties")
            residues.append([variables[p] if v else -variables[p] for p, v in clause if p != pid])
        if entry["defined"]:
            # Both truth values of pid work on the same old assignment iff
            # every clause is already satisfied by its other literals.
            with Solver(name="g4", bootstrap_with=residues) as solver:
                if solver.solve():
                    raise ValueError(f"{pid}: cited implications do not determine its value")
        variables[pid] = len(variables) + 1

    active = set(initial)
    count = 0
    # Reconstructed history may contain older expansions without projections.
    # They must precede the first measurement of the immutable initial set.
    start = 0
    for i, snap in enumerate(history):
        if snap.legacy_change:
            if (not i or history[i - 1].scoring_bounds.n_props >= snap.scoring_bounds.n_props
                    or snap.scoring_bounds.n_props > len(initial)):
                raise ValueError(f"{snap.id}: invalid legacy change")
            start = i
        elif i:
            _previous_projection(history[i - 1], snap)
    for i, snap in enumerate(history[start:]):
        if snap.admitted != additions[count:count + len(snap.admitted)]:
            raise ValueError(f"{snap.id}: admissions disagree with {path}")
        if snap.before_admission:
            # A defined coordinate adds no choices for any old assignment.
            # Compare raw ZFC counts before any heuristic reductions.
            new_entries = entries[count:count + len(snap.admitted)]
            splits = sum(not e["defined"] for e in new_entries)
            old = snap.before_admission.u_zfc
            if not old <= snap.scoring_bounds.u_zfc <= old * 2**splits:
                raise ValueError(f"{snap.id}: profile count inconsistent with admission")
        count += len(snap.admitted)
        active.update(snap.admitted)
        if (snap.all_props is None or snap.scoring_bounds.n_props != len(active)
                or active.intersection(snap.pending)
                or snap.all_props.n_props != len(active) + len(snap.pending)
                or bool(snap.pending) != (snap.scored is not None)):
            raise ValueError(f"{snap.id}: inconsistent scoring property set or missing projection")
        if not i and (snap.admitted or snap.before_admission):
            raise ValueError("initial snapshot cannot admit properties")
    return tuple(sorted(active)), additions[count:]


def load_bounds_history(path: Path | str) -> list[BoundsSnapshot]:
    """Load ordered bounds snapshots from ``data/bounds-history/snapshots.yaml``."""
    p = Path(path)
    if not p.exists():
        return []
    raw = safe_load_yaml(p.read_text(encoding="utf-8"))
    if not raw:
        return []
    snaps_raw = raw.get("snapshots", []) if isinstance(raw, dict) else raw
    legacy = set(_property_ids(raw.get("legacy_changes", []), "legacy_changes")) if isinstance(raw, dict) else set()
    if not legacy.issubset(str(item["id"]) for item in snaps_raw):
        raise ValueError("unknown legacy change in bounds history")
    return [BoundsSnapshot.from_dict(item, legacy_change=item["id"] in legacy) for item in snaps_raw]


def award_history(
    history: Sequence[BoundsSnapshot], original: Sequence[BoundsSnapshot], head: str
) -> Sequence[BoundsSnapshot]:
    """The measurements that decide an award ending at ``head``.

    Recomputing the history without the retired properties must not change what work done before
    then earned, so intervals that end in the original record are always judged by it.
    """
    return original if any(s.id == head for s in original) else history


def save_bounds_history(snapshots: Sequence[BoundsSnapshot], path: Path | str) -> None:
    """Write bounds snapshots cleanly to YAML."""
    p = Path(path)
    p.parent.mkdir(parents=True, exist_ok=True)
    payload: dict[str, Any] = {
        "schema_version": 2,
        "points_per_bit": POINTS_PER_BIT,
    }
    if legacy := [s.id for s in snapshots if s.legacy_change]:
        payload["legacy_changes"] = legacy
    payload["snapshots"] = [s.to_dict() for s in snapshots]
    p.write_text(
        yaml.safe_dump(payload, sort_keys=False, allow_unicode=True, width=100),
        encoding="utf-8",
    )


@dataclass(frozen=True)
class PendingCount:
    """What it takes to count the pending rows of a scope once its lower bounds are known.

    ``None`` stands for a search that found no cube of pending rows.
    """

    #: Rows outside every cube of pending rows, in ZFC and in some context.
    outside_zfc: int
    outside_cons: int
    #: Witnessed rows known to lie outside every cube.
    witnessed_outside: int

    def subtract(self, plain: ScopeBounds) -> ScopeBounds:
        """Take the unwitnessed rows resolved pending T0 rows off both upper bounds.

        A witnessed row counts in the lower bound, so it must stay in the upper one. Of the
        ``L`` witnessed rows, ``witnessed_outside`` are known not to be resolved this way. The
        others might be, and are left in place. The difference is negligible when ``L`` is far
        below ``U``.
        """
        def settled(upper: int, outside: int, lower: int) -> int:
            return max(0, upper - outside - max(0, lower - self.witnessed_outside))

        pending = settled(plain.u_zfc, self.outside_zfc, plain.l_zfc_eff)
        # The consistent rows are a subset, so nothing pending in ZFC means nothing here.
        pending_cons = pending and settled(plain.u_cons, self.outside_cons, plain.l_cons_eff)
        return replace(
            plain, pending_rows=pending, collapsed_rows=pending,
            u_zfc_reduced=plain.u_zfc - pending, u_cons_reduced=plain.u_cons - pending_cons,
        )


def count_pending(th: TheoryCNF, eng: OperatorEngine, props: tuple[str, ...],
                  witnessed: Iterable[int] = ()) -> PendingCount | None:
    """Search for cubes of pending rows, and count what they leave.

    Rows that the transfer theorems exclude outright are not pending, and stay in the bounds.
    At this scale the search finds only an arbitrary sample of them, which would make the
    bounds drift between snapshots without any new theorem. The few that share a cube with
    pending rows are counted with them, since they are resolved too.
    """
    cubes = pending_cubes(eng, props)
    if not cubes.pending:
        return None
    proj = None if len(props) == th.nvars else props
    # A row lies in a cube if it agrees with the cube on the properties that the cube settles.
    bit = {th.var[p]: 1 << i for i, p in enumerate(props)}
    settled = {(sum(bit[abs(lit)] for lit in cl), sum(bit[-lit] for lit in cl if lit < 0))
               for cl in cubes.pending}
    return PendingCount(
        outside_zfc=th.count_zfc(proj, extra_clauses=cubes.pending)[0],
        outside_cons=th.count_all_conditional_union(proj, extra_clauses=cubes.pending)[0],
        witnessed_outside=sum(
            all(row & mask != values for mask, values in settled) for row in witnessed
        ),
    )


def _with_pending(plain: ScopeBounds, count: PendingCount | None) -> ScopeBounds:
    return count.subtract(plain) if count else replace(plain, pending_rows=0)


def _sum_part_names() -> tuple[str, ...]:
    from .finite_sums import SUM_PARTS

    return SUM_PARTS


class SnapshotMeasurement:
    """The measurements behind one snapshot, in parts that can run on different machines.

    :meth:`part_names` lists the parts, :meth:`measure_part` gives each as JSON data, and
    :meth:`load_parts` accepts all of them in place of measuring. The theory and the operator
    engine are only built when something is measured.
    """

    def __init__(self, c: Content, *, previous: BoundsSnapshot | None = None,
                 tracked: Sequence[str] | None = None, admit: Sequence[str] = (),
                 include_all: bool = True, include_closure: bool = True,
                 include_studies: bool = True, closure_cap: int = 300_000) -> None:
        # Uncounted properties stay in the theory and are projected away from every count.
        all_ids = tuple(sorted(c.counted_properties))
        old = tuple(sorted(tracked)) if tracked is not None else all_ids
        active = tuple(sorted((*old, *admit)))
        self.pending = tuple(sorted(set(all_ids).difference(active)))
        if len(set(active)) != len(active) or not set(active) <= set(all_ids):
            raise ValueError("expected distinct known scoring properties")
        if include_all and previous and previous.scoring_bounds.n_props != len(old):
            raise ValueError("tracked properties must match the preceding scoring set")
        if admit and previous is None:
            raise ValueError("admission requires a preceding snapshot")
        if not include_all and (self.pending or admit):
            raise ValueError("scoring projections require an all-property snapshot")
        self.content = c
        self.all_ids = all_ids
        self.main_props = tuple(p for p in all_ids if c.properties[p].main)
        self.include_closure = include_closure
        self.include_studies = include_studies
        self.closure_cap = closure_cap
        #: Whether this is the first snapshot to count pending rows (``before_recount``).
        self.recounted = (include_all and previous is not None
                          and previous.scoring_bounds.pending_rows is None)
        self.scopes: dict[str, tuple[str, ...]] = {}
        #: Projections of the sums to try besides the full one of each scope.
        self.keep_sets: dict[str, list[tuple[str, ...]]] = {}
        self._parts: dict[str, Any] | None = None
        self._plain: dict[str, ScopeBounds] = {}
        self._engine: OperatorEngine | None = None
        if include_all:
            prior = previous.scoring_bounds.semilattice_keep if previous else None
            keeps = [prior] if prior is not None else []
            if admit:
                self.scopes["before"], self.keep_sets["before"] = old, keeps
            if self.pending:
                # The winner on the old set is one of these. Naming both leaves the parts independent.
                self.scopes["scored"] = active
                self.keep_sets["scored"] = [*keeps, old] if admit else keeps
            keep = previous.all_props.semilattice_keep if previous and previous.all_props else None
            self.scopes["all"], self.keep_sets["all"] = all_ids, [keep] if keep is not None else []

    def __enter__(self) -> SnapshotMeasurement:
        return self

    def __exit__(self, *exc: object) -> None:
        if self._engine is not None:
            self._engine.__exit__(*exc)
            self._engine = None

    @cached_property
    def theory(self) -> TheoryCNF:
        from .profile_clauses import irredundant_prefix

        th = extract_theory_cnf(self.content)
        # An equivalent small CNF is much cheaper for repeated model counts.
        return replace(th, zfc_clauses=irredundant_prefix(th.zfc_clauses))

    @cached_property
    def rows(self) -> SpaceRowCache:
        return precompute_space_rows(self.content)

    @property
    def engine(self) -> OperatorEngine:
        if self._engine is None:
            self._engine = OperatorEngine(self.content, self.theory).__enter__()
        return self._engine

    @property
    def backend(self) -> str:
        return "pyganak" if has_pyganak() else "modelcount"

    # -- parts ---------------------------------------------------------------------------

    def part_names(self) -> list[str]:
        names = ["main", *(["studies"] if self.include_studies else [])]
        for scope in self.scopes:
            names.append(f"{scope}-counts")
            if self._counts_pending(scope):
                names.append(f"{scope}-pending")
            if self.include_closure:
                names += [f"{scope}-sums-{part}" for part in _sum_part_names()]
        return names

    def _counts_pending(self, scope: str) -> bool:
        # The old set is measured by the previous method.
        return not (scope == "before" and self.recounted)

    def measure_part(self, name: str) -> Any:
        """Measure one part, as data for JSON."""
        if name not in self.part_names():
            raise ValueError(f"unknown snapshot part {name!r}: expected one of {self.part_names()}")
        if name == "main":
            return asdict(self._measure_main())
        if name == "studies":
            return {sid: asdict(self._measure_study(sid)) for sid in self._study_ids()}
        scope, kind, *rest = name.split("-", 2)
        if kind == "counts":
            props = self.scopes[scope]
            subset = tuple(p for p in self.main_props if p in props)
            # A witness count for a larger main set need not survive projection.
            own = None if subset == self.main_props else self._measure_bounds(subset, main=True)[0]
            return {"bounds": asdict(self._measure_bounds(props)[0]), "main": own and asdict(own)}
        if kind == "pending":
            # The operator closure is enumerated on the main properties only, so these scopes
            # have no list of witnessed rows.
            count = count_pending(self.theory, self.engine, self.scopes[scope])
            return count and asdict(count)
        if not has_pyganak():
            raise ValueError("counting sums for a snapshot requires pyganak")
        layout, counts = self._sums(scope, part=rest[0])
        return {"layout": layout and layout.to_json(), "counts": counts}

    def load_parts(self, parts: Mapping[str, Any]) -> None:
        """Use these results of :meth:`measure_part`, which must be complete."""
        if set(parts) != set(self.part_names()):
            raise ValueError(f"expected exactly the snapshot parts {self.part_names()}, got {sorted(parts)}")
        self._parts = dict(parts)

    # -- results -------------------------------------------------------------------------

    @cached_property
    def main(self) -> ScopeBounds:
        if self._parts is not None:
            return ScopeBounds.from_dict(self._parts["main"])
        return self._measure_main()

    def studies(self) -> dict[str, ScopeBounds]:
        if not self.include_studies:
            return {}
        if self._parts is not None:
            return {sid: ScopeBounds.from_dict(raw) for sid, raw in self._parts["studies"].items()}
        return {sid: self._measure_study(sid) for sid in self._study_ids()}

    def scope(self, name: str) -> ScopeBounds | None:
        """All bounds on one of the larger scopes, or None if the snapshot does not need it."""
        plain = self.plain_scope(name)
        if plain is None or not self._counts_pending(name):
            return plain
        raw = self._parts[f"{name}-pending"] if self._parts is not None else self.measure_part(f"{name}-pending")
        return _with_pending(plain, PendingCount(**raw) if raw else None)

    def before_recount(self) -> ScopeBounds | None:
        """The scoring set by the method used before pending rows were counted."""
        if not self.recounted or "before" in self.scopes:
            return None
        return self.plain_scope("scored" if "scored" in self.scopes else "all")

    def plain_scope(self, name: str) -> ScopeBounds | None:
        """The bounds on a scope without regard to pending rows."""
        if name in self.scopes and name not in self._plain:
            self._plain[name] = self._combine_scope(name)
        return self._plain.get(name)

    def _combine_scope(self, name: str) -> ScopeBounds:
        raw = self._parts[f"{name}-counts"] if self._parts is not None else self.measure_part(f"{name}-counts")
        bounds = ScopeBounds.from_dict(raw["bounds"])
        lower = ScopeBounds.from_dict(raw["main"]) if raw["main"] else self.main
        closure = max(bounds.l_zfc_named, lower.l_zfc_eff, bounds.l_zfc_closure or 0)
        cond = bounds.l_cons_closure
        keep = None
        if (sums := self._sum_count(name)) is not None:
            count, info = sums
            closure = max(closure, count)
            keep = tuple(info.get("best_keep", ()))
        if cond is not None:
            cond = max(cond, closure)
        if sums is not None and (semi_cons := info.get("conditional_count", 0)):
            cond = max(cond or 0, semi_cons)
        return replace(bounds, l_zfc_closure=closure, l_cons_closure=cond, semilattice_keep=keep)

    def _sum_count(self, scope: str) -> tuple[int, dict[str, Any]] | None:
        from .finite_sums import SumLayout, combine_sums

        if not self.include_closure:
            return None
        if self._parts is None:
            return self._sums(scope) if has_pyganak() else None
        results = [self._parts[f"{scope}-sums-{part}"] for part in _sum_part_names()]
        layout = results[0]["layout"]
        if any(r["layout"] != layout for r in results):
            raise ValueError(f"the parts of the {scope} sums were measured on different inputs")
        counts = {name: n for r in results for name, n in r["counts"].items()}
        return combine_sums(layout and SumLayout.from_json(layout), counts)

    # -- measurements --------------------------------------------------------------------

    def _sums(self, scope: str, part: str | None = None) -> tuple[Any, dict[str, Any]]:
        return exact_sum_semilattice_count(
            self.engine, self.scopes[scope], self.rows, zfc_only=True, include_conditional=True,
            extra_keep_sets=self.keep_sets[scope], part=part,
        )

    def _measure_bounds(self, props: tuple[str, ...], *, main: bool = False) -> tuple[ScopeBounds, Iterable[int]]:
        """The bounds and the rows of the operator closure, if ``main`` asks for it.

        Leaves out the sums, the comparison with the main properties and the pending rows.
        """
        # Always use the full theory and all space facts. Project the counts,
        # including conditional contexts and witness families.
        rep = assess_global_bounds(
            self.content, props, scope=f"{'main' if main else 'all'}-{len(props)}",
            theory=self.theory, engine=self.engine, space_rows=self.rows,
            run_symbolic_reductions=False, count_strata=False,
            run_unary_and_sum_closure=main and self.include_closure,
            run_profile_families=self.include_closure, closure_cap=self.closure_cap,
        )
        plain = ScopeBounds(
            n_props=rep.n_props, u_zfc=rep.u_zfc, u_zfc_reduced=rep.u_zfc,
            u_cons=rep.u_cons, u_cons_reduced=rep.u_cons,
            l_zfc_named=max(rep.l_named_complete_zfc, rep.l_named_distinct_zfc),
            l_zfc_closure=rep.l_closure_zfc,
            l_cons_named=max(rep.l_named_complete_cons, rep.l_named_distinct_cons),
            l_cons_closure=rep.closure_lower_cons(rep.l_closure_zfc or 0),
            backend=rep.backend,
        )
        return plain, rep.closure_rows

    def _measure_main(self) -> ScopeBounds:
        plain, witnessed = self._measure_bounds(self.main_props, main=True)
        return _with_pending(plain, count_pending(self.theory, self.engine, self.main_props, witnessed))

    def _study_ids(self) -> list[str]:
        """The published studies.

        A draft can still have far more candidates than STUDY_ROW_CAP, and its profile DAG would
        dominate the snapshot. It is tracked once published.
        """
        return [sid for sid, s in sorted(self.content.slices.items()) if not s.in_progress]

    def _measure_study(self, sid: str) -> ScopeBounds:
        s = self.content.slices[sid]
        dag_rep = build_profile_dag(
            self.content,
            s.properties,
            s.ambient,
            label=f"slice:{sid}",
            theory=self.theory,
            engine=self.engine,
            space_rows=self.rows,
            max_rows=STUDY_ROW_CAP,
            binary_section_ops=("sum",),
            max_section_spaces=10,
        )
        # Only unwitnessed rows leave the upper bounds. The witnessed ones are
        # still counted below.
        u_red = dag_rep.u_zfc - len(dag_rep.pending) - len(dag_rep.excluded)
        u_cons_s_red = dag_rep.u_cons - dag_rep.settled_cons
        # Account for provably pairwise-distinct partial-profile spaces in the study
        # (e.g. biconnected-polish-spaces where several ZFC spaces have partial profiles).
        # When complete rows are enumerated, seed with all complete witnessed rows so
        # extra partial spaces are only added if provably incompatible with every one.
        # A study whose U exceeds STUDY_ROW_CAP gets a truncated profile DAG. That case
        # is scored by the fallback below (no seeding with complete rows, no meta-DAG
        # reduction), which undercounts L; it is reported with a warning rather than
        # silently, and `test_study_row_cap_exceeds_every_study_upper_bound` keeps every
        # current study below the cap.
        if not dag_rep.truncated:
            all_enum, enum_truncated = self.theory.enumerate_models(
                s.properties, s.ambient, limit=STUDY_ROW_CAP
            )
            if enum_truncated:
                # Cannot happen when the DAG (same rows, same cap) was not truncated.
                raise RuntimeError(
                    f"study {sid}: enumeration of candidate rows truncated at "
                    f"STUDY_ROW_CAP={STUDY_ROW_CAP} although its profile DAG was not"
                )
            unres_set = set(dag_rep.unresolved_zfc_rows)
            comp_zfc_bits = [b for b in all_enum if b not in unres_set]
        else:
            warnings.warn(
                f"study {sid}: more than STUDY_ROW_CAP={STUDY_ROW_CAP} candidate rows; "
                "its bounds use the truncated fallback and undercount L",
                stacklevel=2,
            )
            comp_zfc_bits = []
        l_zfc_named_p, l_zfc_total_p, _l_cons_named_p, l_cons_total_p = (
            count_study_distinct_profiles(
                s.properties,
                s.ambient,
                self.rows,
                complete_zfc_bits=comp_zfc_bits,
                complete_cons_bits=comp_zfc_bits,
            )
        )
        l_zfc_named_eff = max(dag_rep.witnessed_zfc_named, l_zfc_named_p)
        l_zfc_clos_eff = max(dag_rep.witnessed_zfc_closure, l_zfc_total_p)
        l_cons_clos_eff = max(
            dag_rep.witnessed_zfc_closure + dag_rep.witnessed_cons_extra,
            l_cons_total_p,
            l_zfc_clos_eff,
        )
        extra_partial = max(0, l_zfc_clos_eff - dag_rep.witnessed_zfc_closure)
        adj_scc = (
            max(0, dag_rep.scc_count - extra_partial)
            if not dag_rep.truncated
            else None
        )
        adj_eff_ind = (
            max(0.0, dag_rep.effective_independent_rows - extra_partial)
            if (not dag_rep.truncated and dag_rep.effective_independent_rows is not None)
            else None
        )
        return ScopeBounds(
            n_props=len(s.properties),
            u_zfc=dag_rep.u_zfc,
            u_zfc_reduced=u_red,
            u_cons=dag_rep.u_cons,
            u_cons_reduced=u_cons_s_red,
            l_zfc_named=l_zfc_named_eff,
            l_zfc_closure=l_zfc_clos_eff,
            l_cons_closure=l_cons_clos_eff,
            scc_count=adj_scc,
            effective_independent_rows=adj_eff_ind,
            collapsed_rows=(
                dag_rep.scc_collapsed_rows
                if not dag_rep.truncated
                else max(0, dag_rep.u_zfc - u_red)
            ),
            pending_rows=len(dag_rep.pending),
            quotient_excluded_rows=len(dag_rep.excluded),
            backend=dag_rep.meta_backend if not dag_rep.truncated else self.backend,
        )


def capture_bounds_snapshot(
    c: Content,
    *,
    snapshot_id: str,
    date: str,
    commit: str,
    label: str,
    timestamp: str | None = None,
    include_all: bool = True,
    include_closure: bool = True,
    include_studies: bool = True,
    closure_cap: int = 300_000,
    notes: str = "",
    previous: BoundsSnapshot | None = None,
    tracked: Sequence[str] | None = None,
    admit: Sequence[str] = (),
    parts: Mapping[str, Any] | None = None,
) -> BoundsSnapshot:
    """Compute a live, Lean-verified bounds snapshot directly from ``content/``.

    ``previous`` (normally the latest recorded snapshot) supplies the property set kept by
    its sum-semilattice lower bound. Retry this projection alongside the full one.
    Adaptive branching may change as new values become available.

    ``parts`` supplies every part of the measurement (:class:`SnapshotMeasurement`), made
    beforehand from the same content and history.
    """
    _parse_iso_date(date, field_name="snapshot.date")
    with SnapshotMeasurement(
        c, previous=previous, tracked=tracked, admit=admit, include_all=include_all,
        include_closure=include_closure, include_studies=include_studies, closure_cap=closure_cap,
    ) as measured:
        if parts is not None:
            measured.load_parts(parts)
        return BoundsSnapshot(
            id=snapshot_id,
            date=date,
            timestamp=timestamp,
            commit=commit,
            label=label,
            main=measured.main,
            all_props=measured.scope("all"),
            pending=measured.pending,
            scored=measured.scope("scored"),
            admitted=tuple(admit),
            before_admission=measured.scope("before"),
            before_recount=measured.before_recount(),
            studies=measured.studies(),
            notes=notes,
        )


# ---------------------------------------------------------------------------
# 2. Telescoping logarithmic scoring
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class ScoreDeltaReport:
    """The record at the base, the measured head and the credited progress."""

    eval_date: str
    points_per_bit: int
    base_remaining_bits: float
    head_remaining_bits: float
    effective_delta_bits: float
    added_properties_excluded: tuple[str, ...] = ()
    pending: tuple[str, ...] = ()

    @property
    def points(self) -> int:
        return math.floor(self.effective_delta_bits * self.points_per_bit + 1e-12)

    @property
    def delta_bits_mature(self) -> float:
        """The original ledger field now holds the entire gain."""
        return self.effective_delta_bits

    def to_dict(self) -> dict[str, Any]:
        return {
            "eval_date": self.eval_date,
            "points_per_bit": self.points_per_bit,
            "base_remaining_bits": round(self.base_remaining_bits, 6),
            "head_remaining_bits": round(self.head_remaining_bits, 6),
            "delta_bits_mature": round(self.delta_bits_mature, 6),
            "delta_bits_cooldown": 0.0,
            "effective_delta_bits": round(self.effective_delta_bits, 6),
            "points": self.points,
            "added_properties_excluded": list(self.added_properties_excluded),
            "pending": list(self.pending),
        }


def score_bounds_delta(
    base_old: ScopeBounds,
    head_old: ScopeBounds,
    *,
    eval_date: str,
    added_properties: Sequence[str] = (),
    points_per_bit: int = POINTS_PER_BIT_MAIN,
) -> ScoreDeltaReport:
    """Compare two measurements already projected onto the same properties."""
    _parse_iso_date(eval_date, field_name="eval_date")
    if base_old.n_props != head_old.n_props:
        raise ValueError("both bounds must use the same property set")
    return ScoreDeltaReport(
        eval_date, points_per_bit, base_old.remaining_bits, head_old.remaining_bits,
        max(0.0, base_old.remaining_bits - head_old.remaining_bits),
        tuple(sorted(added_properties)),
    )


def _previous_projection(previous: BoundsSnapshot, head: BoundsSnapshot) -> ScopeBounds:
    """Head theory on the scoring set and by the method in force immediately before this step."""
    old = previous.scoring_bounds
    new = head.scoring_bounds
    if (head.legacy_change or new.n_props != old.n_props + len(head.admitted)
            or bool(head.admitted) != (head.before_admission is not None)
            or (head.before_admission and head.before_admission.n_props != old.n_props)):
        raise ValueError(
            f"snapshot {head.id!r} changes the tracked property set without a matching "
            "admission and projection onto the previous set"
        )
    before = head.before_admission or head.before_recount
    recounted = (old.pending_rows is None) != (new.pending_rows is None)
    if ((head.before_recount is not None) != (recounted and not head.admitted)
            or (recounted and (new.pending_rows is None or before.pending_rows is not None))
            or (before is not None and not recounted
                and (before.pending_rows is None) != (old.pending_rows is None))
            or (head.before_recount and head.before_recount.n_props != old.n_props)):
        raise ValueError(
            f"snapshot {head.id!r} changes how pending rows are counted without a matching "
            "measurement by the previous method"
        )
    return before or new


def score_award_interval(
    history: Sequence[BoundsSnapshot],
    base_id: str,
    head_id: str,
    *,
    scope: str = "all",
    eval_date: str | None = None,
    points_per_bit: int = POINTS_PER_BIT,
) -> ScoreDeltaReport:
    """Sum improvements to the record, rounding once for the whole interval.

    An admission or a change of method has two simultaneous measurements. Pay the
    improvement on the previous set by the previous method. Transfer any shortfall from the record to the expanded set so
    that restoring lost progress cannot pay again, even across an admission.
    """
    order = {s.id: i for i, s in enumerate(history)}
    if len(order) != len(history):
        raise ValueError("duplicate snapshot IDs")
    if base_id not in order or head_id not in order:
        raise ValueError(f"unknown snapshot: {base_id if base_id not in order else head_id!r}")
    bi, hi = order[base_id], order[head_id]
    if bi >= hi:
        raise ValueError(f"base snapshot {base_id!r} must come before head snapshot {head_id!r}")
    date = eval_date or history[hi].date
    _parse_iso_date(date, field_name="eval_date")

    if scope != "all":
        # Diagnostic comparisons only. These scopes have no admission history.
        def bounds(snap: BoundsSnapshot) -> ScopeBounds:
            if scope == "main":
                return snap.main
            if scope not in snap.studies:
                raise ValueError(f"snapshot {snap.id!r} has no scope {scope!r}")
            return snap.studies[scope]

        base = bounds(history[bi])
        if any(bounds(s).n_props != base.n_props for s in history[bi:hi + 1]):
            raise ValueError(f"change of property count in scope {scope!r}")
        if any((bounds(s).pending_rows is None) != (base.pending_rows is None) for s in history[bi:hi + 1]):
            raise ValueError(f"change in the counting of pending rows in scope {scope!r}")
        record = base
        for s in reversed(history[:bi]):
            if ((scope != "main" and scope not in s.studies) or bounds(s).n_props != base.n_props
                    or (bounds(s).pending_rows is None) != (base.pending_rows is None)):
                break
            if bounds(s).remaining_bits < record.remaining_bits:
                record = bounds(s)
        return score_bounds_delta(record, bounds(history[hi]), eval_date=date, points_per_bit=points_per_bit)

    start = bi
    while start and not history[start].legacy_change:
        start -= 1
    base_best = best = history[start].scoring_bounds.remaining_bits
    gains = []
    additions = []
    for i in range(start + 1, hi + 1):
        snap = history[i]
        if i == bi + 1:
            base_best = best
        measured = _previous_projection(history[i - 1], snap).remaining_bits
        if i > bi:
            gains.append(max(0.0, best - measured))
            additions.extend(snap.admitted)
        best = min(best, measured)
        if snap.admitted or snap.before_recount:
            best = max(0.0, snap.scoring_bounds.remaining_bits - (measured - best))
    return ScoreDeltaReport(
        date, points_per_bit, base_best, history[hi].scoring_bounds.remaining_bits,
        math.fsum(gains), tuple(additions), history[hi].pending,
    )


def award_intervals_overlap(a: tuple[int, int], b: tuple[int, int]) -> bool:
    """True when two ``(base_index, head_index)`` award intervals share a step of history."""
    return a[0] < b[1] and b[0] < a[1]


# ---------------------------------------------------------------------------
# 3. Curated Obstruction Bounties (data/bounties/<ID>.yaml)
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class BountyClaim:
    """One verified claim against a curated obstruction bounty."""

    contributor: str
    date: str
    resolution: str
    points: int
    lean_declaration: str
    github: str | None = None
    agent: str | None = None
    model: str | None = None
    side: str | None = None
    forcing_declaration: str | None = None
    notes: str = ""

    @property
    def is_half(self) -> bool:
        return self.resolution in ("consistent", "consistent_not") or self.side in (
            "consistent",
            "consistent_not",
        )


@dataclass(frozen=True)
class ObstructionBounty:
    """An obstruction bounty targeting a minimal blocking property tuple.

    May be either a standalone curated bounty (``data/bounties/TBE-BNT-*.yaml``)
    or a catalogue-linked bounty hydrated live from ``catalogue.json`` via
    ``data/bounties/catalogue-bounties.yaml`` (``catalogue_problem_id`` set).
    """

    id: str
    title: str
    status: str
    literals: tuple[str, ...]
    points: int
    created_date: str
    rationale: str
    study: str | None = None
    priority_study: bool = False
    blocked_rows_at_creation: int | None = None
    related_open_problems: tuple[str, ...] = ()
    claims: tuple[BountyClaim, ...] = ()
    #: When linked 1-to-1 to an open problem in ``catalogue.json``, holds its ``TBE-OP-*`` id.
    catalogue_problem_id: str | None = None
    tier: str | None = None
    multiplier: int = 1
    base_points: int | None = None
    in_main: bool = False
    page_path: str | None = None
    bounty_since: str | None = None

    @property
    def is_standalone(self) -> bool:
        return self.catalogue_problem_id is None

    @property
    def paid_points(self) -> int:
        return sum(cl.points for cl in self.claims)

    @property
    def remaining_points(self) -> int:
        if self.status in ("claimed", "retired"):
            return 0
        return max(0, self.points - self.paid_points)

    @property
    def property_ids(self) -> tuple[str, ...]:
        return tuple(lit[1:] if lit.startswith("~") else lit for lit in self.literals)


def parse_bounty(raw: Any, *, source: str, expected_id: str) -> ObstructionBounty:
    if not isinstance(raw, dict):
        raise ValueError(f"{source}: expected YAML mapping")
    extra = set(raw) - BOUNTY_KEYS
    if extra:
        raise ValueError(f"{source}: unknown keys {sorted(extra)}")
    bid = str(raw.get("id", ""))
    if bid != expected_id or not _BOUNTY_ID_RE.match(bid):
        raise ValueError(f"{source}: id {bid!r} must match filename {expected_id!r} (TBE-OP-NNNN)")
    status = str(raw.get("status", ""))
    if status not in BOUNTY_STATUSES:
        raise ValueError(f"{source}: status must be one of {sorted(BOUNTY_STATUSES)}, got {status!r}")
    title = str(raw.get("title", "")).strip()
    if not title:
        raise ValueError(f"{source}: title must be non-empty")
    lits = raw.get("literals")
    if not isinstance(lits, list) or not lits or not all(isinstance(x, str) and x.strip() for x in lits):
        raise ValueError(f"{source}: literals must be a non-empty list of property literals")
    points = raw.get("points")
    if not isinstance(points, int) or isinstance(points, bool) or points <= 0:
        raise ValueError(f"{source}: points must be a positive integer")
    created_date = str(raw.get("created_date", ""))
    _parse_iso_date(created_date, field_name=f"{source}.created_date")
    rationale = str(raw.get("rationale", "")).strip()
    if not rationale:
        raise ValueError(f"{source}: rationale must be non-empty")
    study = raw.get("study")
    if study is not None and not isinstance(study, str):
        raise ValueError(f"{source}: study must be a string")
    priority_study = bool(raw.get("priority_study", False))
    blocked = raw.get("blocked_rows_at_creation")
    if blocked is not None and (not isinstance(blocked, int) or isinstance(blocked, bool) or blocked < 0):
        raise ValueError(f"{source}: blocked_rows_at_creation must be a non-negative integer")
    rel_ops = raw.get("related_open_problems") or []
    if not isinstance(rel_ops, list) or not all(isinstance(x, str) for x in rel_ops):
        raise ValueError(f"{source}: related_open_problems must be a list of strings")

    claims_out: list[BountyClaim] = []
    for idx, craw in enumerate(raw.get("claims") or []):
        if not isinstance(craw, dict):
            raise ValueError(f"{source}: claim #{idx} must be a mapping")
        cextra = set(craw) - BOUNTY_CLAIM_KEYS
        if cextra:
            raise ValueError(f"{source}: claim #{idx} unknown keys {sorted(cextra)}")
        c_pts = craw.get("points")
        if not isinstance(c_pts, int) or isinstance(c_pts, bool) or c_pts < 0:
            raise ValueError(f"{source}: claim #{idx} points must be a non-negative integer")
        c_res = str(craw.get("resolution", ""))
        if c_res not in BOUNTY_CLAIM_RESOLUTIONS:
            raise ValueError(f"{source}: claim #{idx} invalid resolution {c_res!r}")
        c_date = str(craw.get("date", ""))
        _parse_iso_date(c_date, field_name=f"{source}.claims[{idx}].date")
        c_contrib = str(craw.get("contributor", "")).strip()
        if not c_contrib:
            raise ValueError(f"{source}: claim #{idx} missing contributor")
        c_decl = str(craw.get("lean_declaration", "")).strip()
        if not c_decl:
            raise ValueError(f"{source}: claim #{idx} missing lean_declaration")
        claims_out.append(
            BountyClaim(
                contributor=c_contrib,
                date=c_date,
                resolution=c_res,
                points=c_pts,
                lean_declaration=c_decl,
                github=str(craw["github"]) if craw.get("github") else None,
                agent=str(craw["agent"]) if craw.get("agent") else None,
                model=str(craw["model"]) if craw.get("model") else None,
                side=str(craw["side"]) if craw.get("side") else None,
                forcing_declaration=(
                    str(craw["forcing_declaration"]) if craw.get("forcing_declaration") else None
                ),
                notes=str(craw.get("notes", "")),
            )
        )

    bounty = ObstructionBounty(
        id=bid,
        title=title,
        status=status,
        literals=tuple(lits),
        points=points,
        created_date=created_date,
        rationale=rationale,
        study=study,
        priority_study=priority_study,
        blocked_rows_at_creation=blocked,
        related_open_problems=tuple(rel_ops),
        claims=tuple(claims_out),
    )
    if bounty.paid_points > bounty.points:
        raise ValueError(f"{source}: paid claim points ({bounty.paid_points}) exceed bounty points ({bounty.points})")
    if bounty.status == "open" and bounty.claims:
        raise ValueError(f"{source}: open bounty cannot have claims (use half_claimed or claimed)")
    if bounty.status in ("half_claimed", "claimed") and not bounty.claims:
        raise ValueError(f"{source}: status={bounty.status!r} requires at least one claim")
    return bounty


def load_bounties(path: Path | str | None) -> list[ObstructionBounty]:
    """Load standalone curated obstruction bounties from ``data/bounties/TBE-BNT-*.yaml``."""
    if path is None:
        return []
    p = Path(path)
    if not p.exists():
        return []
    out: list[ObstructionBounty] = []
    for f in sorted(p.glob("*.yaml")):
        if f.name == DEFAULT_CATALOGUE_BOUNTIES_REL.name:
            continue
        raw = safe_load_yaml(f.read_text(encoding="utf-8"))
        out.append(parse_bounty(raw, source=str(f), expected_id=f.stem))
    return out


@dataclass(frozen=True)
class CatalogueBountyEntry:
    """Compact index entry linking an exact-shape ``TBE-OP-*`` problem to its property tuple."""

    problem_id: str
    literals: tuple[str, ...]
    universal: bool
    study: str | None
    in_main: bool
    priority_study: bool
    multiplier: int

    def to_dict(self) -> dict[str, Any]:
        out: dict[str, Any] = {
            "id": self.problem_id,
            "literals": list(self.literals),
            "universal": self.universal,
            "in_main": self.in_main,
            "priority": self.priority_study,
            "multiplier": self.multiplier,
        }
        if self.study is not None:
            out["study"] = self.study
        return out

    @classmethod
    def from_dict(cls, raw: Mapping[str, Any]) -> CatalogueBountyEntry:
        return cls(
            problem_id=str(raw["id"]),
            literals=tuple(str(x) for x in raw["literals"]),
            universal=bool(raw.get("universal", False)),
            study=str(raw["study"]) if raw.get("study") else None,
            in_main=bool(raw.get("in_main", False)),
            priority_study=bool(raw.get("priority", False)),
            multiplier=int(raw.get("multiplier", 1)),
        )


def load_catalogue_bounties(
    path: Path | str | None,
) -> tuple[str | None, list[CatalogueBountyEntry]]:
    """Load ``(bounty_since, entries)`` from ``data/bounties/catalogue-bounties.yaml``."""
    if path is None:
        return None, []
    p = Path(path)
    if not p.exists():
        return None, []
    raw = safe_load_yaml(p.read_text(encoding="utf-8"))
    if not raw or not isinstance(raw, dict):
        return None, []
    since = str(raw["bounty_since"]) if raw.get("bounty_since") else None
    if since is not None:
        _parse_iso_date(since, field_name="catalogue-bounties.bounty_since")
    entries = [CatalogueBountyEntry.from_dict(x) for x in raw.get("bounties") or []]
    return since, entries


def save_catalogue_bounties(
    entries: Sequence[CatalogueBountyEntry],
    path: Path | str,
    *,
    bounty_since: str,
) -> None:
    """Write ``data/bounties/catalogue-bounties.yaml``."""
    _parse_iso_date(bounty_since, field_name="bounty_since")
    p = Path(path)
    p.parent.mkdir(parents=True, exist_ok=True)
    payload = {
        "schema_version": 1,
        "bounty_since": bounty_since,
        "count": len(entries),
        "bounties": [e.to_dict() for e in entries],
    }
    p.write_text(
        yaml.safe_dump(payload, sort_keys=False, allow_unicode=True, width=120),
        encoding="utf-8",
    )


def extract_catalogue_bounties(
    c: Content,
    catalogue: OpenProblemsCatalogue,
    *,
    include_ids: Iterable[str] = (),
) -> list[CatalogueBountyEntry]:
    """Extract all exact property-tuple open/half-solved problems from the compiled Lean library.

    Uses :mod:`topology_by_example.problem_terms` with De Morgan flattening
    (``¬(A ∨ B) ↔ ¬A ∧ ¬B``) and verified Lean predicate aliases (matching
    :mod:`topology_by_example.problem_dictionary` plus ``Infinite``, ``Nonempty``,
    ``ConnectedSpace``, ``IsDSpace := VanDouwenDSpace``, ``IsCollectionwiseNormal``,
    ``IsParaLindelof``, ``IsMooreSpace``, and ``IsMengerSpace``).
    """
    from .problem_terms import Dictionary, extract, fingerprint, head, lower, space_body

    keep_extra = set(include_ids)
    targets = [p for p in catalogue.problems if (not p.is_solved) or (p.id in keep_extra)]
    records = {p.id: {"lean_name": p.lean_name} for p in targets}
    values, probes = extract(c, records)
    d = Dictionary(probes)

    op = "TopologyByExample.OpenProblems."
    aliases: dict[str, tuple[tuple[str, bool], ...]] = {
        "@Infinite": (("finite", False),),
        "@Nonempty": (("empty-space-property", False),),
        "@Nontrivial": (("nondegenerate", True),),
        "@ConnectedSpace": (("connected", True), ("empty-space-property", False)),
        "@T35Space": (("completely-regular", True), ("t1", True)),
        "@" + op + "IsHomogeneousSpace": (("homogeneous", True),),
        "@" + op + "IsCountablyDenseHomogeneous": (
            ("separable", True),
            ("countable-dense-homogeneous", True),
        ),
        "@" + op + "IsDowkerSpace": (
            ("normal", True),
            ("t1", True),
            ("countably-paracompact", False),
        ),
        "@TopologyByExample.CardinalityAtMostContinuum": (("cardinality-at-most-c", True),),
        "@" + op + "IsMetricContinuum": (
            ("nondegenerate", True),
            ("compact", True),
            ("connected", True),
            ("t2", True),
            ("metrizable", True),
        ),
        "@" + op + "IsDSpace": (("van-douwen-d-space", True),),
        "@" + op + "IsCollectionwiseNormal": (("collectionwise-normal", True),),
        "@" + op + "IsParaLindelof": (("para-lindelof", True),),
        "@" + op + "IsMooreSpace": (("moore-space", True),),
        "@" + op + "IsMengerSpace": (("menger", True),),
    }

    def _extract_conj(term: Any, sign: bool, out: list[tuple[str, bool]]) -> bool:
        key = fingerprint(term)
        if key in d.properties:
            out.append((d.properties[key], sign))
            return True
        h = head(term)
        if h == "Not":
            return _extract_conj(term[1], not sign, out)
        if sign and h == "And":
            return _extract_conj(term[1], True, out) and _extract_conj(term[2], True, out)
        if (not sign) and h == "Or":
            return _extract_conj(term[1], False, out) and _extract_conj(term[2], False, out)
        if (not sign) and h == "all":
            try:
                rest = lower(term[2], 1)
            except ValueError:
                return False
            return _extract_conj(term[1], True, out) and _extract_conj(rest, False, out)
        if isinstance(term, list) and isinstance(term[0], str) and term[1:] in ([1, 0], [1]):
            atom = "@" + term[0]
            if atom in aliases:
                facts = aliases[atom]
                if sign:
                    out.extend(facts)
                    return True
                if len(facts) == 1:
                    prop_k, prop_s = facts[0]
                    out.append((prop_k, not prop_s))
                    return True
                return False
        return False

    main_set = {pid for pid, p in c.properties.items() if p.main}
    slice_prop_sets = {
        sid: (set(s.properties) | {a.lstrip("~") for a in s.ambient})
        for sid, s in c.slices.items()
    }

    def _best_study(pkeys: set[str]) -> str | None:
        cands = [
            (0 if sid in PRIORITY_STUDIES else 1, len(c.slices[sid].properties), sid)
            for sid, s_all in slice_prop_sets.items()
            if pkeys <= s_all
        ]
        cands.sort()
        return cands[0][2] if cands else None

    entries: list[CatalogueBountyEntry] = []
    for p in targets:
        term = values.get(p.id)
        if term is None:
            continue
        body = space_body(term)
        if body is None:
            continue
        universal = head(term) == "all"
        raw_lits: list[tuple[str, bool]] = []
        if not _extract_conj(body, not universal, raw_lits) or not raw_lits:
            continue
        seen: dict[str, bool] = {}
        dedup: list[tuple[str, bool]] = []
        contradiction = False
        for k, v in raw_lits:
            if k not in c.properties:
                contradiction = True
                break
            if k in seen:
                if seen[k] != v:
                    contradiction = True
                    break
                continue
            seen[k] = v
            dedup.append((k, v))
        if contradiction or not dedup:
            continue
        pkeys = set(seen)
        study = _best_study(pkeys)
        in_main = pkeys <= main_set
        prio = (study in PRIORITY_STUDIES) or in_main
        mult = bounty_multiplier(p.tier, priority=prio)
        lit_strs = tuple(k if v else f"~{k}" for k, v in dedup)
        entries.append(
            CatalogueBountyEntry(
                problem_id=p.id,
                literals=lit_strs,
                universal=universal,
                study=study,
                in_main=in_main,
                priority_study=prio,
                multiplier=mult,
            )
        )

    entries.sort(key=lambda e: e.problem_id)
    return entries


def resolve_all_bounties(
    catalogue: OpenProblemsCatalogue | None,
    standalone_bounties: Sequence[ObstructionBounty],
    catalogue_bounties: Sequence[CatalogueBountyEntry],
    *,
    bounty_since: str | None = None,
) -> list[ObstructionBounty]:
    """Combine standalone curated bounties with live-hydrated catalogue-linked bounties."""
    out: list[ObstructionBounty] = list(standalone_bounties)
    if catalogue is not None:
        for cb in catalogue_bounties:
            entry = catalogue.by_id.get(cb.problem_id)
            if entry is None:
                continue
            mult = max(1, cb.multiplier)
            base_pts = entry.nominal_points
            total_pts = base_pts * mult
            if entry.is_solved:
                status = "claimed"
            elif entry.is_half_solved:
                status = "half_claimed"
            else:
                status = "open"
            claims: list[BountyClaim] = []
            for aw in entry.awards:
                # Historical awards before bounty_since keep 1x; awards on/after bounty_since get mult
                aw_mult = mult if (bounty_since is None or (aw.date and aw.date >= bounty_since)) else 1
                claims.append(
                    BountyClaim(
                        contributor=aw.contributor,
                        date=aw.date or (bounty_since or "2026-12-17"),
                        resolution=aw.resolution,
                        points=aw.points * aw_mult,
                        lean_declaration=aw.lean_declaration or "",
                        github=aw.github,
                        agent=aw.agent,
                        model=aw.model,
                        side=aw.side,
                        notes=aw.notes or "",
                    )
                )
            # Adjust total_pts cleanly if an older pre-bounty half award already paid 1x on one half
            paid_so_far = sum(cl.points for cl in claims)
            rem_total = entry.remaining_points * mult
            effective_total = paid_so_far + rem_total if status != "claimed" else max(total_pts, paid_so_far)
            rationale = (entry.statement_prose or entry.title).strip()
            out.append(
                ObstructionBounty(
                    id=entry.id,
                    title=entry.title,
                    status=status,
                    literals=cb.literals,
                    points=effective_total,
                    created_date=bounty_since or "2026-12-17",
                    rationale=rationale,
                    study=cb.study,
                    priority_study=cb.priority_study,
                    related_open_problems=(entry.id,),
                    claims=tuple(claims),
                    catalogue_problem_id=entry.id,
                    tier=entry.tier,
                    multiplier=mult,
                    base_points=base_pts,
                    in_main=cb.in_main,
                    page_path=entry.page_path,
                    bounty_since=bounty_since,
                )
            )
    # Sort: standalone priority first, then highest remaining/total points, then tier, then id
    tier_ord = {"S": 0, "A": 1, "B": 2, "C": 3, None: 0}
    out.sort(
        key=lambda b: (
            0 if b.status in ("open", "half_claimed") else 1,
            -b.remaining_points,
            -b.points,
            tier_ord.get(b.tier, 4),
            b.id,
        )
    )
    return out


def validate_bounties(bounties: Sequence[ObstructionBounty], c: Content) -> list[str]:
    """Validate obstruction bounty properties and studies against ``content/``."""
    errors: list[str] = []
    seen_ids: set[str] = set()
    for b in bounties:
        if b.id in seen_ids:
            errors.append(f"duplicate bounty id {b.id}")
        seen_ids.add(b.id)
        if b.study is not None and b.study not in c.slices:
            errors.append(f"{b.id}: unknown study slice {b.study!r}")
        for pid in b.property_ids:
            if pid not in c.properties:
                errors.append(f"{b.id}: unknown property {pid!r} in literals")
    return errors


# ---------------------------------------------------------------------------
# 4. Row-Resolution Awards Ledger (data/row-awards/<ID>.yaml)
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class RowAward:
    """One pinned, immutable row-resolution award entry from ``data/row-awards/<ID>.yaml``."""

    id: str
    date: str
    contributor: str
    scope: str
    base_snapshot: str
    head_snapshot: str
    delta_bits_mature: float
    delta_bits_cooldown: float
    points: int
    waived: bool = False
    github: str | None = None
    agent: str | None = None
    model: str | None = None
    pr: int | None = None
    commit: str | None = None
    notes: str = ""
    # A shared interval occupies one ledger slot. Its credits link to that same file.
    shares: tuple[RowAward, ...] = ()
    prs: tuple[int, ...] = ()

    @property
    def model_label(self) -> str:
        return (self.model or self.agent or "Unspecified").strip() or "Unspecified"


def parse_row_award(raw: Any, *, source: str, expected_id: str) -> RowAward:
    if not isinstance(raw, dict):
        raise ValueError(f"{source}: expected YAML mapping")
    extra = set(raw) - ROW_AWARD_KEYS
    if extra:
        raise ValueError(f"{source}: unknown keys {sorted(extra)}")
    rid = str(raw.get("id", ""))
    if rid != expected_id or not _ROW_AWARD_ID_RE.match(rid):
        raise ValueError(f"{source}: id {rid!r} must match filename {expected_id!r}")
    date = str(raw.get("date", ""))
    _parse_iso_date(date, field_name=f"{source}.date")
    contrib = str(raw.get("contributor", "")).strip()
    if not contrib:
        raise ValueError(f"{source}: contributor must be non-empty")
    points = raw.get("points")
    if not isinstance(points, int) or isinstance(points, bool) or points < 0:
        raise ValueError(f"{source}: points must be a non-negative integer")
    waived = bool(raw.get("waived", False))
    if waived and points != 0:
        raise ValueError(f"{source}: waived row award must have points: 0")
    return RowAward(
        id=rid,
        date=date,
        contributor=contrib,
        scope=str(raw.get("scope", "all")),
        base_snapshot=str(raw.get("base_snapshot", "")),
        head_snapshot=str(raw.get("head_snapshot", "")),
        delta_bits_mature=float(raw.get("delta_bits_mature", 0.0)),
        delta_bits_cooldown=float(raw.get("delta_bits_cooldown", 0.0)),
        points=points,
        waived=waived,
        github=str(raw["github"]) if raw.get("github") else None,
        agent=str(raw["agent"]) if raw.get("agent") else None,
        model=str(raw["model"]) if raw.get("model") else None,
        pr=int(raw["pr"]) if raw.get("pr") is not None else None,
        commit=str(raw["commit"]) if raw.get("commit") else None,
        notes=str(raw.get("notes", "")),
    )


def row_credits(awards: Iterable[RowAward]) -> Iterable[RowAward]:
    """Expand only for display and aggregation, never for overlap checks."""
    for award in awards:
        yield from award.shares or (award,)


def load_row_awards(path: Path | str | None) -> list[RowAward]:
    """Load all pinned row-resolution awards from ``data/row-awards/<ID>.yaml``."""
    if path is None:
        return []
    p = Path(path)
    if not p.exists():
        return []
    out: list[RowAward] = []
    history = original = None
    for f in sorted(p.glob("*.yaml")):
        raw = safe_load_yaml(f.read_text(encoding="utf-8"))
        if isinstance(raw, dict) and "steps" in raw:
            from .bounds_credit import parse_shared_award

            if history is None:
                history = load_bounds_history(p.parent / "bounds-history" / DEFAULT_SNAPSHOTS_REL.name)
                original = load_bounds_history(p.parent / "bounds-history" / ORIGINAL_SNAPSHOTS_REL.name)
            measured = award_history(history, original, str(raw.get("head_snapshot")))
            out.append(parse_shared_award(raw, measured, source=str(f), expected_id=f.stem))
        else:
            out.append(parse_row_award(raw, source=str(f), expected_id=f.stem))
    return out


def unclaimed_bounds_steps(
    history: Sequence[BoundsSnapshot], awards: Sequence[RowAward],
    original: Sequence[BoundsSnapshot] = (),
) -> list[tuple[str, str, ScoreDeltaReport]]:
    """Find payable steps since global scoring began, in integration order.

    Skip the historical reconstruction before the first paying global award.
    A branch award can span several snapshots. Neither its intermediate steps
    nor an explicitly waived interval need a second attribution.
    """
    order = {s.id: i for i, s in enumerate(history)}
    start = len(history)
    covered: set[int] = set()
    for award in awards:
        if award.scope != "all":
            continue
        base, head = order.get(award.base_snapshot), order.get(award.head_snapshot)
        if base is None or head is None or head <= base:
            continue
        if award.points:
            start = min(start, base)
        if award.points or award.waived:
            covered.update(range(base, head))

    missing = []
    for i in range(start, len(history) - 1):
        if i in covered:
            continue
        a, b = history[i], history[i + 1]
        judged = award_history(history, original, b.id)
        if next(s for s in judged if s.id == b.id).legacy_change:
            continue
        report = score_award_interval(judged, a.id, b.id)
        if report.points:
            missing.append((a.id, b.id, report))
    return missing


# ---------------------------------------------------------------------------
# 5. Unified Leaderboard Aggregation
# ---------------------------------------------------------------------------


@dataclass(frozen=True)
class UnifiedLeaderboardRow:
    """Contributor standing combining open problems, row resolutions, bounties, and bonuses."""

    rank: int
    contributor: str
    github: str | None
    total_points: int
    open_problem_points: int
    row_points: int
    bounty_points: int
    bonus_points: int
    solved_problems: int
    half_problems: int
    row_bits: float
    bounties_claimed: int
    latest_date: str | None
    models: tuple[str, ...]


def compute_unified_leaderboard(
    catalogue: OpenProblemsCatalogue | None,
    row_awards: Sequence[RowAward] = (),
    bounties: Sequence[ObstructionBounty] = (),
) -> list[UnifiedLeaderboardRow]:
    """Aggregate contributor points across open problems, row resolutions, and bounties."""
    by_name: dict[str, dict[str, Any]] = defaultdict(
        lambda: {
            "github": None,
            "open_problem_points": 0,
            "row_points": 0,
            "bounty_points": 0,
            "bonus_points": 0,
            "solved_problems": 0,
            "half_problems": 0,
            "row_bits": 0.0,
            "bounties_claimed": 0,
            "latest_date": None,
            "models": set(),
        }
    )

    def _bump_date(acc: dict[str, Any], d: str | None) -> None:
        if d and (acc["latest_date"] is None or d > acc["latest_date"]):
            acc["latest_date"] = d

    if catalogue is not None:
        for r in catalogue.contributor_leaderboard():
            acc = by_name[r.contributor]
            if r.github:
                acc["github"] = r.github
            acc["open_problem_points"] += r.points - r.bonus
            acc["bonus_points"] += r.bonus
            acc["solved_problems"] += r.solved
            acc["half_problems"] += r.half
            _bump_date(acc, r.latest_date)
            for a in r.agents:
                if a:
                    acc["models"].add(a)

    for ra in row_credits(row_awards):
        if ra.waived and ra.points == 0:
            continue
        acc = by_name[ra.contributor]
        if ra.github and not acc["github"]:
            acc["github"] = ra.github
        acc["row_points"] += ra.points
        acc["row_bits"] += ra.delta_bits_mature + ra.delta_bits_cooldown
        _bump_date(acc, ra.date)
        if ra.model:
            acc["models"].update(part.strip() for part in ra.model.split("/") if part.strip())

    for b in bounties:
        for cl in b.claims:
            acc = by_name[cl.contributor]
            if cl.github and not acc["github"]:
                acc["github"] = cl.github
            if b.catalogue_problem_id is not None:
                # Base open-problem award is already included in open_problem_points via Catalogue;
                # add ONLY the extra multiplier uplift for awards on/after bounty_since (no double-counting).
                if b.multiplier > 1 and (b.bounty_since is None or cl.date >= b.bounty_since):
                    base_part = cl.points // b.multiplier
                    uplift = max(0, cl.points - base_part)
                    if uplift > 0:
                        acc["bounty_points"] += uplift
                        acc["bounties_claimed"] += 1
                        _bump_date(acc, cl.date)
                        if cl.model:
                            acc["models"].add(cl.model)
            else:
                acc["bounty_points"] += cl.points
                acc["bounties_claimed"] += 1
                _bump_date(acc, cl.date)
                if cl.model:
                    acc["models"].add(cl.model)

    unsorted: list[tuple[str, dict[str, Any], int]] = []
    for name, acc in by_name.items():
        tot = (
            acc["open_problem_points"]
            + acc["row_points"]
            + acc["bounty_points"]
            + acc["bonus_points"]
        )
        unsorted.append((name, acc, tot))

    unsorted.sort(
        key=lambda item: (
            -item[2],
            -item[1]["solved_problems"],
            -item[1]["bounties_claimed"],
            item[0].lower(),
        )
    )

    out: list[UnifiedLeaderboardRow] = []
    for idx, (name, acc, tot) in enumerate(unsorted, start=1):
        out.append(
            UnifiedLeaderboardRow(
                rank=idx,
                contributor=name,
                github=acc["github"],
                total_points=tot,
                open_problem_points=acc["open_problem_points"],
                row_points=acc["row_points"],
                bounty_points=acc["bounty_points"],
                bonus_points=acc["bonus_points"],
                solved_problems=acc["solved_problems"],
                half_problems=acc["half_problems"],
                row_bits=acc["row_bits"],
                bounties_claimed=acc["bounties_claimed"],
                latest_date=acc["latest_date"],
                models=tuple(sorted(acc["models"])),
            )
        )
    return out


@dataclass(frozen=True)
class UnifiedModelRow:
    """Model standing combining open problems, row resolutions, bounties, and bonuses."""

    rank: int
    model: str
    total_points: int
    open_problem_points: int
    row_points: int
    bounty_points: int
    bonus_points: int
    solved_problems: int
    half_problems: int
    tier_s: int
    row_bits: float
    bounties_claimed: int
    contributors: int


def compute_unified_model_leaderboard(
    catalogue: OpenProblemsCatalogue | None,
    row_awards: Sequence[RowAward] = (),
    bounties: Sequence[ObstructionBounty] = (),
) -> list[UnifiedModelRow]:
    """Aggregate model standings across open problems, row resolutions, bounties, and bonuses."""
    by_model: dict[str, dict[str, Any]] = defaultdict(
        lambda: {
            "open_problem_points": 0,
            "row_points": 0,
            "bounty_points": 0,
            "bonus_points": 0,
            "solved_problems": 0,
            "half_problems": 0,
            "tier_s": 0,
            "row_bits": 0.0,
            "bounties_claimed": 0,
            "contributors": set(),
        }
    )

    if catalogue is not None:
        for p, rec, pts, kind in catalogue.credit_items():
            label = rec.agent_label
            acc = by_model[label]
            if kind == "bonus":
                acc["bonus_points"] += pts
            else:
                acc["open_problem_points"] += pts
                if kind == "solve":
                    acc["solved_problems"] += 1
                    if p is not None and p.tier == "S":
                        acc["tier_s"] += 1
                elif kind == "half":
                    acc["half_problems"] += 1
            if rec.contributor:
                acc["contributors"].add(rec.contributor)

    for ra in row_credits(row_awards):
        if ra.waived and ra.points == 0:
            continue
        acc = by_model[ra.model_label]
        acc["row_points"] += ra.points
        acc["row_bits"] += ra.delta_bits_mature + ra.delta_bits_cooldown
        if ra.contributor:
            acc["contributors"].add(ra.contributor)

    for b in bounties:
        for cl in b.claims:
            label = (cl.model or cl.agent or "Unspecified").strip() or "Unspecified"
            if b.catalogue_problem_id is not None:
                if b.multiplier > 1 and (b.bounty_since is None or cl.date >= b.bounty_since):
                    base_part = cl.points // b.multiplier
                    uplift = max(0, cl.points - base_part)
                    if uplift > 0:
                        acc = by_model[label]
                        acc["bounty_points"] += uplift
                        acc["bounties_claimed"] += 1
                        if cl.contributor:
                            acc["contributors"].add(cl.contributor)
            else:
                acc = by_model[label]
                acc["bounty_points"] += cl.points
                acc["bounties_claimed"] += 1
                if cl.contributor:
                    acc["contributors"].add(cl.contributor)

    unsorted: list[tuple[str, dict[str, Any], int]] = []
    for label, acc in by_model.items():
        tot = (
            acc["open_problem_points"]
            + acc["row_points"]
            + acc["bounty_points"]
            + acc["bonus_points"]
        )
        unsorted.append((label, acc, tot))

    unsorted.sort(
        key=lambda item: (
            -item[2],
            -item[1]["solved_problems"],
            -item[1]["tier_s"],
            item[0].lower(),
        )
    )

    out: list[UnifiedModelRow] = []
    for idx, (label, acc, tot) in enumerate(unsorted, start=1):
        out.append(
            UnifiedModelRow(
                rank=idx,
                model=label,
                total_points=tot,
                open_problem_points=acc["open_problem_points"],
                row_points=acc["row_points"],
                bounty_points=acc["bounty_points"],
                bonus_points=acc["bonus_points"],
                solved_problems=acc["solved_problems"],
                half_problems=acc["half_problems"],
                tier_s=acc["tier_s"],
                row_bits=acc["row_bits"],
                bounties_claimed=acc["bounties_claimed"],
                contributors=len(acc["contributors"]),
            )
        )
    return out


# ---------------------------------------------------------------------------
# 6. Static Inline SVG Logarithmic Bounds Progress Chart
# ---------------------------------------------------------------------------


def _short_date(iso_date: str) -> str:
    """Format '2026-12-17' -> 'Dec 17' for crisp x-axis labels."""
    try:
        d = dt.date.fromisoformat(iso_date)
        return d.strftime("%b %-d") if hasattr(d, "strftime") else iso_date
    except Exception:
        return iso_date


def _nice_ticks(y_min: float, y_max: float, target_ticks: int = 6) -> tuple[float, float, list[float]]:
    """Compute clean, round y-axis tick values (multiples of 0.5, 1, 2, 5, 10, 20, 25, 50, 100)."""
    span = max(1.0, y_max - y_min)
    raw_step = span / max(1, target_ticks)
    for step in (0.5, 1.0, 2.0, 4.0, 5.0, 10.0, 20.0, 25.0, 50.0, 100.0):
        if step >= raw_step:
            chosen = step
            break
    else:
        chosen = math.ceil(raw_step / 50.0) * 50.0
    lo = max(0.0, math.floor(y_min / chosen) * chosen)
    hi = math.ceil(y_max / chosen) * chosen
    if hi <= lo:
        hi = lo + chosen
    ticks: list[float] = []
    v = lo
    while v <= hi + 1e-9:
        ticks.append(round(v, 4))
        v += chosen
    return lo, hi, ticks


def render_bounds_svg(
    points: Sequence[tuple[str, str, ScopeBounds]],
    *,
    title: str,
    width: int = 820,
    height: int = 330,
) -> str:
    """Render a clean, Tufte-style inline SVG logarithmic bounds chart.

    Features direct right-margin end-of-line labels (with vertical collision
    avoidance), round y-axis ticks, human-readable short dates, subtle
    property-expansion vertical hairlines when ``n_props`` changes, and a soft
    shaded remaining-gap band.
    """
    if not points:
        return ""

    ml, mr, mt, mb = 52, 168, 42, 36
    pw = width - ml - mr
    ph = height - mt - mb

    # Backpropagate every subsequently added property as +1 bit of total
    # uncertainty onto earlier snapshots so the entire timeline is plotted in
    # the current property space: adding a property without theorems leaves the
    # upper bound flat, while theorems and forcing results push it monotonically
    # downward.
    target_n_props = max(b.n_props for _, _, b in points)
    pads = [max(0, target_n_props - b.n_props) for _, _, b in points]

    u_zfc_vals = [b.log2_u_zfc + pad for (_, _, b), pad in zip(points, pads)]
    u_eff_vals = [b.log2_u_zfc_eff + pad for (_, _, b), pad in zip(points, pads)]
    u_cons_vals = [b.log2_u_cons_eff + pad for (_, _, b), pad in zip(points, pads)]
    l_zfc_vals = [b.log2_l_zfc for _, _, b in points]

    all_y = u_zfc_vals + u_eff_vals + u_cons_vals + l_zfc_vals
    y_min, y_max, y_ticks = _nice_ticks(min(all_y), max(all_y), target_ticks=6)

    n = len(points)

    def x_of(i: int) -> float:
        if n == 1:
            return ml + pw * 0.5
        return ml + (pw * i) / (n - 1)

    def y_of(v: float) -> float:
        return mt + ph * (1.0 - (v - y_min) / (y_max - y_min))

    def polyline_pts(vals: Sequence[float]) -> str:
        return " ".join(f"{x_of(i):.1f},{y_of(v):.1f}" for i, v in enumerate(vals))

    # Shaded gap polygon between effective upper bound and witness lower bound
    gap_poly = ""
    if n >= 2:
        top_pts = [f"{x_of(i):.1f},{y_of(v):.1f}" for i, v in enumerate(u_eff_vals)]
        bot_pts = [f"{x_of(i):.1f},{y_of(v):.1f}" for i, v in reversed(list(enumerate(l_zfc_vals)))]
        gap_poly = (
            f'<polygon points="{" ".join(top_pts + bot_pts)}" '
            f'fill="#0f766e" fill-opacity="0.07" stroke="none"/>'
        )
    elif n == 1:
        x0 = x_of(0)
        y_top = y_of(u_eff_vals[0])
        y_bot = y_of(l_zfc_vals[0])
        gap_poly = (
            f'<rect x="{x0 - 16:.1f}" y="{y_top:.1f}" width="32" '
            f'height="{max(1.0, y_bot - y_top):.1f}" '
            f'fill="#0f766e" fill-opacity="0.09" rx="3"/>'
        )

    # Subtle horizontal gridlines & round y-axis tick labels
    grid_parts: list[str] = []
    for val in y_ticks:
        yp = y_of(val)
        lbl = f"{int(val)}" if abs(val - round(val)) < 1e-6 else f"{val:.1f}"
        grid_parts.append(
            f'<line x1="{ml}" y1="{yp:.1f}" x2="{ml + pw}" y2="{yp:.1f}" '
            f'stroke="currentColor" stroke-opacity="0.10"/>'
        )
        grid_parts.append(
            f'<text x="{ml - 9}" y="{yp + 3.5:.1f}" text-anchor="end" '
            f'font-size="11" fill="currentColor" opacity="0.62">{lbl}</text>'
        )

    # Subtle vertical hairlines where n_props expands (skip closely spaced ones)
    prop_markers: list[str] = []
    last_marker_x = -999.0
    for i in range(1, n):
        p_prev = points[i - 1][2].n_props
        p_cur = points[i][2].n_props
        if p_cur != p_prev:
            xp = x_of(i)
            if xp - last_marker_x >= 46.0:
                prop_markers.append(
                    f'<line x1="{xp:.1f}" y1="{mt}" x2="{xp:.1f}" y2="{mt + ph}" '
                    f'stroke="currentColor" stroke-opacity="0.14" stroke-dasharray="2,3"/>'
                )
                prop_markers.append(
                    f'<text x="{xp + 3:.1f}" y="{mt + 11}" text-anchor="start" '
                    f'font-size="9.5" fill="currentColor" opacity="0.52">{p_cur}p</text>'
                )
                last_marker_x = xp

    # Clean short x-axis date ticks (up to 6 evenly spaced, never clipped)
    x_labels: list[str] = []
    if n == 1:
        shown_idxs = [0]
    elif n <= 6:
        shown_idxs = list(range(n))
    else:
        step = max(1, round((n - 1) / 5))
        shown_idxs = list(range(0, n, step))
        if (n - 1) - shown_idxs[-1] < max(1, step // 2):
            shown_idxs[-1] = n - 1
        elif shown_idxs[-1] != n - 1:
            shown_idxs.append(n - 1)

    for i in shown_idxs:
        lbl = html.escape(_short_date(points[i][0]))
        xp = x_of(i)
        anchor = "start" if (n >= 2 and i == 0) else ("end" if (n >= 2 and i == n - 1) else "middle")
        x_labels.append(
            f'<text x="{xp:.1f}" y="{mt + ph + 20}" text-anchor="{anchor}" '
            f'font-size="11" fill="currentColor" opacity="0.65">{lbl}</text>'
        )

    show_u_eff = abs(u_zfc_vals[-1] - u_eff_vals[-1]) > 0.05
    show_u_cons = any(abs(a - b) > 0.05 for a, b in zip(u_eff_vals, u_cons_vals))

    # Series paths
    lines_parts: list[str] = []
    if n >= 2:
        if show_u_eff:
            lines_parts.append(
                f'<polyline fill="none" stroke="#b91c1c" stroke-opacity="0.40" stroke-width="1.5" '
                f'stroke-dasharray="3,3" points="{polyline_pts(u_zfc_vals)}"/>'
            )
            lines_parts.append(
                f'<polyline fill="none" stroke="#b91c1c" stroke-width="2.3" '
                f'points="{polyline_pts(u_eff_vals)}"/>'
            )
        else:
            lines_parts.append(
                f'<polyline fill="none" stroke="#b91c1c" stroke-width="2.3" '
                f'points="{polyline_pts(u_zfc_vals)}"/>'
            )
        if show_u_cons:
            lines_parts.append(
                f'<polyline fill="none" stroke="#6d28d9" stroke-width="1.8" '
                f'stroke-dasharray="5,3" points="{polyline_pts(u_cons_vals)}"/>'
            )
        lines_parts.append(
            f'<polyline fill="none" stroke="#0f766e" stroke-width="2.5" '
            f'points="{polyline_pts(l_zfc_vals)}"/>'
        )

    # Interactive hover dots (small along path, emphasized at final endpoint)
    dots_parts: list[str] = []
    for i, (_x_lbl, tip_lbl, sb) in enumerate(points):
        xp = x_of(i)
        is_end = i == n - 1
        r_dot = 3.8 if is_end else 2.2
        esc_tip = html.escape(tip_lbl)
        pad = pads[i]
        if pad > 0:
            u_tip = (
                f"{esc_tip}: {u_eff_vals[i]:.2f}b in {target_n_props}p space "
                f"({sb.log2_u_zfc_eff:.2f}b on {sb.n_props}p + {pad} untracked)"
            )
            uc_tip = (
                f"{esc_tip}: {u_cons_vals[i]:.2f}b consistent in {target_n_props}p space "
                f"({sb.log2_u_cons_eff:.2f}b on {sb.n_props}p + {pad} untracked)"
            )
        else:
            u_tip = (
                f"{esc_tip}: U_ZFC = {sb.u_zfc:,} ({sb.log2_u_zfc:.2f}b), "
                f"U_eff = {sb.u_zfc_eff_text} ({sb.log2_u_zfc_eff:.2f}b)"
            )
            uc_tip = f"{esc_tip}: U_cons,eff = {round(sb.u_cons_eff):,} ({sb.log2_u_cons_eff:.2f}b)"
        dots_parts.append(
            f'<circle cx="{xp:.1f}" cy="{y_of(u_eff_vals[i]):.1f}" r="{r_dot}" fill="#b91c1c">'
            f"<title>{u_tip}</title></circle>"
        )
        if show_u_cons and (is_end or abs(u_eff_vals[i] - u_cons_vals[i]) > 0.05):
            dots_parts.append(
                f'<circle cx="{xp:.1f}" cy="{y_of(u_cons_vals[i]):.1f}" r="{3.2 if is_end else 2.0}" fill="#6d28d9">'
                f"<title>{uc_tip}</title></circle>"
            )
        dots_parts.append(
            f'<circle cx="{xp:.1f}" cy="{y_of(l_zfc_vals[i]):.1f}" r="{r_dot}" fill="#0f766e">'
            f"<title>{esc_tip}: L_ZFC = {sb.l_zfc_eff:,} ({sb.log2_l_zfc:.2f}b) · gap {u_eff_vals[i] - l_zfc_vals[i]:.2f}b</title></circle>"
        )

    # Direct right-margin end-of-line callout labels with vertical collision avoidance
    latest = points[-1][2]
    raw_callouts: list[tuple[float, str, str, str]] = [
        (
            y_of(u_eff_vals[-1]),
            "#b91c1c",
            "Upper bound (eff.)" if show_u_eff else "Upper bound (ZFC)",
            f"{u_eff_vals[-1]:.2f} bits",
        ),
    ]
    if show_u_cons:
        raw_callouts.append(
            (y_of(u_cons_vals[-1]), "#6d28d9", "Consistent bound", f"{u_cons_vals[-1]:.2f} bits")
        )
    raw_callouts.append(
        (y_of(l_zfc_vals[-1]), "#0f766e", "Witness closure", f"{l_zfc_vals[-1]:.2f} bits")
    )

    raw_callouts.sort(key=lambda c: c[0])
    min_sep = 34.0
    placed_y: list[float] = []
    for idx, (yc, _, _, _) in enumerate(raw_callouts):
        if idx == 0:
            placed_y.append(max(mt + 8.0, yc))
        else:
            placed_y.append(max(yc, placed_y[-1] + min_sep))
    # Pull back upward if bottom label overflows plot bottom
    overflow = placed_y[-1] - (mt + ph - 4.0)
    if overflow > 0:
        placed_y = [max(mt + 8.0, y - overflow) for y in placed_y]

    callout_parts: list[str] = []
    x_end = x_of(n - 1)
    x_lbl_start = ml + pw + 12
    for (y_orig, color, name, val_txt), y_pos in zip(raw_callouts, placed_y):
        callout_parts.append(
            f'<line x1="{x_end + 5:.1f}" y1="{y_orig:.1f}" x2="{x_lbl_start - 3:.1f}" y2="{y_pos:.1f}" '
            f'stroke="{color}" stroke-opacity="0.45" stroke-width="1"/>'
        )
        callout_parts.append(
            f'<text x="{x_lbl_start:.1f}" y="{y_pos - 2:.1f}" font-size="11" font-weight="600" '
            f'fill="{color}">{html.escape(name)}</text>'
        )
        callout_parts.append(
            f'<text x="{x_lbl_start:.1f}" y="{y_pos + 11:.1f}" font-size="10.5" '
            f'fill="currentColor" opacity="0.68">{html.escape(val_txt)}</text>'
        )

    esc_title = html.escape(title)
    subtitle = f"Gap: {latest.remaining_bits:.2f} eff. bits ({latest.remaining_bits_zfc:.2f} ZFC)"

    return (
        f'<svg class="bounds-chart" viewBox="0 0 {width} {height}" '
        f'role="img" aria-label="{esc_title} — {html.escape(subtitle)}" '
        f'xmlns="http://www.w3.org/2000/svg">\n'
        f"  <title>{esc_title}</title>\n"
        f'  <text x="{ml}" y="22" font-size="13.5" font-weight="600" fill="currentColor">{esc_title}</text>\n'
        f'  <text x="{ml + pw}" y="22" text-anchor="end" font-size="11" fill="currentColor" opacity="0.62">'
        f"{html.escape(subtitle)}</text>\n"
        f'  <text x="15" y="{mt + ph / 2:.1f}" transform="rotate(-90 15 {mt + ph / 2:.1f})" '
        f'text-anchor="middle" font-size="10.5" fill="currentColor" opacity="0.58">bits (log₂ rows)</text>\n'
        f'  <line x1="{ml}" y1="{mt + ph}" x2="{ml + pw}" y2="{mt + ph}" stroke="currentColor" stroke-opacity="0.28"/>\n'
        f"  {''.join(grid_parts)}\n"
        f"  {''.join(prop_markers)}\n"
        f"  {gap_poly}\n"
        f"  {''.join(lines_parts)}\n"
        f"  {''.join(dots_parts)}\n"
        f"  {''.join(x_labels)}\n"
        f"  {''.join(callout_parts)}\n"
        f"</svg>"
    )
