"""Automated theorem sharpness and hypothesis-necessity miner.

For every implication theorem ``H_1 ∧ ... ∧ H_k (∧ side conditions) => C`` in
``content/theorems/`` (or an external/harvested implication), tests whether each
hypothesis ``H_i`` is actually necessary by checking the weakened-hypothesis query:

    Q_i = (⋀_{j ≠ i} H_j) ∧ ¬H_i ∧ ¬C   (with side conditions held true)

Each ``(theorem, dropped_hypothesis)`` pair is classified into:
* ``sharp``: witnessed by a Lean-verified canonical space (or constructed recipe when
  ``--search`` is enabled) — giving a concrete sharpness counterexample showing why
  ``H_i`` cannot be dropped.
* ``redundant``: SAT proves the weakened implication ``(⋀_{j ≠ i} H_j) => C`` is already
  entailed by the canonical Lean theorem library — a strictly sharper theorem holds!
* ``sharp_via_source``: not witnessed by a canonical space yet, but π-Base records a
  space witnessing ``Q_i``.
* ``candidate_sharpening``: neither refuted by SAT nor witnessed by any known space —
  either a genuinely sharper theorem awaits proof, or a new sharpness counterexample is
  missing from the library.
"""

from __future__ import annotations

import argparse
from dataclasses import asdict, dataclass, field
import json
from pathlib import Path
from typing import Any, Mapping, Sequence

from . import SOURCES_DIR
from .construct import ConstructionSearch, Refutations
from .content import (
    CONTENT_DIR,
    Content,
    STATUS_RANK,
    Theorem,
    established_conditions,
    load_content,
)
from .neighborhood import all_space_profiles, parse_implication_text


def _fmt_lit(lit: tuple[str, bool]) -> str:
    return lit[0] if lit[1] else f"~{lit[0]}"


def _fmt_impl(
    hyps: Sequence[tuple[str, bool]],
    concl: tuple[str, bool] | None,
    conditions: Sequence[str] = (),
) -> str:
    parts = [_fmt_lit(h) for h in hyps]
    parts.extend(f"[{c}]" for c in conditions)
    lhs = ", ".join(parts)
    rhs = _fmt_lit(concl) if concl is not None else "False"
    return f"{lhs} => {rhs}" if lhs else f"=> {rhs}"


@dataclass
class HypothesisCheck:
    theorem_id: str
    theorem_name: str
    statement: str
    dropped_hypothesis: str
    weakened_statement: str
    status: str  # sharp | redundant | sharp_via_source | candidate_sharpening
    witness_space: str | None = None
    witness_recipe: str | None = None
    witness_count: int = 0
    entailment_core: list[dict[str, Any]] | None = None
    pibase_witnesses: list[str] = field(default_factory=list)
    query: list[str] = field(default_factory=list)
    axioms: list[str] = field(default_factory=list)

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


def _load_pibase_space_rows(content: Content) -> dict[str, dict[str, bool]]:
    """Load π-Base deduced/asserted space profiles mapped into canonical property IDs."""
    try:
        from .pibase import load_pibase_layer
    except Exception:
        return {}
    pb_dir = SOURCES_DIR / "pi-base"
    if not pb_dir.is_dir():
        return {}
    try:
        layer = load_pibase_layer(pb_dir)
    except Exception:
        return {}

    # Map π-Base property UID -> list of (canonical_prop_id, same_sign)
    pb_to_canon: dict[str, list[tuple[str, bool]]] = {}
    for pid, prop in content.properties.items():
        lit = prop.pibase_literal
        if lit is not None:
            pb_to_canon.setdefault(lit[0], []).append((pid, lit[1]))

    rows: dict[str, dict[str, bool]] = {}
    for sid, sp_vals in layer.rows.items():
        mapped: dict[str, bool] = {}
        for uid, val in sp_vals.items():
            if val not in (True, False):
                continue
            for pid, same_sign in pb_to_canon.get(uid, ()):
                mapped[pid] = val if same_sign else (not val)
        rows[sid] = mapped
    return rows


