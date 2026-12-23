"""Check that open-problem awards and bonuses stay pinned at the time they are made.

    uv run tools/check_solution_points.py --base <git-ref>

Compares the awards (``data/open-problems/solutions/<ID>.yaml``: one award, or an ``awards:``
list) and bonus events (``data/open-problems/bonuses/<ID>.yaml``) in the working tree with those
at ``<git-ref>`` (read-only git: ``git ls-tree`` and ``git show``). Ratings are taken from the
catalogue *at the base*, computed with the rating formula (``problem_points`` and its tables in
``src/topology_by_example/open_problems.py``) *as it is at the base*, so re-rating a problem, or
changing the weights, in the change that pays it gains nothing. It fails if

* an award that exists at the base (by position in its file) pays a different amount now (its
  ``points`` pin, the 0 of ``points_waived``, or its frozen ``legacy_points`` award). The one
  exception is a reduction covered exactly by bonus events new in this change that name the
  problem and credit the same contributor and model (how a one-sided award is reopened as a half);
* a new award pays the wrong amount. A waived award (0) is always allowed. Otherwise, with
  ``R`` the base rating and ``paid`` what earlier awards on the problem pay:

  - a half award (one consistent direction, leaving the problem open) pays ``R // 2``;
  - an award completing the problem (a ZFC proof or refutation, independence, the other
    direction's consistency, or an equivalence) pays ``R - paid``, which must be positive;
  - an equivalence award must merge the lower-rated of two problems that are both open at the
    base (on a tie, the later-numbered one) into the other;
  - a model question (``model_question`` in the base catalogue) has no half state: an award on
    its named side pays ``R``; the opposite side, and an equivalence into or out of it, fail;

  a problem absent from the base catalogue cannot be paid in the change that admits it;
* a bonus event that exists at the base changes its points, or a new one has no note;
* a problem's ``model_question`` changes while it carries an award that pays points;
* a row award (``data/row-awards/<ID>.yaml``) that exists at the base changes a pinned field, or a
  new paying one pins other points or bits than its two snapshots give under
  ``scoring.score_award_interval`` (using the old projection at admission), or its
  snapshot interval overlaps that of another paying row award;
* the original scoring properties or any existing admissions change;
* a bounds snapshot recorded at the base is changed, removed or reordered (new snapshots are
  reported, since this check does not recompute them). The one exception, allowed only in the
  change that introduces ``original-snapshots.yaml``, recomputes the whole history without the
  properties dropped from ``initial``. That file must then hold every base snapshot unchanged,
  is itself immutable afterwards, and still decides every award that ends within it.

New bonus events are owner-issued: each is listed prominently in the output. A base award
without a pin (written before awards were pinned) counts as pinning the base catalogue's rating.
Awards and bonuses deleted since the base are reported but do not fail the check.
"""

from __future__ import annotations

import argparse
import ast
import json
import math
import subprocess
import sys
from pathlib import Path
from typing import Any, Callable, Mapping

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.open_problems import (  # noqa: E402
    DEFAULT_SIDES,
    FULL_SIDES,
    HALF_SIDES,
    NEGATED_SIDE,
    half_points,
    problem_points,
)
from topology_by_example.bounds_credit import parse_shared_award  # noqa: E402
from topology_by_example.scoring import (  # noqa: E402
    DEFAULT_PROPERTIES_REL,
    POINTS_PER_BIT,
    BoundsSnapshot,
    award_history,
    award_intervals_overlap,
    load_bounds_history,
    score_award_interval,
)

REPO_ROOT = Path(__file__).resolve().parents[1]
SOLUTIONS = "data/open-problems/solutions"
BONUSES = "data/open-problems/bonuses"
ROW_AWARDS = "data/row-awards"
SNAPSHOTS = "data/bounds-history/snapshots.yaml"
ORIGINAL_SNAPSHOTS = "data/bounds-history/original-snapshots.yaml"
CATALOGUE = "notes/open-problems-survey/catalogue.json"
FORMULA_SOURCE = "src/topology_by_example/open_problems.py"
SCORING_SOURCE = "src/topology_by_example/scoring.py"

