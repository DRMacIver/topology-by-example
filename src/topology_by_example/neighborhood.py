"""Mathematical neighborhood explorer, what-if impact oracle, and frontier cross-join.

Three exploratory commands built on top of canonical ``content/``, ``lean_index``,
and ``notes/literature-index/``:

* :func:`find_nearest_spaces`: Hamming-distance and rarity-weighted neighbors of a
  space, construction recipe, or partial property assignment.
* :func:`what_if_implication` / :func:`what_if_transfer`: fast consistency check,
  redundancy check (SAT core), and impact measurement (newly deduced cells, eliminated
  candidates) for a hypothetical implication or operator transfer rule.
* :func:`cross_join_target`: intersects a property combination (or list of unresolved
  frontier/opportunity targets) against both the 2,828-entry literature index and the
  Lean declaration index (including Tier-2 textbooks and ``Wip/``).
"""

from __future__ import annotations

import argparse
from dataclasses import asdict, dataclass, field
import json
import math
from pathlib import Path
import re
from typing import Any, Mapping, Sequence

from . import REPO_ROOT, SOURCES_DIR
from .construct import Refutations, parse_assignment
from .content import (
    CONTENT_DIR,
    Content,
    STATUS_RANK,
    evaluate,
    load_content,
    parse_expr,
    space_row,
)
from .lean_index import (
    DEFAULT_CACHE,
    LEAN_ROOT,
    ConceptRegistry,
    LeanIndex,
    search_decls,
)

LIT_INDEX_DIR = REPO_ROOT / "notes" / "literature-index" / "entries"


def _row_bool_map(
    row: Any,
    *,
    min_status: str = "lean",
) -> dict[str, bool]:
    """Extract verified boolean values from a ``space_row`` / ``evaluate`` :class:`Row`."""
    rank = STATUS_RANK[min_status]
    state = getattr(row, "__dict__", None)
    if state is not None and "derivations" not in state and "_native" in state:
        given, result, prop_index, _ = state["_native"]
        out: dict[str, bool] = result.min_status_values(rank)
        if given:
            for pid, dv in given.items():
                if pid not in prop_index and dv.value in (True, False) and dv.status in STATUS_RANK and STATUS_RANK[dv.status] >= rank:
                    out[pid] = bool(dv.value)
        return out
    out = {}
    for pid, dv in row.derivations.items():
        if dv.value in (True, False) and dv.status in STATUS_RANK and STATUS_RANK[dv.status] >= rank:
            out[pid] = bool(dv.value)
    return out


def all_space_profiles(
    content: Content,
    *,
    min_status: str = "lean",
    assume: Sequence[str] = (),
) -> dict[str, dict[str, bool]]:
    """Compute verified property boolean maps for all canonical spaces."""
    from .content import prefetch_space_rows

    assume_fs = frozenset(assume)
    sids = [sid for sid in sorted(content.spaces) if set(content.spaces[sid].requires) <= assume_fs]
    if not assume_fs:
        prefetch_space_rows(content, sids)
    profiles: dict[str, dict[str, bool]] = {}
    for sid in sids:
        row = space_row(content, sid, axioms=assume_fs)
        profiles[sid] = _row_bool_map(row, min_status=min_status)
    return profiles


def _property_scope(
    content: Content,
    *,
    study: str | None = None,
    properties: Sequence[str] = (),
    include_secondary: bool = False,
) -> list[str]:
    if properties:
        unknown = [p for p in properties if p not in content.properties]
        if unknown:
            raise ValueError(f"unknown properties: {', '.join(unknown)}")
        return list(properties)
    if study:
        if study not in content.slices:
            raise ValueError(f"unknown study: {study}")
        return list(content.slices[study].properties)
    return [
        pid
        for pid, prop in sorted(content.properties.items())
        if include_secondary or prop.main
    ]


# ---------------------------------------------------------------------------
# 1. Nearest spaces
# ---------------------------------------------------------------------------

@dataclass
class NeighborMatch:
    space_id: str
    space_name: str
    hamming_distance: int
    shared_count: int
    unknown_count: int
    rarity_score: float
    differences: list[dict[str, Any]]
    shared_rare_properties: list[str]

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