def _check_single_implication(
    content: Content,
    *,
    theorem_id: str,
    theorem_name: str,
    hypotheses: Sequence[tuple[str, bool]],
    conclusion: tuple[str, bool] | None,
    conditions: Sequence[str],
    axioms: Sequence[str],
    profiles: Mapping[str, Mapping[str, bool]],
    space_conds: Mapping[str, set[str]],
    refutations: Refutations,
    searcher: ConstructionSearch | None = None,
    pibase_rows: Mapping[str, Mapping[str, bool]] | None = None,
    max_search_steps: int = 400,
) -> list[HypothesisCheck]:
    """Test necessity of every hypothesis in one implication."""
    stmt = _fmt_impl(hypotheses, conclusion, conditions)
    checks: list[HypothesisCheck] = []
    cond_set = set(conditions)

    for idx, dropped in enumerate(hypotheses):
        kept = [h for j, h in enumerate(hypotheses) if j != idx]
        weak_stmt = _fmt_impl(kept, conclusion, conditions)

        # Sharpness counterexample query: kept ∧ ¬dropped ∧ ¬conclusion
        sharp_query: list[tuple[str, bool]] = list(kept)
        sharp_query.append((dropped[0], not dropped[1]))
        if conclusion is not None:
            sharp_query.append((conclusion[0], not conclusion[1]))

        # 1. Check canonical spaces first (prefer simplest/shortest-name non-constructed space)
        matching_spaces: list[str] = []
        for sid, prof in profiles.items():
            if cond_set and not (cond_set <= space_conds.get(sid, set())):
                continue
            if all(prof.get(p) is v for p, v in sharp_query):
                matching_spaces.append(sid)

        if matching_spaces:
            matching_spaces.sort(
                key=lambda s: (
                    bool(content.spaces[s].operator),
                    len(s),
                    s,
                )
            )
            checks.append(
                HypothesisCheck(
                    theorem_id=theorem_id,
                    theorem_name=theorem_name,
                    statement=stmt,
                    dropped_hypothesis=_fmt_lit(dropped),
                    weakened_statement=weak_stmt,
                    status="sharp",
                    witness_space=matching_spaces[0],
                    witness_count=len(matching_spaces),
                    query=[_fmt_lit(x) for x in sharp_query],
                    axioms=list(axioms),
                )
            )
            continue

        # 2. Check SAT redundancy: is `kept ∧ conditions ∧ ¬conclusion` already refuted?
        sat_assumptions = [refutations.literal(p, v) for p, v in kept]
        if conclusion is not None:
            sat_assumptions.append(refutations.literal(conclusion[0], not conclusion[1]))
        for cid in cond_set:
            key = "?" + cid
            if key in refutations.variables:
                sat_assumptions.append(refutations.variables[key])

        if not refutations.solver.solve(assumptions=[*refutations.selectors, *sat_assumptions]):
            core_lits = set(refutations.solver.get_core() or ())
            core_labels = [
                refutations.selectors[sel]
                for sel in refutations.selectors
                if sel in core_lits
            ]
            checks.append(
                HypothesisCheck(
                    theorem_id=theorem_id,
                    theorem_name=theorem_name,
                    statement=stmt,
                    dropped_hypothesis=_fmt_lit(dropped),
                    weakened_statement=weak_stmt,
                    status="redundant",
                    entailment_core=core_labels,
                    query=[_fmt_lit(x) for x in sharp_query],
                    axioms=list(axioms),
                )
            )
            continue

        # 3. Optional bounded construction search (only for unconditional queries)
        if searcher is not None and not cond_set:
            if not searcher.matches(tuple(sharp_query)):
                searcher.advance(
                    max_evaluations=max_search_steps,
                    queries=[tuple(sharp_query)],
                    stop_when_found=True,
                    seconds=2,
                )
            res = searcher.answer(tuple(sharp_query), near=0)
            if res.get("status") == "witness":
                checks.append(
                    HypothesisCheck(
                        theorem_id=theorem_id,
                        theorem_name=theorem_name,
                        statement=stmt,
                        dropped_hypothesis=_fmt_lit(dropped),
                        weakened_statement=weak_stmt,
                        status="sharp",
                        witness_recipe=res.get("recipe"),
                        witness_count=1,
                        query=[_fmt_lit(x) for x in sharp_query],
                        axioms=list(axioms),
                    )
                )
                continue

        # 4. Optional π-Base check
        pb_hits: list[str] = []
        if pibase_rows and not cond_set:
            for pb_sid, pb_prof in pibase_rows.items():
                if all(pb_prof.get(p) is v for p, v in sharp_query):
                    pb_hits.append(pb_sid)
        if pb_hits:
            checks.append(
                HypothesisCheck(
                    theorem_id=theorem_id,
                    theorem_name=theorem_name,
                    statement=stmt,
                    dropped_hypothesis=_fmt_lit(dropped),
                    weakened_statement=weak_stmt,
                    status="sharp_via_source",
                    pibase_witnesses=sorted(pb_hits)[:10],
                    witness_count=len(pb_hits),
                    query=[_fmt_lit(x) for x in sharp_query],
                    axioms=list(axioms),
                )
            )
            continue

        # 5. Candidate sharpening!
        checks.append(
            HypothesisCheck(
                theorem_id=theorem_id,
                theorem_name=theorem_name,
                statement=stmt,
                dropped_hypothesis=_fmt_lit(dropped),
                weakened_statement=weak_stmt,
                status="candidate_sharpening",
                query=[_fmt_lit(x) for x in sharp_query],
                axioms=list(axioms),
            )
        )

    return checks