Formula = Callable[[str, str], int]


def awards_of(raw: Mapping[str, Any] | None) -> list[Mapping[str, Any]]:
    """The awards in one solution file, in order."""
    if not raw:
        return []
    if "awards" in raw:
        return [{"problem_id": raw.get("problem_id"), **a} for a in raw.get("awards") or ()]
    return [raw]


def side_of(award: Mapping[str, Any]) -> str:
    return str(award.get("side") or DEFAULT_SIDES.get(str(award.get("resolution")), "") or "?")


def state_of(awards: list[Mapping[str, Any]], model_question: str = "") -> str:
    sides = {side_of(a) for a in awards if side_of(a) != "equivalent"}
    if sides & FULL_SIDES or HALF_SIDES <= sides or model_question in sides:
        return "solved"
    if any(side_of(a) == "equivalent" for a in awards):
        return "merged"
    return "half" if sides & HALF_SIDES else "open"


def award_value(award: Mapping[str, Any], catalogue: Mapping[str, Any], *, single: bool) -> int | None:
    """What an award pays, or ``None`` if it pins nothing."""
    if award.get("points_waived") is True:
        return 0
    if award.get("points") is not None:
        return award["points"]
    if single:
        return catalogue.get("legacy_points", {}).get(str(award.get("problem_id")))
    return None


def award(record: Mapping[str, Any], catalogue: Mapping[str, Any]) -> int | None:
    """The award a single-award record pins, or ``None`` if it pins none."""
    return award_value(record, catalogue, single=True)


def base_formula(source: str | None) -> tuple[Formula, str]:
    """The rating formula defined by ``source`` (``open_problems.py`` at the base): its
    ``problem_points`` function with the module-level constant tables it reads. Falls back to the
    working tree's formula when the base has no such definition."""
    if source:
        try:
            tree = ast.parse(source)
            keep: list[ast.stmt] = []
            for node in tree.body:
                if isinstance(node, ast.FunctionDef) and node.name == "problem_points":
                    keep.append(node)
                elif isinstance(node, (ast.Assign, ast.AnnAssign)):
                    targets = node.targets if isinstance(node, ast.Assign) else [node.target]
                    if all(isinstance(t, ast.Name) and t.id.isupper() for t in targets) and node.value is not None:
                        try:
                            ast.literal_eval(node.value)
                        except ValueError:
                            continue
                        keep.append(node)
            namespace: dict[str, Any] = {}
            exec(compile(ast.Module(body=keep, type_ignores=[]), "<base formula>", "exec"), namespace)
            if callable(namespace.get("problem_points")):
                return namespace["problem_points"], "base"
        except (SyntaxError, ValueError, TypeError):
            pass
    return problem_points, "working tree (the base defines no problem_points)"


def _entry(pid: str, catalogue: Mapping[str, Any]) -> Mapping[str, Any] | None:
    index = catalogue.get("_by_id")
    if index is None:
        index = {p["id"]: p for p in catalogue.get("problems", [])}
        if isinstance(catalogue, dict):
            catalogue["_by_id"] = index
    return index.get(pid)


def rating(pid: str, catalogue: Mapping[str, Any], formula: Formula = problem_points) -> int | None:
    """The fixed bounty (or fallback formula) for ``pid`` in ``catalogue`` (``None`` if absent)."""
    p = _entry(pid, catalogue)
    if p is None:
        return None
    if p.get("bounty") is not None:
        return int(p["bounty"])
    return formula(str(p.get("tier") or "B").strip(), p.get("difficulty", "unknown"))


def model_question(pid: str, catalogue: Mapping[str, Any]) -> str:
    """The side that answers ``pid`` if it is a model question in ``catalogue``, else ``""``."""
    return str((_entry(pid, catalogue) or {}).get("model_question") or "").strip()


def _credit(x: Mapping[str, Any]) -> tuple[str, str]:
    return (str(x.get("contributor") or "").strip(), str(x.get("model") or x.get("agent") or "").strip())