def find_nearest_spaces(
    content: Content,
    target_profile: Mapping[str, bool],
    *,
    exclude_space: str | None = None,
    scope: Sequence[str] | None = None,
    min_status: str = "lean",
    assume: Sequence[str] = (),
    limit: int = 15,
    max_distance: int | None = None,
) -> list[NeighborMatch]:
    """Find spaces closest to ``target_profile`` by Hamming distance and rare-property overlap."""
    profiles = all_space_profiles(content, min_status=min_status, assume=assume)
    props = list(scope) if scope is not None else sorted(target_profile.keys())

    # Inverse-frequency weights for (prop, sign) pairs across all spaces
    total_spaces = max(len(profiles), 1)
    freq: dict[tuple[str, bool], int] = {}
    for prof in profiles.values():
        for p in props:
            if p in prof:
                key = (p, prof[p])
                freq[key] = freq.get(key, 0) + 1

    def rarity(p: str, v: bool) -> float:
        c = freq.get((p, v), 1)
        return math.log2((total_spaces + 1) / (c + 0.5))

    matches: list[NeighborMatch] = []
    for sid, prof in profiles.items():
        if sid == exclude_space:
            continue
        diffs: list[dict[str, Any]] = []
        shared_rare: list[tuple[float, str]] = []
        shared_count = 0
        unknown_count = 0
        rarity_sum = 0.0

        for p in props:
            if p not in target_profile:
                continue
            tv = target_profile[p]
            if p not in prof:
                unknown_count += 1
                continue
            cv = prof[p]
            if tv == cv:
                shared_count += 1
                w = rarity(p, tv)
                rarity_sum += w
                if w >= 2.0:
                    shared_rare.append((w, ("" if tv else "~") + p))
            else:
                diffs.append({"property": p, "target": tv, "neighbor": cv})

        if max_distance is not None and len(diffs) > max_distance:
            continue

        shared_rare.sort(key=lambda x: (-x[0], x[1]))
        matches.append(
            NeighborMatch(
                space_id=sid,
                space_name=content.spaces[sid].name,
                hamming_distance=len(diffs),
                shared_count=shared_count,
                unknown_count=unknown_count,
                rarity_score=round(rarity_sum, 3),
                differences=diffs,
                shared_rare_properties=[lbl for _, lbl in shared_rare[:6]],
            )
        )

    matches.sort(
        key=lambda m: (m.hamming_distance, -m.rarity_score, m.unknown_count, m.space_id)
    )
    return matches[:limit]


# ---------------------------------------------------------------------------
# 2. What-If Impact Oracle
# ---------------------------------------------------------------------------

def parse_implication_text(
    content: Content,
    text: str,
) -> tuple[tuple[tuple[str, bool], ...], tuple[str, bool] | None]:
    """Parse ``'a, ~b => c'`` or ``'a, ~b => False'`` into ``(hypotheses, conclusion)``."""
    if "=>" in text:
        lhs_s, rhs_s = text.split("=>", 1)
    elif "->" in text:
        lhs_s, rhs_s = text.split("->", 1)
    else:
        raise ValueError("implication must contain '=>' (e.g. 'normal, separable => lindelof')")

    hyps = parse_assignment(content, lhs_s) if lhs_s.strip() else ()
    rhs_clean = rhs_s.strip()
    if rhs_clean.lower() in ("false", "bot", "⊥", ""):
        concl = None
    else:
        rhs_lits = parse_assignment(content, rhs_clean)
        if len(rhs_lits) != 1:
            raise ValueError("implication conclusion must be a single literal or 'False'")
        concl = rhs_lits[0]
    return hyps, concl