def analyze_sharpness(
    content: Content,
    *,
    theorem_ids: Sequence[str] = (),
    property_filter: str | None = None,
    min_status: str = "lean",
    assume: Sequence[str] = (),
    min_hypotheses: int = 2,
    use_search: bool = False,
    max_search_steps: int = 300,
    use_sources: bool = False,
) -> dict[str, Any]:
    """Run sharpness and hypothesis-necessity analysis across canonical implication theorems."""
    assume_fs = frozenset(assume)
    min_rank = STATUS_RANK[min_status]
    profiles = all_space_profiles(content, min_status=min_status, assume=assume)

    # Precompute established lean-status side conditions for each space
    space_conds: dict[str, set[str]] = {}
    for sid in profiles:
        est = established_conditions(content, sid)
        space_conds[sid] = {
            cid for cid, st in est.items() if st in STATUS_RANK and STATUS_RANK[st] >= min_rank
        }

    pibase_rows = _load_pibase_space_rows(content) if use_sources else None
    refutations = Refutations(content, assume)
    searcher = ConstructionSearch(content, assume=assume) if use_search else None

    target_theorems: list[Theorem] = []
    if theorem_ids:
        for tid in theorem_ids:
            if tid not in content.theorems:
                raise ValueError(f"unknown theorem: {tid}")
            target_theorems.append(content.theorems[tid])
    else:
        for tid, thm in sorted(content.theorems.items()):
            if thm.kind != "implication":
                continue
            if STATUS_RANK.get(thm.status, -1) < min_rank:
                continue
            if not set(thm.axioms) <= assume_fs:
                continue
            if len(thm.hypotheses) < min_hypotheses:
                continue
            if property_filter and property_filter not in thm.properties():
                continue
            target_theorems.append(thm)

    all_checks: list[HypothesisCheck] = []
    try:
        for thm in target_theorems:
            if thm.kind != "implication":
                continue
            conds = [cid for _, cid in thm.conditions]
            all_checks.extend(
                _check_single_implication(
                    content,
                    theorem_id=thm.id,
                    theorem_name=thm.name,
                    hypotheses=thm.hypotheses,
                    conclusion=thm.conclusion,
                    conditions=conds,
                    axioms=thm.axioms,
                    profiles=profiles,
                    space_conds=space_conds,
                    refutations=refutations,
                    searcher=searcher,
                    pibase_rows=pibase_rows,
                    max_search_steps=max_search_steps,
                )
            )
    finally:
        refutations.close()
        if searcher is not None:
            searcher.close()

    counts = {
        "sharp": 0,
        "redundant": 0,
        "sharp_via_source": 0,
        "candidate_sharpening": 0,
    }
    for c in all_checks:
        counts[c.status] = counts.get(c.status, 0) + 1

    return {
        "theorems_checked": len(target_theorems),
        "hypotheses_checked": len(all_checks),
        "counts": counts,
        "redundant": [c.to_dict() for c in all_checks if c.status == "redundant"],
        "candidate_sharpenings": [c.to_dict() for c in all_checks if c.status == "candidate_sharpening"],
        "sharp_via_source": [c.to_dict() for c in all_checks if c.status == "sharp_via_source"],
        "sharp": [c.to_dict() for c in all_checks if c.status == "sharp"],
    }


def check_external_implication_sharpness(
    content: Content,
    text: str,
    *,
    assume: Sequence[str] = (),
    use_search: bool = False,
    use_sources: bool = False,
) -> dict[str, Any]:
    """Check hypothesis necessity for an ad-hoc implication string like ``'a, b => c'``."""
    hyps, concl = parse_implication_text(content, text)
    profiles = all_space_profiles(content, min_status="lean", assume=assume)
    space_conds: dict[str, set[str]] = {sid: set() for sid in profiles}
    pibase_rows = _load_pibase_space_rows(content) if use_sources else None
    refutations = Refutations(content, assume)
    searcher = ConstructionSearch(content, assume=assume) if use_search else None
    try:
        checks = _check_single_implication(
            content,
            theorem_id="<external>",
            theorem_name=text,
            hypotheses=hyps,
            conclusion=concl,
            conditions=(),
            axioms=assume,
            profiles=profiles,
            space_conds=space_conds,
            refutations=refutations,
            searcher=searcher,
            pibase_rows=pibase_rows,
        )
    finally:
        refutations.close()
        if searcher is not None:
            searcher.close()
    return {"statement": text, "checks": [c.to_dict() for c in checks]}