def base_points_per_bit(source: str | None) -> int:
    """Extract ``POINTS_PER_BIT`` from the base ref's ``scoring.py`` (falls back to current)."""
    if not source:
        return POINTS_PER_BIT
    try:
        tree = ast.parse(source)
    except SyntaxError:
        return POINTS_PER_BIT
    for node in tree.body:
        if isinstance(node, ast.AnnAssign) and isinstance(node.target, ast.Name):
            if node.target.id == "POINTS_PER_BIT" and node.value is not None:
                try:
                    val = ast.literal_eval(node.value)
                    if isinstance(val, int) and not isinstance(val, bool) and val > 0:
                        return val
                except Exception:
                    pass
        elif isinstance(node, ast.Assign):
            for t in node.targets:
                if isinstance(t, ast.Name) and t.id == "POINTS_PER_BIT":
                    try:
                        val = ast.literal_eval(node.value)
                        if isinstance(val, int) and not isinstance(val, bool) and val > 0:
                            return val
                    except Exception:
                        pass
    return POINTS_PER_BIT


def check(
    base_records: Mapping[str, Mapping[str, Any]],
    base_catalogue: Mapping[str, Any],
    records: Mapping[str, Mapping[str, Any]],
    catalogue: Mapping[str, Any],
    *,
    base_bonuses: Mapping[str, Mapping[str, Any]] | None = None,
    bonuses: Mapping[str, Mapping[str, Any]] | None = None,
    base_row_awards: Mapping[str, Mapping[str, Any]] | None = None,
    row_awards: Mapping[str, Mapping[str, Any]] | None = None,
    snapshot_ids: set[str] | frozenset[str] | None = None,
    snapshots: Mapping[str, BoundsSnapshot] | None = None,
    base_snapshots: Mapping[str, BoundsSnapshot] | None = None,
    original: Mapping[str, BoundsSnapshot] | None = None,
    base_original: Mapping[str, BoundsSnapshot] | None = None,
    points_per_bit: int = POINTS_PER_BIT,
    formula: Formula = problem_points,
) -> tuple[list[str], list[str]]:
    """Return (errors, notes) for records, bonuses, and row awards keyed by file stem."""
    errors, notes = [], []
    base_bonuses, bonuses = base_bonuses or {}, bonuses or {}
    base_row_awards, row_awards = base_row_awards or {}, row_awards or {}
    if snapshot_ids is None and snapshots is not None:
        snapshot_ids = set(snapshots)

    def measured(head: str) -> list[BoundsSnapshot]:
        return list(award_history(list((snapshots or {}).values()), list((original or {}).values()), head))

    def base_rating(pid: str) -> int | None:
        return rating(pid, base_catalogue, formula)

    # Bonuses: existing ones are immutable; new ones need a note and are reported.
    new_bonuses = {k: v for k, v in bonuses.items() if k not in base_bonuses}
    for stem in sorted(set(base_bonuses) - set(bonuses)):
        notes.append(f"{stem}: bonus event removed since the base")
    for stem, b in sorted(bonuses.items()):
        if stem in base_bonuses:
            if b.get("points") != base_bonuses[stem].get("points"):
                errors.append(f"{stem}: bonus changed from {base_bonuses[stem].get('points')} to {b.get('points')}")
            continue
        if not str(b.get("note") or "").strip():
            errors.append(f"{stem}: a new bonus event needs a note explaining why it exists")
        notes.append(
            f"NEW BONUS {stem}: {b.get('points')} points to {b.get('contributor')} "
            f"({b.get('model') or b.get('agent') or 'no model'}) for {', '.join(b.get('problem_ids') or ()) or '-'}: "
            f"{str(b.get('note') or '').strip()}"
        )
    # Reductions of existing awards that new bonuses cover, by (problem, contributor, model).
    cover: dict[tuple[str, str, str], int] = {}
    for b in new_bonuses.values():
        for pid in b.get("problem_ids") or ():
            key = (str(pid), *_credit(b))
            cover[key] = cover.get(key, 0) + int(b.get("points") or 0)

    for stem in sorted(set(base_records) - set(records)):
        notes.append(f"{stem}: solution record removed since the base")
    for stem, rec in sorted(records.items()):
        now = awards_of(rec)
        before = awards_of(base_records.get(stem))
        single_now, single_before = len(now) == 1, len(before) == 1
        if len(now) < len(before):
            notes.append(f"{stem}: {len(before) - len(now)} award(s) removed since the base")
        mq = model_question(stem, base_catalogue)
        base_closed = state_of(before, mq) in ("solved", "merged")
        if mq != model_question(stem, catalogue) and any(award_value(a, catalogue, single=single_now)
                                                          for a in now):
            errors.append(f"{stem}: model_question changed from {mq or 'none'!r} to "
                          f"{model_question(stem, catalogue) or 'none'!r} on a problem with a paying award")
        paid = 0
        for i, a in enumerate(now):
            label = stem if len(now) == 1 else f"{stem} award {i + 1}"
            value = award_value(a, catalogue, single=single_now)
            if i < len(before):
                was = award_value(before[i], base_catalogue, single=single_before)
                base_unpinned = was is None
                if was is None:
                    # Recorded before awards were pinned: it earned the base catalogue's rating.
                    was = base_rating(stem)
                if value is None and base_unpinned and stem not in base_catalogue.get("legacy_points", {}):
                    # Merged unpinned (its pull request predates pinning): allowed, never silent.
                    notes.append(f"{label}: unpinned on the base and still unpinned; pin it at {was} points")
                elif value != was:
                    key = (stem, *_credit(a))
                    if value is not None and was is not None and value < was and cover.get(key, 0) == was - value:
                        notes.append(f"{label}: award reduced from {was} to {value}, the difference re-issued "
                                     "as a bonus to the same contributor and model")
                        cover[key] = 0
                    else:
                        errors.append(f"{label}: pinned award changed from {was} to {value}")
                if _credit(a) != _credit(before[i]):
                    # Allowed (a maintainer's decision), but never silent.
                    (old_c, old_m), (new_c, new_m) = _credit(before[i]), _credit(a)
                    notes.append(f"{label}: credit changed from {old_c} ({old_m}) to {new_c} ({new_m}) "
                                 f"at {value} points")
                paid += value or 0
                continue
            paid_before, paid = paid, paid + (value or 0)
            if state_of(now[:i], mq) in ("solved", "merged") or base_closed:
                errors.append(f"{label}: the problem was already closed before this award")
                continue
            if mq and side_of(a) in (NEGATED_SIDE[mq], "equivalent"):
                errors.append(f"{label}: {stem} is a model question answered only by `{mq}` (or a ZFC "
                              f"proof or refutation); a `{side_of(a)}` award does not count")
                continue
            target = str(a.get("equivalent_to") or "").strip()
            if side_of(a) == "equivalent" and model_question(target, base_catalogue):
                errors.append(f"{label}: {target} is a model question, which no problem can be merged into")
                continue
            if a.get("points_waived") is True:
                if a.get("points") not in (None, 0):
                    errors.append(f"{label}: a waived award must pin 0 points")
                continue
            if single_now and not before and stem in base_catalogue.get("legacy_points", {}):
                expected, kind = base_catalogue["legacy_points"][stem], "the frozen legacy award"
            else:
                r = base_rating(stem)
                if r is None:
                    errors.append(f"{label}: problem is not in the base catalogue, so it has no rating to pin")
                    continue
                if side_of(a) in HALF_SIDES and state_of(now[: i + 1], mq) == "half":
                    expected, kind = half_points(r), f"a half award (half of {r}, rounded down)"
                elif paid_before:
                    expected, kind = r - paid_before, f"the completing award ({r} minus {paid_before} paid)"
                    if expected <= 0:
                        errors.append(f"{label}: the base rating {r} does not exceed the {paid_before} "
                                      "already paid, so nothing remains to pay")
                        continue
                else:
                    expected, kind = r, "a full award"
                if side_of(a) == "equivalent":
                    errors += _check_equivalence(stem, label, a, base_records, base_catalogue, base_rating)
            if value != expected:
                errors.append(f"{label}: new award pins {value} points; as {kind} the base catalogue rates it "
                              f"{expected}")
    # Row awards: existing records are immutable; new ones are validated and reported.
    for stem in sorted(set(base_row_awards) - set(row_awards)):
        errors.append(f"row-award {stem}: removed since the base")
    for stem, ra in sorted(row_awards.items()):
        if "steps" in ra or "steps" in base_row_awards.get(stem, {}):
            if stem in base_row_awards:
                if ra != base_row_awards[stem]:
                    errors.append(f"row-award {stem}: changed immutable allocation")
            elif snapshots is None:
                errors.append(f"row-award {stem}: shared credit requires snapshot history")
            else:
                try:
                    award = parse_shared_award(ra, measured(str(ra.get("head_snapshot"))), expected_id=stem,
                                               source=stem, points_per_bit=points_per_bit)
                except (ValueError, TypeError) as exc:
                    errors.append(f"row-award {stem}: {exc}")
                else:
                    for share in award.shares:
                        notes.append(f"NEW ROW SHARE {stem}: {share.points} points to {share.contributor}")
            continue
        if stem in base_row_awards:
            prev = base_row_awards[stem]
            for fld in ("points", "waived", "scope", "base_snapshot", "head_snapshot",
                        "delta_bits_mature", "delta_bits_cooldown"):
                if ra.get(fld) != prev.get(fld):
                    errors.append(
                        f"row-award {stem}: pinned field {fld!r} changed from {prev.get(fld)!r} to {ra.get(fld)!r}"
                    )
            if _credit(ra) != _credit(prev):
                (old_c, old_m), (new_c, new_m) = _credit(prev), _credit(ra)
                notes.append(
                    f"row-award {stem}: credit changed from {old_c} ({old_m}) to {new_c} ({new_m})"
                )
            continue
        waived = bool(ra.get("waived", False))
        pts = ra.get("points")
        if waived:
            if pts not in (None, 0):
                errors.append(f"row-award {stem}: a waived row award must pin 0 points (got {pts!r})")
        else:
            if not isinstance(pts, int) or isinstance(pts, bool) or pts < 0:
                errors.append(f"row-award {stem}: new row award must pin a non-negative integer points (got {pts!r})")
            if not str(ra.get("contributor") or "").strip():
                errors.append(f"row-award {stem}: new row award requires a contributor")
        base_s = str(ra.get("base_snapshot") or "").strip()
        head_s = str(ra.get("head_snapshot") or "").strip()
        if snapshot_ids is not None:
            if base_s and base_s not in snapshot_ids:
                errors.append(f"row-award {stem}: unknown base_snapshot {base_s!r}")
            if head_s and head_s not in snapshot_ids:
                errors.append(f"row-award {stem}: unknown head_snapshot {head_s!r}")
        if not waived and (not base_s or not head_s or base_s == head_s):
            errors.append(
                f"row-award {stem}: non-waived row award must reference two distinct snapshots "
                f"(base_snapshot={base_s!r}, head_snapshot={head_s!r})"
            )
        if float(ra.get("delta_bits_cooldown") or 0.0) != 0.0:
            errors.append(f"row-award {stem}: delta_bits_cooldown must be zero")
        if not waived and ra.get("scope", "all") != "all":
            errors.append(f"row-award {stem}: paying awards must use scope all")
        if not waived and snapshots is not None and base_s in snapshots and head_s in snapshots and base_s != head_s:
            try:
                rep = score_award_interval(
                    measured(head_s), base_s, head_s, points_per_bit=points_per_bit,
                )
            except ValueError as e:
                errors.append(f"row-award {stem}: cannot be scored: {e}")
            else:
                bits = float(ra.get("delta_bits_mature") or 0.0)
                if not math.isfinite(bits) or bits < 0 or abs(bits - rep.effective_delta_bits) > 1e-6:
                    errors.append(
                        f"row-award {stem}: delta_bits_mature={bits:.6f} does not match "
                        f"{base_s} -> {head_s} ({rep.effective_delta_bits:.6f} bits)"
                    )
                if pts != rep.points:
                    errors.append(
                        f"row-award {stem}: pins {pts} points; {base_s} -> {head_s} yields "
                        f"{rep.points} points at {points_per_bit:,} pts/bit"
                    )
        notes.append(
            f"NEW ROW AWARD {stem}: {pts or 0} points"
            f"{' (waived)' if waived else ''} to {ra.get('contributor') or '-'} "
            f"({ra.get('model') or ra.get('agent') or 'no model'}) "
            f"[{base_s or '-'} -> {head_s or '-'}]"
        )

    if snapshots is not None:
        errors += _check_award_overlaps(row_awards, list(snapshots))
        if base_snapshots is not None:
            errors += _check_snapshot_history(base_snapshots, snapshots, notes, base_original or {}, original or {})

    for (pid, contributor, model), left in sorted(cover.items()):
        if left:
            notes.append(f"{pid}: {left} bonus point(s) to {contributor} ({model}) reduce no existing award")
    return errors, notes