def what_if_implication(
    content: Content,
    hypotheses: Sequence[tuple[str, bool]],
    conclusion: tuple[str, bool] | None,
    *,
    min_status: str = "lean",
    assume: Sequence[str] = (),
    study: str | None = None,
) -> dict[str, Any]:
    """Check consistency, redundancy, and impact of a hypothetical implication."""
    profiles = all_space_profiles(content, min_status=min_status, assume=assume)

    # 1. Counterexample check against canonical spaces
    counterexamples: list[dict[str, str]] = []
    for sid, prof in profiles.items():
        if all(prof.get(p) is v for p, v in hypotheses):
            if conclusion is None:
                counterexamples.append({"space": sid, "name": content.spaces[sid].name})
            else:
                cp, cv = conclusion
                if prof.get(cp) is (not cv):
                    counterexamples.append({"space": sid, "name": content.spaces[sid].name})

    # 2. SAT entailment check
    refutations = Refutations(content, assume)
    try:
        neg_query = list(hypotheses)
        if conclusion is not None:
            neg_query.append((conclusion[0], not conclusion[1]))
        sat_core = refutations.refute(neg_query)
    finally:
        refutations.close()

    # 3. Impact on currently-unknown space cells (direct firing + contrapositive firing)
    clause_lits: list[tuple[str, bool]] = [(p, not v) for p, v in hypotheses]
    if conclusion is not None:
        clause_lits.append(conclusion)

    newly_deduced_cells: list[dict[str, Any]] = []
    for sid, prof in profiles.items():
        # Unit propagation on this single clause: if all-but-one literals are falsified and
        # the remaining literal's property is currently unknown, this clause resolves that cell!
        unknown_lits = []
        satisfied = False
        for p, v in clause_lits:
            cur = prof.get(p)
            if cur is v:
                satisfied = True
                break
            if cur is None:
                unknown_lits.append((p, v))
        if not satisfied and len(unknown_lits) == 1:
            p, v = unknown_lits[0]
            newly_deduced_cells.append(
                {"space": sid, "property": p, "implied_value": v}
            )

    # 4. Study-level check (optional)
    study_impact: dict[str, Any] | None = None
    if study:
        if study not in content.slices:
            raise ValueError(f"unknown study: {study}")
        sl = content.slices[study]
        sl_props = set(sl.properties)
        all_in_study = all(p in sl_props for p, _ in clause_lits)
        study_impact = {
            "study": study,
            "all_literals_in_study": all_in_study,
            "eliminates_consistent_patterns": sat_core is None and not counterexamples,
        }

    if counterexamples:
        verdict = "refuted"
    elif sat_core is not None:
        verdict = "already_entailed"
    else:
        verdict = "consistent_and_novel"

    return {
        "verdict": verdict,
        "hypotheses": [[p, v] for p, v in hypotheses],
        "conclusion": list(conclusion) if conclusion else None,
        "counterexample_count": len(counterexamples),
        "counterexamples": counterexamples[:20],
        "entailment_core": sat_core,
        "newly_deduced_space_cells_count": len(newly_deduced_cells),
        "newly_deduced_space_cells": newly_deduced_cells[:30],
        "study_impact": study_impact,
    }


def parse_transfer_text(
    content: Content,
    text: str,
) -> tuple[str, tuple[tuple[str, str, bool], ...], tuple[str, str, bool]]:
    """Parse ``'op: p1, ~p2 => q'`` or ``'product: arg1=normal, arg2=compact => result=normal'``.

    Returns ``(operator_id, premises_as_(role, prop, val), conclusion_as_(role, prop, val))``.
    """
    if ":" not in text or "=>" not in text:
        raise ValueError("transfer rule must look like 'operator: premise => conclusion'")
    op_part, rest = text.split(":", 1)
    op_id = op_part.strip()
    if op_id not in content.operators:
        raise ValueError(f"unknown operator: {op_id}")
    op = content.operators[op_id]
    lhs_s, rhs_s = rest.split("=>", 1)

    def parse_role_lit(tok: str, default_role: str) -> tuple[str, str, bool]:
        tok = tok.strip()
        if "=" in tok:
            role, lit_s = tok.split("=", 1)
            role = role.strip()
        else:
            role, lit_s = default_role, tok
        if role not in ("result", "all", *(f"arg{i}" for i in range(1, op.arity + 1))):
            raise ValueError(f"invalid role {role!r} for {op_id} (arity {op.arity})")
        parsed = parse_assignment(content, lit_s)
        if len(parsed) != 1:
            raise ValueError(f"expected single literal in {tok!r}")
        p, v = parsed[0]
        return (role, p, v)

    premises: list[tuple[str, str, bool]] = []
    if lhs_s.strip():
        for raw in lhs_s.split(","):
            if not raw.strip():
                continue
            r, p, v = parse_role_lit(raw, "arg1" if op.arity == 1 else "all")
            if r == "all":
                for i in range(1, op.arity + 1):
                    premises.append((f"arg{i}", p, v))
            else:
                premises.append((r, p, v))

    concl = parse_role_lit(rhs_s, "result")
    if concl[0] == "all":
        raise ValueError("conclusion role cannot be 'all'; use 'result' or 'arg1'/'arg2'")
    return op_id, tuple(premises), concl