def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.sharpness",
        description="Check sharpness and hypothesis necessity across implication theorems.",
    )
    parser.add_argument("--content-dir", type=Path, default=CONTENT_DIR)
    parser.add_argument("--theorem", action="append", default=[], help="Specific theorem ID(s) to check")
    parser.add_argument("--implication", help="Check an ad-hoc implication like 'normal, separable => lindelof'")
    parser.add_argument("--property", help="Only check theorems mentioning this property")
    parser.add_argument("--min-hypotheses", type=int, default=2)
    parser.add_argument("--assume", action="append", default=[], help="Axiom IDs to assume")
    parser.add_argument("--search", action="store_true", help="Run bounded construction search for missing witnesses")
    parser.add_argument("--max-search-steps", type=int, default=300)
    parser.add_argument("--sources", action="store_true", help="Also check π-Base spaces for sharpness witnesses")
    parser.add_argument("--show-sharp", action="store_true", help="Include confirmed sharp hypotheses in text output")
    parser.add_argument("--limit", type=int, default=40)
    parser.add_argument("--format", choices=("text", "json"), default="text")
    parser.add_argument("-o", "--output", type=Path)

    args = parser.parse_args(argv)
    content = load_content(args.content_dir)

    if args.implication:
        res = check_external_implication_sharpness(
            content,
            args.implication,
            assume=args.assume,
            use_search=args.search,
            use_sources=args.sources,
        )
        if args.format == "json":
            out_s = json.dumps(res, indent=2)
        else:
            lines = [f"Sharpness check for: {res['statement']}"]
            for c in res["checks"]:
                detail = c["witness_space"] or c["witness_recipe"] or (
                    f"SAT core: {c['entailment_core']}" if c["entailment_core"] else "no witness"
                )
                lines.append(f"  drop {c['dropped_hypothesis']:28s} -> [{c['status']}] {detail}")
            out_s = "\n".join(lines)
        if args.output:
            args.output.write_text(out_s + "\n", encoding="utf-8")
        else:
            print(out_s)
        return 0

    report = analyze_sharpness(
        content,
        theorem_ids=args.theorem,
        property_filter=args.property,
        assume=args.assume,
        min_hypotheses=args.min_hypotheses,
        use_search=args.search,
        max_search_steps=args.max_search_steps,
        use_sources=args.sources,
    )

    if args.format == "json":
        out_s = json.dumps(report, indent=2)
    else:
        c = report["counts"]
        lines = [
            f"Checked {report['theorems_checked']} implication theorems ({report['hypotheses_checked']} hypotheses):",
            f"  sharp (canonical witness): {c['sharp']}",
            f"  redundant (SAT-entailed):  {c['redundant']}",
            f"  sharp via π-Base source:   {c['sharp_via_source']}",
            f"  candidate sharpenings:     {c['candidate_sharpening']}",
        ]
        if report["redundant"]:
            lines.append("\nProvably redundant hypotheses (strictly sharper theorem already entailed):")
            for item in report["redundant"][: args.limit]:
                core_thms = [x.get("theorem", str(x)) for x in (item["entailment_core"] or [])]
                lines.append(
                    f"  - {item['theorem_id']}: drop {item['dropped_hypothesis']} "
                    f"-> {item['weakened_statement']}  [core: {', '.join(core_thms)}]"
                )
        if report["candidate_sharpenings"]:
            lines.append("\nCandidate sharpenings (no counterexample found; either sharper theorem or missing witness):")
            for item in report["candidate_sharpenings"][: args.limit]:
                lines.append(
                    f"  - {item['theorem_id']}: drop {item['dropped_hypothesis']} "
                    f"-> {item['weakened_statement']}  [query: {', '.join(item['query'])}]"
                )
        if report["sharp_via_source"]:
            lines.append("\nSharp via π-Base source (witness not yet in canonical content):")
            for item in report["sharp_via_source"][: args.limit]:
                lines.append(
                    f"  - {item['theorem_id']}: drop {item['dropped_hypothesis']} "
                    f"-> π-Base {item['pibase_witnesses'][:4]}"
                )
        if args.show_sharp and report["sharp"]:
            lines.append("\nConfirmed sharp hypotheses:")
            for item in report["sharp"][: args.limit]:
                wit = item["witness_space"] or item["witness_recipe"]
                lines.append(
                    f"  - {item['theorem_id']}: drop {item['dropped_hypothesis']} "
                    f"-> witnessed by {wit} ({item['witness_count']} total)"
                )
        out_s = "\n".join(lines)

    if args.output:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(out_s + "\n", encoding="utf-8")
    else:
        print(out_s)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