def _check_award_overlaps(row_awards: Mapping[str, Mapping[str, Any]], order_ids: list[str]) -> list[str]:
    """No two paying row awards may claim the same step of the bounds history."""
    order = {sid: i for i, sid in enumerate(order_ids)}
    spans = []
    for stem, ra in sorted(row_awards.items()):
        if ra.get("waived") or not ra.get("points"):
            continue
        b, h = order.get(str(ra.get("base_snapshot"))), order.get(str(ra.get("head_snapshot")))
        if b is not None and h is not None:
            spans.append((stem, (b, h), str(ra.get("scope") or "all")))
    errors = []
    for i, (s1, iv1, sc1) in enumerate(spans):
        for s2, iv2, sc2 in spans[i + 1:]:
            if sc1 == sc2 and award_intervals_overlap(iv1, iv2):
                errors.append(f"row-award {s2}: its snapshot interval overlaps that of {s1}")
    return errors


def _check_property_history(
    base: dict, current: dict, notes: list[str], *, rewriting: bool = False
) -> list[str]:
    """Review is explicit and append-only, including reviews awaiting snapshot capture."""
    if rewriting:
        dropped = [p for p in base["initial"] if p not in current.get("initial", [])]
        if current.get("initial") != [p for p in base["initial"] if p not in dropped]:
            return ["rewriting the bounds history can only drop initial scoring properties"]
        notes.append(f"DROPPED FROM THE WHOLE BOUNDS HISTORY: {', '.join(dropped)}")
    elif current.get("initial") != base["initial"]:
        return ["the initial scoring properties are immutable"]
    old, new = base["admissions"], current.get("admissions")
    if not isinstance(new, list) or new[:len(old)] != old:
        return ["existing property admissions cannot be edited, removed or reordered"]
    for entry in new[len(old):]:
        notes.append(f"NEW SCORING PROPERTY: {entry}")
    return []