def what_if_transfer(
    content: Content,
    operator_id: str,
    premises: Sequence[tuple[str, str, bool]],
    conclusion: tuple[str, str, bool],
    *,
    min_status: str = "lean",
    assume: Sequence[str] = (),
) -> dict[str, Any]:
    """Test a hypothetical operator transfer rule against all recorded constructed spaces."""
    if operator_id not in content.operators:
        raise ValueError(f"unknown operator: {operator_id}")
    op = content.operators[operator_id]
    assume_fs = frozenset(assume)
    profiles = all_space_profiles(content, min_status=min_status, assume=assume)

    counterexamples: list[dict[str, Any]] = []
    confirmations: list[dict[str, Any]] = []
    newly_unlocked: list[dict[str, Any]] = []

    # Check every canonical space defined via this operator
    for sid, sp in sorted(content.spaces.items()):
        if sp.operator != operator_id:
            continue
        if sid not in profiles:
            continue
        args = sp.args
        if len(args) != op.arity:
            continue
        role_maps: dict[str, dict[str, bool]] = {"result": profiles[sid]}
        missing_arg = False
        for idx, arg_expr in enumerate(args, 1):
            if isinstance(arg_expr, str) and arg_expr in profiles:
                role_maps[f"arg{idx}"] = profiles[arg_expr]
            else:
                try:
                    ev = evaluate(content, parse_expr(str(arg_expr)), axioms=assume_fs)
                    role_maps[f"arg{idx}"] = _row_bool_map(ev, min_status=min_status)
                except Exception:
                    missing_arg = True
                    break
        if missing_arg:
            continue

        if all(role_maps[r].get(p) is v for r, p, v in premises):
            cr, cp, cv = conclusion
            actual = role_maps[cr].get(cp)
            if actual is (not cv):
                counterexamples.append({"space": sid, "args": list(args)})
            elif actual is cv:
                confirmations.append({"space": sid, "args": list(args)})
            else:
                newly_unlocked.append({"space": sid, "args": list(args), "target_role": cr, "property": cp, "value": cv})

    # Also estimate unary reach over all base spaces (for arity-1 forward rules)
    unary_reach_new = 0
    if op.arity == 1 and conclusion[0] == "result" and all(r == "arg1" for r, _, _ in premises):
        cp, cv = conclusion[1], conclusion[2]
        for sid, prof in profiles.items():
            if not all(prof.get(p) is v for _, p, v in premises):
                continue
            try:
                ev = evaluate(content, (operator_id, (sid,)), axioms=assume_fs)
                rmap = _row_bool_map(ev, min_status=min_status)
                if cp not in rmap:
                    unary_reach_new += 1
                elif rmap[cp] is (not cv):
                    counterexamples.append({"recipe": f"{operator_id}({sid})", "args": [sid]})
            except Exception:
                continue

    verdict = "refuted" if counterexamples else ("supported" if confirmations else "untested_consistent")
    return {
        "verdict": verdict,
        "operator": operator_id,
        "premises": [list(x) for x in premises],
        "conclusion": list(conclusion),
        "counterexample_count": len(counterexamples),
        "counterexamples": counterexamples[:20],
        "confirmation_count": len(confirmations),
        "confirmations": confirmations[:20],
        "newly_unlocked_recorded_spaces": newly_unlocked[:20],
        "unary_base_spaces_gaining_new_fact": unary_reach_new,
    }


# ---------------------------------------------------------------------------
# 3. Cross-Join: Target / Frontier × Literature Index × Lean Index
# ---------------------------------------------------------------------------