def _check_snapshot_history(
    base_snapshots: Mapping[str, BoundsSnapshot], snapshots: Mapping[str, BoundsSnapshot], notes: list[str],
    base_original: Mapping[str, BoundsSnapshot], original: Mapping[str, BoundsSnapshot],
) -> list[str]:
    """Recorded snapshots are immutable and keep their order; new ones are appended and reported."""
    errors = []
    base_ids, ids = list(base_snapshots), list(snapshots)

    def content(snap: BoundsSnapshot) -> tuple:
        # The legacy flag is listed once for the whole file, so ``to_dict`` leaves it out.
        return snap.to_dict(), snap.legacy_change

    def same(a, b) -> bool:
        return list(a) == list(b) and all(content(a[k]) == content(b[k]) for k in a)

    if original and not base_original:
        # The one-off rewrite: the old measurements move, unchanged, to original-snapshots.yaml.
        if not same(original, base_snapshots):
            errors.append("bounds snapshots: original-snapshots.yaml must hold exactly the snapshots at the base")
        for sid, snap in base_snapshots.items():
            strip = {"main", "all"}
            if snap.before_recount is not None and sid in snapshots and snapshots[sid].before_recount is not None:
                strip.add("before_recount")
            if sid in snapshots and (
                {k: v for k, v in snapshots[sid].to_dict().items() if k not in strip}
                != {k: v for k, v in snap.to_dict().items() if k not in strip}
            ):
                errors.append(f"bounds snapshot {sid}: the rewrite may only change its global measurements")
        notes.append(f"REWRITTEN BOUNDS HISTORY: {len(base_ids)} snapshots recomputed; not verified by this check")
        base_snapshots = {}
    elif not same(original, base_original):
        errors.append("bounds snapshots: original-snapshots.yaml is immutable")
    if ids[: len(base_ids)] != base_ids:
        errors.append("bounds snapshots: snapshots recorded at the base were removed or reordered")
    for sid, snap in base_snapshots.items():
        if sid in snapshots and content(snapshots[sid]) != content(snap):
            errors.append(f"bounds snapshot {sid}: changed since the base (recorded snapshots are immutable)")
    for sid in ids[len(base_ids):]:
        notes.append(f"NEW BOUNDS SNAPSHOT {sid}: added in this change; its numbers are not recomputed by this check")
    return errors


def _problem_order(pid: str) -> tuple[str, int]:
    """Compare the numerical suffix even when two IDs have different widths."""
    prefix = pid.rstrip("0123456789")
    return prefix, int(pid[len(prefix):] or "0")


def _check_equivalence(stem, label, award, base_records, base_catalogue, base_rating) -> list[str]:
    errors = []
    target = str(award.get("equivalent_to") or "").strip()
    ours, theirs = base_rating(stem), base_rating(target)
    if theirs is None:
        return [f"{label}: equivalent_to {target!r} is not in the base catalogue"]
    if state_of(awards_of(base_records.get(target))) in ("solved", "merged"):
        errors.append(f"{label}: {target} is already closed at the base; record an ordinary solution instead")
    if ours is not None and (ours > theirs or (ours == theirs and _problem_order(stem) < _problem_order(target))):
        errors.append(
            f"{label}: an equivalence merges the lower-rated problem (on a tie, the later-numbered); "
            f"{stem} is rated {ours} and {target} {theirs}, so record it on {target}"
        )
    return errors


def _git(*args: str) -> str:
    return subprocess.run(["git", *args], cwd=REPO_ROOT, check=True, capture_output=True,
                          text=True).stdout


def _read_yaml_dir(ref: str, directory: str) -> dict[str, dict[str, Any]]:
    paths = [p for p in _git("ls-tree", "--name-only", ref, f"{directory}/").split() if p.endswith(".yaml")]
    if not paths:
        return {}
    # One `git cat-file --batch` process reads every blob.
    out = subprocess.run(["git", "cat-file", "--batch"], cwd=REPO_ROOT, check=True, capture_output=True,
                         input="".join(f"{ref}:{p}\n" for p in paths).encode()).stdout
    records, pos = {}, 0
    for path in paths:
        header_end = out.index(b"\n", pos)
        size = int(out[pos:header_end].split()[2])
        blob = out[header_end + 1:header_end + 1 + size]
        pos = header_end + 1 + size + 1
        records[Path(path).stem] = yaml.safe_load(blob.decode("utf-8")) or {}
    return records