def _load_literature_entries(lit_dir: Path = LIT_INDEX_DIR) -> list[dict[str, Any]]:
    if not lit_dir.is_dir():
        return []
    entries: list[dict[str, Any]] = []
    for p in sorted(lit_dir.glob("*.json")):
        try:
            data = json.loads(p.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        for e in data.get("entries", []) or []:
            if isinstance(e, dict):
                entries.append(e)
    return entries


def _canonical_to_pibase_query(
    content: Content,
    assignment: Sequence[tuple[str, bool]],
) -> tuple[set[str], list[str]]:
    """Translate canonical signed property literals to π-Base signed UIDs."""
    pb_lits: set[str] = set()
    unmapped: list[str] = []
    for pid, val in assignment:
        prop = content.properties.get(pid)
        pb = prop.pibase_literal if prop else None
        if pb is None:
            unmapped.append(("" if val else "~") + pid)
            continue
        uid, same_sign = pb
        effective = val if same_sign else (not val)
        pb_lits.add(uid if effective else f"~{uid}")
    return pb_lits, unmapped


def _opposite_pb(lit: str) -> str:
    return lit[1:] if lit.startswith("~") else f"~{lit}"


def _match_lit_entry(entry: Mapping[str, Any], pb_query: set[str]) -> dict[str, Any] | None:
    """Lightweight match against a ``notes/literature-index`` entry (mirrors ``literature_index.match``)."""
    props = set(entry.get("properties") or ())
    reqs = set(entry.get("requires") or ())
    enss = set(entry.get("ensures") or ())
    mentioned = props | reqs | enss
    overlap = pb_query & mentioned
    kind = entry.get("kind", "")
    relation, rank = "related", 3

    if kind == "existence":
        if any(_opposite_pb(x) in props for x in pb_query):
            return None
        if pb_query and pb_query <= props:
            relation, rank = "witness-lead", 0
    elif kind == "nonexistence":
        if props and props <= pb_query:
            relation, rank = "obstruction-lead", 0
    elif kind in ("implication", "equivalence"):
        dirs = [(reqs, enss)]
        if kind == "equivalence":
            dirs.append((enss, reqs))
        for prems, concls in dirs:
            if not prems and entry.get("mapping") != "complete":
                continue
            if concls and prems <= pb_query:
                if any(_opposite_pb(x) in pb_query for x in concls):
                    relation, rank = "obstruction-lead", 0
                    break
                if prems or (pb_query & concls):
                    relation, rank = "consequence-lead", min(rank, 1)
    elif kind == "open-question" and overlap:
        relation, rank = "historical-question", 2
    elif kind == "independence" and pb_query and pb_query <= props:
        relation, rank = "independence-reference", 1

    if pb_query and not overlap and rank == 3:
        return None
    return {
        "relation": relation,
        "rank": rank,
        "overlap": len(overlap),
        "id": entry.get("id"),
        "source": entry.get("source"),
        "locator": entry.get("locator"),
        "title": entry.get("title"),
        "kind": kind,
        "statement": entry.get("statement", "")[:260],
        "assumptions": entry.get("assumptions", []),
    }


def cross_join_target(
    content: Content,
    assignment: Sequence[tuple[str, bool]],
    *,
    lean_index: LeanIndex | None = None,
    registry: ConceptRegistry | None = None,
    lit_entries: Sequence[dict[str, Any]] | None = None,
    lit_limit: int = 10,
    lean_limit: int = 10,
    space_limit: int = 5,
) -> dict[str, Any]:
    """Cross-join a target property assignment against literature, Lean declarations, and nearest spaces."""
    if registry is None:
        registry = ConceptRegistry.load(content=content)
    if lit_entries is None:
        lit_entries = _load_literature_entries()

    pb_query, unmapped = _canonical_to_pibase_query(content, assignment)
    lit_hits: list[dict[str, Any]] = []
    if pb_query:
        for e in lit_entries:
            m = _match_lit_entry(e, pb_query)
            if m is not None:
                lit_hits.append(m)
        lit_hits.sort(key=lambda x: (x["rank"], -x["overlap"], str(x["id"])))

    # Lean index search: find declarations mentioning >= 2 target concepts (or all if 1)
    lean_hits: list[dict[str, Any]] = []
    if lean_index is not None:
        target_props = [p for p, _ in assignment]
        expanded = {p: registry.expand_lean_patterns(p) for p in target_props}
        scored: list[tuple[int, int, Any]] = []
        min_match = min(2, len(target_props))
        for d in lean_index.declarations:
            if d.kind not in ("theorem", "lemma", "instance", "def", "structure", "class"):
                continue
            hay = f"{d.signature} {' '.join(d.context_variables)}".lower()
            matched_props = [
                p for p, pats in expanded.items() if any(pat.lower() in hay for pat in pats if pat)
            ]
            if len(matched_props) >= min_match:
                tier_rank = {"textbook": 0, "canonical": 1, "wip": 2}.get(d.tier, 3)
                scored.append((-len(matched_props), tier_rank, (d, matched_props)))
        scored.sort(key=lambda item: (item[0], item[1], item[2][0].module, item[2][0].line))
        for _, _, (d, mprops) in scored[:lean_limit]:
            lean_hits.append(
                {
                    "name": d.name,
                    "kind": d.kind,
                    "tier": d.tier,
                    "book": d.book,
                    "path": d.path,
                    "line": d.line,
                    "matched_properties": mprops,
                    "signature": d.signature[:220],
                }
            )

    # Nearest spaces to this partial target
    target_map = dict(assignment)
    nearest = find_nearest_spaces(
        content,
        target_map,
        scope=list(target_map.keys()),
        limit=space_limit,
    )

    return {
        "query": [("" if v else "~") + p for p, v in assignment],
        "unmapped_for_pibase": unmapped,
        "nearest_spaces": [n.to_dict() for n in nearest],
        "literature_leads_total": len(lit_hits),
        "literature_leads": lit_hits[:lit_limit],
        "lean_leads": lean_hits,
    }


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.neighborhood",
        description="Explore nearest spaces, test what-if theorems/transfers, and cross-join with literature & Lean.",
    )
    parser.add_argument("--content-dir", type=Path, default=CONTENT_DIR)
    parser.add_argument("--assume", action="append", default=[], help="Axiom IDs to assume")
    parser.add_argument("--format", choices=("text", "json"), default="text")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_near = sub.add_parser("nearest", help="Find spaces closest to a space, recipe, or partial assignment")
    grp = p_near.add_mutually_exclusive_group(required=True)
    grp.add_argument("--space", help="Canonical space ID")
    grp.add_argument("--recipe", help="Construction recipe, e.g. 'product(sorgenfrey-line,sorgenfrey-line)'")
    grp.add_argument("--profile", help="Partial assignment, e.g. 'connected,~path-connected,metrizable'")
    p_near.add_argument("--study", help="Restrict comparison to a study's properties")
    p_near.add_argument("--properties", help="Comma-separated property IDs")
    p_near.add_argument("--limit", type=int, default=15)
    p_near.add_argument("--max-distance", type=int)

    p_wi = sub.add_parser("what-if", help="Check consistency, redundancy, and impact of a hypothetical theorem")
    wi_grp = p_wi.add_mutually_exclusive_group(required=True)
    wi_grp.add_argument("--implication", help="Implication like 'normal, separable => lindelof' or 'a, b => False'")
    wi_grp.add_argument("--transfer", help="Transfer rule like 'uniform-cone: normal => paracompact'")
    p_wi.add_argument("--study", help="Check impact against a named study")

    p_cj = sub.add_parser("cross-join", help="Intersect a target assignment with literature index, Lean index, and spaces")
    p_cj.add_argument("--query", required=True, help="Comma-separated signed canonical properties")
    p_cj.add_argument("--cache", type=Path, default=DEFAULT_CACHE)
    p_cj.add_argument("--lean-root", type=Path, default=LEAN_ROOT)
    p_cj.add_argument("--lit-limit", type=int, default=10)
    p_cj.add_argument("--lean-limit", type=int, default=10)
    p_cj.add_argument("--no-lean", action="store_true")

    args = parser.parse_args(argv)
    content = load_content(args.content_dir)

    if args.cmd == "nearest":
        prop_list = [p.strip() for p in args.properties.split(",") if p.strip()] if args.properties else ()
        exclude = None
        if args.space:
            if args.space not in content.spaces:
                raise SystemExit(f"unknown space: {args.space}")
            exclude = args.space
            scope = _property_scope(content, study=args.study, properties=prop_list)
            row = space_row(content, args.space, axioms=frozenset(args.assume))
            target = _row_bool_map(row, min_status="lean")
        elif args.recipe:
            scope = _property_scope(content, study=args.study, properties=prop_list)
            row = evaluate(content, parse_expr(args.recipe), axioms=frozenset(args.assume))
            target = _row_bool_map(row, min_status="lean")
        else:
            parsed = parse_assignment(content, args.profile)
            target = dict(parsed)
            scope = list(target.keys()) if not (args.study or prop_list) else _property_scope(
                content, study=args.study, properties=prop_list
            )

        matches = find_nearest_spaces(
            content,
            target,
            exclude_space=exclude,
            scope=scope,
            assume=args.assume,
            limit=args.limit,
            max_distance=args.max_distance,
        )
        if args.format == "json":
            print(json.dumps([m.to_dict() for m in matches], indent=2))
        else:
            for m in matches:
                diff_s = ", ".join(
                    f"{d['property']}({'T' if d['target'] else 'F'}→{'T' if d['neighbor'] else 'F'})"
                    for d in m.differences
                )
                rare_s = f"  rare: {', '.join(m.shared_rare_properties)}" if m.shared_rare_properties else ""
                print(
                    f"d={m.hamming_distance:2d}  {m.space_id} ({m.space_name}) "
                    f"[shared={m.shared_count}, unk={m.unknown_count}, rarity={m.rarity_score}]{rare_s}"
                )
                if diff_s:
                    print(f"      diffs: {diff_s}")
        return 0

    if args.cmd == "what-if":
        if args.implication:
            hyps, concl = parse_implication_text(content, args.implication)
            res = what_if_implication(content, hyps, concl, assume=args.assume, study=args.study)
        else:
            op_id, prems, concl = parse_transfer_text(content, args.transfer)
            res = what_if_transfer(content, op_id, prems, concl, assume=args.assume)
        if args.format == "json":
            print(json.dumps(res, indent=2))
        else:
            print(f"Verdict: {res['verdict']}")
            if "counterexample_count" in res and res["counterexample_count"]:
                print(f"  Counterexamples ({res['counterexample_count']}): {res['counterexamples'][:5]}")
            if res.get("entailment_core"):
                print(f"  Already entailed by SAT core: {res['entailment_core']}")
            if "newly_deduced_space_cells_count" in res:
                print(f"  Newly deduced unknown space cells: {res['newly_deduced_space_cells_count']}")
                for cell in res["newly_deduced_space_cells"][:10]:
                    print(f"    - {cell['space']}.{cell['property']} = {cell['implied_value']}")
            if "confirmation_count" in res:
                print(
                    f"  Confirmations: {res['confirmation_count']}, "
                    f"newly unlocked recorded spaces: {len(res['newly_unlocked_recorded_spaces'])}, "
                    f"unary base reach: {res['unary_base_spaces_gaining_new_fact']}"
                )
        return 0

    if args.cmd == "cross-join":
        assignment = parse_assignment(content, args.query)
        lean_idx = None if args.no_lean else LeanIndex.build(
            lean_root=args.lean_root, cache_path=args.cache
        )
        res = cross_join_target(
            content,
            assignment,
            lean_index=lean_idx,
            lit_limit=args.lit_limit,
            lean_limit=args.lean_limit,
        )
        if args.format == "json":
            print(json.dumps(res, indent=2))
        else:
            print(f"Cross-join for: {', '.join(res['query'])}")
            print(f"Nearest spaces ({len(res['nearest_spaces'])}):")
            for sp in res["nearest_spaces"]:
                print(f"  d={sp['hamming_distance']}  {sp['space_id']} ({sp['space_name']})")
            print(f"Literature leads ({res['literature_leads_total']} total, showing {len(res['literature_leads'])}):")
            for l in res["literature_leads"]:
                print(f"  [{l['relation']}] {l['source']} {l['locator']} — {l['title']}: {l['statement'][:140]}")
            print(f"Lean declaration leads ({len(res['lean_leads'])}):")
            for d in res["lean_leads"]:
                print(f"  [{d['tier']}] {d['name']} ({d['path']}:{d['line']}) matches {d['matched_properties']}")
                print(f"      {d['signature'][:160]}")
        return 0

    return 1


if __name__ == "__main__":
    raise SystemExit(main())