def load_base(ref: str) -> tuple[
    dict[str, dict[str, Any]],
    dict[str, Any],
    dict[str, dict[str, Any]],
    dict[str, dict[str, Any]],
    str | None,
    str | None,
]:
    catalogue = json.loads(_git("show", f"{ref}:{CATALOGUE}"))
    try:
        source = _git("show", f"{ref}:{FORMULA_SOURCE}")
    except subprocess.CalledProcessError:
        source = None
    try:
        scoring_source = _git("show", f"{ref}:{SCORING_SOURCE}")
    except subprocess.CalledProcessError:
        scoring_source = None
    return (
        _read_yaml_dir(ref, SOLUTIONS),
        catalogue,
        _read_yaml_dir(ref, BONUSES),
        _read_yaml_dir(ref, ROW_AWARDS),
        source,
        scoring_source,
    )


def _read_local(directory: str) -> dict[str, dict[str, Any]]:
    d = REPO_ROOT / directory
    if not d.exists():
        return {}
    return {
        p.stem: yaml.safe_load(p.read_text(encoding="utf-8")) or {}
        for p in sorted(d.glob("*.yaml"))
    }


def _read_base_snapshots(ref: str, path: str = SNAPSHOTS) -> dict[str, BoundsSnapshot] | None:
    try:
        text = _git("show", f"{ref}:{path}")
    except subprocess.CalledProcessError:
        return None
    raw = yaml.safe_load(text) or {}
    snaps = raw.get("snapshots", []) if isinstance(raw, dict) else raw
    legacy = set(raw.get("legacy_changes", [])) if isinstance(raw, dict) else set()
    return {str(s["id"]): BoundsSnapshot.from_dict(s, legacy_change=s["id"] in legacy) for s in snaps}


def _read_local_snapshots(path: str = SNAPSHOTS) -> dict[str, BoundsSnapshot]:
    p = REPO_ROOT / path
    if not p.exists():
        return {}
    return {s.id: s for s in load_bounds_history(p)}


def load_working_tree() -> tuple[
    dict[str, dict[str, Any]],
    dict[str, Any],
    dict[str, dict[str, Any]],
    dict[str, dict[str, Any]],
    dict[str, BoundsSnapshot],
]:
    catalogue = json.loads((REPO_ROOT / CATALOGUE).read_text(encoding="utf-8"))
    return (
        _read_local(SOLUTIONS),
        catalogue,
        _read_local(BONUSES),
        _read_local(ROW_AWARDS),
        _read_local_snapshots(),
    )


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--base", required=True, help="git ref to compare against (e.g. the PR base)")
    args = ap.parse_args(argv)
    base_records, base_catalogue, base_bonuses, base_row_awards, source, scoring_source = load_base(args.base)
    records, catalogue, bonuses, row_awards, snapshots = load_working_tree()
    formula, origin = base_formula(source)
    rate = base_points_per_bit(scoring_source)
    print(f"Rating formula: {origin} (row rate: {rate:,} pts/bit).")
    original = _read_local_snapshots(ORIGINAL_SNAPSHOTS)
    base_original = _read_base_snapshots(args.base, ORIGINAL_SNAPSHOTS)
    errors, notes = check(
        base_records,
        base_catalogue,
        records,
        catalogue,
        base_bonuses=base_bonuses,
        bonuses=bonuses,
        base_row_awards=base_row_awards,
        row_awards=row_awards,
        snapshots=snapshots,
        base_snapshots=_read_base_snapshots(args.base),
        original=original,
        base_original=base_original,
        points_per_bit=rate,
        formula=formula,
    )
    path = DEFAULT_PROPERTIES_REL.as_posix()
    if _git("ls-tree", "--name-only", args.base, "--", path).strip():
        base_properties = yaml.safe_load(_git("show", f"{args.base}:{path}"))
    else:
        # Bootstrap the original roster from the base checkout, never the incoming PR.
        paths = _git("ls-tree", "-r", "--name-only", args.base, "--", "content/properties")
        initial = sorted(Path(f).stem for f in paths.splitlines() if f.endswith(".md"))
        base_properties = {"initial": initial, "admissions": []}
    current = yaml.safe_load((REPO_ROOT / path).read_text(encoding="utf-8"))
    errors += _check_property_history(base_properties, current, notes,
                                      rewriting=bool(original and not base_original))
    for line in notes:
        print(f"note: {line}")
    for line in errors:
        print(f"error: {line}")
    if errors:
        print(f"{len(errors)} solution award(s), bonus(es), or row award(s) not pinned correctly against {args.base}.")
        return 1
    print(f"All solution awards, bonuses, and row awards are pinned consistently with {args.base}.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
