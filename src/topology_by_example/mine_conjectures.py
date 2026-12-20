"""Conjecture mining for operator transfer rules and single-space implications.

Implements two theorem-mining modes with an optional Lakatosian construction-refutation loop:

* **Transfer-rule mining** (:func:`mine_transfer_conjectures`): examines all recorded
  constructed instances of each operator (unary or binary), filters out rules already
  entailed by a Role-SAT encoding of all canonical implication and transfer theorems,
  removes any rule refuted by a recorded instance, and ranks surviving candidate
  preservation, creation, and reverse-reflection rules by confirmation support and how
  many unknown facts they would unlock.
* **Implication mining** (:func:`mine_implication_conjectures`): over a study, property
  group, or custom property list, mines minimal unrefuted, unentailed candidate
  implications ``H_1 ∧ ... ∧ H_k => C`` (up to ``max_premises``), optionally running
  bounded :class:`ConstructionSearch` (``--try-refute``) to automatically refute false
  conjectures with composite counterexample recipes, and optionally annotating leads
  against π-Base (``--sources``).
"""

from __future__ import annotations

import argparse
from dataclasses import asdict, dataclass, field
from itertools import combinations
import json
from pathlib import Path
from typing import Any, Mapping, Sequence

from pysat.solvers import Solver
from .yaml_load import safe_load_yaml

from .construct import ConstructionSearch, Refutations
from .content import (
    CONTENT_DIR,
    Content,
    STATUS_RANK,
    established_conditions,
    evaluate,
    induced_implications,
    load_content,
    parse_expr,
)
from .neighborhood import _row_bool_map, all_space_profiles
from .sharpness import _load_pibase_space_rows


def _fmt_lit(p: str, v: bool) -> str:
    return p if v else f"~{p}"


# ---------------------------------------------------------------------------
# Role-SAT solver for operator transfer entailment
# ---------------------------------------------------------------------------

class OperatorRoleSAT:
    """SAT encoding over ``(role, property)`` variables for one operator."""

    def __init__(self, content: Content, operator_id: str, assume: Sequence[str] = ()):
        self.content = content
        self.operator_id = operator_id
        self.op = content.operators[operator_id]
        self.roles = ("result", *(f"arg{i}" for i in range(1, self.op.arity + 1)))
        self.solver = Solver(name="g4")
        self.vars: dict[tuple[str, str], int] = {}
        axioms = set(assume)

        for role in self.roles:
            for pid in content.properties:
                self.vars[(role, pid)] = len(self.vars) + 1
            for cid in content.conditions:
                self.vars[(role, "?" + cid)] = len(self.vars) + 1

        # Add canonical implication clauses for every role
        impls = [
            t
            for t in list(content.theorems.values()) + induced_implications(content, assume)
            if t.kind == "implication" and t.status == "lean" and set(t.axioms) <= axioms
        ]
        for role in self.roles:
            for thm in impls:
                clause = [self.lit(role, p, v) for p, v in thm.implication_clause()]
                clause += [-self.vars[(role, "?" + cid)] for _, cid in thm.conditions]
                self.solver.add_clause(clause)
            for cid, cond in content.conditions.items():
                for p, v in cond.implied_by:
                    if p in content.properties:
                        self.solver.add_clause(
                            [-self.lit(role, p, v), self.vars[(role, "?" + cid)]]
                        )

        # Add canonical transfer clauses for this operator
        for thm in content.theorems.values():
            if (
                thm.kind != "transfer"
                or thm.operator != operator_id
                or thm.status != "lean"
                or not set(thm.axioms) <= axioms
            ):
                continue
            for cl in thm.clauses:
                sat_cl = [self.lit(role, p, v) for role, p, v in cl]
                for role, cid in thm.clause_conditions(cl):
                    if role is not None and (role, "?" + cid) in self.vars:
                        sat_cl.append(-self.vars[(role, "?" + cid)])
                self.solver.add_clause(sat_cl)

    def lit(self, role: str, prop: str, val: bool) -> int:
        n = self.vars[(role, prop)]
        return n if val else -n

    def entails(
        self,
        premises: Sequence[tuple[str, str, bool]],
        conclusion: tuple[str, str, bool],
        *,
        assume_conditions: Sequence[tuple[str, str]] = (),
    ) -> bool:
        """Return True iff ``premises ∧ assume_conditions => conclusion`` is entailed."""
        assumptions = [self.lit(r, p, v) for r, p, v in premises]
        cr, cp, cv = conclusion
        assumptions.append(self.lit(cr, cp, not cv))
        for role, cid in assume_conditions:
            if (role, "?" + cid) in self.vars:
                assumptions.append(self.vars[(role, "?" + cid)])
        return not self.solver.solve(assumptions=assumptions)

    def close(self) -> None:
        self.solver.delete()


# ---------------------------------------------------------------------------
# 1. Operator Transfer-Rule Mining
# ---------------------------------------------------------------------------

@dataclass
class TransferConjecture:
    operator: str
    direction: str  # creation | forward | forward-both | reverse
    premises: list[list[Any]]  # [role, prop, bool]
    conclusion: list[Any]  # [role, prop, bool]
    statement: str
    support_count: int
    support_spaces: list[str]
    unlocks_recorded_count: int
    unary_base_unlock_count: int = 0
    assumed_conditions: list[list[str]] = field(default_factory=list)

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


def _fmt_role_lit(r: str, p: str, v: bool) -> str:
    return f"{r}.{_fmt_lit(p, v)}"


def _collect_operator_instances(
    content: Content,
    operator_id: str,
    profiles: Mapping[str, Mapping[str, bool]],
    *,
    min_status: str = "lean",
    assume: Sequence[str] = (),
) -> list[tuple[str, dict[str, dict[str, bool]], dict[str, set[str]]]]:
    """Collect ``(space_id, role_profiles, role_conditions)`` for recorded spaces of ``operator_id``."""
    op = content.operators[operator_id]
    assume_fs = frozenset(assume)
    min_rank = STATUS_RANK[min_status]
    instances: list[tuple[str, dict[str, dict[str, bool]], dict[str, set[str]]]] = []

    for sid, sp in sorted(content.spaces.items()):
        if sp.operator != operator_id or sid not in profiles or len(sp.args) != op.arity:
            continue
        rmap: dict[str, dict[str, bool]] = {"result": dict(profiles[sid])}
        rcond: dict[str, set[str]] = {
            "result": {
                cid
                for cid, st in established_conditions(content, sid).items()
                if st in STATUS_RANK and STATUS_RANK[st] >= min_rank
            }
        }
        ok = True
        for idx, arg_expr in enumerate(sp.args, 1):
            role = f"arg{idx}"
            if isinstance(arg_expr, str) and arg_expr in profiles:
                rmap[role] = dict(profiles[arg_expr])
                rcond[role] = {
                    cid
                    for cid, st in established_conditions(content, arg_expr).items()
                    if st in STATUS_RANK and STATUS_RANK[st] >= min_rank
                }
            else:
                try:
                    ev = evaluate(content, parse_expr(str(arg_expr)), axioms=assume_fs)
                    rmap[role] = _row_bool_map(ev, min_status=min_status)
                    rcond[role] = set()
                except Exception:
                    ok = False
                    break
        if ok:
            instances.append((sid, rmap, rcond))
    return instances


def _collect_probe_instances(
    content: Content,
    operator_id: str,
    profiles: Mapping[str, Mapping[str, bool]],
    *,
    min_status: str = "lean",
    assume: Sequence[str] = (),
    max_binary_probes: int = 12,
) -> list[tuple[str, dict[str, dict[str, bool]], dict[str, set[str]]]]:
    """Evaluate ``operator_id`` on diverse base spaces to cheaply refute false transfer rules."""
    op = content.operators[operator_id]
    assume_fs = frozenset(assume)
    min_rank = STATUS_RANK[min_status]
    probes: list[tuple[str, dict[str, dict[str, bool]], dict[str, set[str]]]] = []

    base_conds = {
        sid: {
            cid
            for cid, st in established_conditions(content, sid).items()
            if st in STATUS_RANK and STATUS_RANK[st] >= min_rank
        }
        for sid in profiles
    }

    if op.arity == 1:
        for sid, prof in profiles.items():
            try:
                ev = evaluate(content, (operator_id, (sid,)), axioms=assume_fs)
                rmap = _row_bool_map(ev, min_status=min_status)
            except Exception:
                continue
            probes.append(
                (
                    f"{operator_id}({sid})",
                    {"result": rmap, "arg1": dict(prof)},
                    {"result": set(), "arg1": base_conds[sid]},
                )
            )
    elif op.arity == 2:
        # Pick a compact diverse set of canonical spaces (preferring classic finite/metric/weird ones)
        preferred = [
            "empty-space", "one-point-space", "sierpinski-space", "indiscrete-pair",
            "real-line", "rationals", "cantor-set", "sorgenfrey-line", "omega-one",
            "discrete-two", "cofinite-nat", "long-ray",
        ]
        chosen = [s for s in preferred if s in profiles]
        if len(chosen) < max_binary_probes:
            for s in sorted(profiles):
                if s not in chosen:
                    chosen.append(s)
                if len(chosen) >= max_binary_probes:
                    break
        chosen = chosen[:max_binary_probes]
        for s1 in chosen:
            for s2 in chosen:
                try:
                    ev = evaluate(content, (operator_id, (s1, s2)), axioms=assume_fs)
                    rmap = _row_bool_map(ev, min_status=min_status)
                except Exception:
                    continue
                probes.append(
                    (
                        f"{operator_id}({s1},{s2})",
                        {"result": rmap, "arg1": dict(profiles[s1]), "arg2": dict(profiles[s2])},
                        {"result": set(), "arg1": base_conds[s1], "arg2": base_conds[s2]},
                    )
                )
    return probes


def mine_transfer_conjectures(
    content: Content,
    *,
    operators: Sequence[str] = (),
    properties: Sequence[str] = (),
    assume: Sequence[str] = (),
    min_support: int = 2,
    include_negations: bool = True,
    same_property_only: bool = False,
    include_secondary: bool = False,
    use_probes_when_unrecorded: bool = True,
    limit_per_operator: int = 40,
) -> dict[str, Any]:
    """Mine candidate transfer rules for one or all non-stub operators."""
    profiles = all_space_profiles(content, min_status="lean", assume=assume)
    op_ids = list(operators) if operators else [
        oid for oid, op in sorted(content.operators.items()) if not op.stub
    ]
    for oid in op_ids:
        if oid not in content.operators:
            raise ValueError(f"unknown operator: {oid}")

    prop_ids = list(properties) if properties else [
        pid for pid, p in sorted(content.properties.items()) if include_secondary or p.main
    ]
    signs = (True, False) if include_negations else (True,)
    results_by_op: dict[str, Any] = {}
    all_conjectures: list[TransferConjecture] = []

    for oid in op_ids:
        op = content.operators[oid]
        instances = _collect_operator_instances(content, oid, profiles, assume=assume)
        probes = _collect_probe_instances(content, oid, profiles, assume=assume)
        support_pool = instances if instances else (probes if use_probes_when_unrecorded else [])
        if not support_pool:
            results_by_op[oid] = {"recorded_instances": 0, "probe_instances": len(probes), "conjectures": []}
            continue
        refute_probes = probes if instances else ()

        role_sat = OperatorRoleSAT(content, oid, assume=assume)
        op_conjs: list[TransferConjecture] = []

        # Build candidate (direction, premises, conclusion, assumed_conds)
        candidates: list[
            tuple[str, tuple[tuple[str, str, bool], ...], tuple[str, str, bool], tuple[tuple[str, str], ...]]
        ] = []

        # (a) Unconditional result creation/destruction: => result.q
        if not same_property_only:
            for q in prop_ids:
                for qv in signs:
                    candidates.append(("creation", (), ("result", q, qv), ()))

        # (b) Preservation / 1-premise forward rules
        if op.arity == 1:
            for p in prop_ids:
                q_list = (p,) if same_property_only else prop_ids
                for pv in signs:
                    for q in q_list:
                        for qv in signs:
                            candidates.append(("forward", (("arg1", p, pv),), ("result", q, qv), ()))
            # Reverse (hereditary): result.q => arg1.p
            for q in prop_ids:
                p_list = (q,) if same_property_only else prop_ids
                for qv in signs:
                    for p in p_list:
                        for pv in signs:
                            candidates.append(("reverse", (("result", q, qv),), ("arg1", p, pv), ()))
        elif op.arity == 2:
            # Both-arguments preservation: arg1.p ∧ arg2.p => result.p (or result.q)
            for p in prop_ids:
                q_list = (p,) if same_property_only else prop_ids
                for pv in signs:
                    for q in q_list:
                        for qv in signs:
                            candidates.append(
                                ("forward-both", (("arg1", p, pv), ("arg2", p, pv)), ("result", q, qv), ())
                            )
            # Single-argument forward (e.g. one factor destroys a property)
            for p in prop_ids:
                q_list = (p,) if same_property_only else prop_ids
                for pv in signs:
                    for q in q_list:
                        for qv in signs:
                            candidates.append(("forward", (("arg1", p, pv),), ("result", q, qv), ()))
            # Reverse: result.q (with arg2 nonempty) => arg1.p
            for q in prop_ids:
                p_list = (q,) if same_property_only else prop_ids
                for qv in signs:
                    for p in p_list:
                        for pv in signs:
                            candidates.append(
                                ("reverse", (("result", q, qv),), ("arg1", p, pv), (("arg2", "nonempty"),))
                            )

        try:
            # Track unrefuted unconditional conclusions so we don't also emit redundant conditioned versions
            accepted_uncond: set[tuple[str, str, bool]] = set()

            for direction, prems, concl, conds in candidates:
                if direction != "creation" and concl in accepted_uncond:
                    continue

                # Evaluate against recorded instances AND evaluated base-space probes
                refuted = False
                support_sids: list[str] = []
                unlocks = 0
                cr, cp, cv = concl

                for sid, rmap, rcond in support_pool:
                    if conds and not all(cid in rcond.get(r, set()) for r, cid in conds):
                        continue
                    if not all(rmap[r].get(p) is v for r, p, v in prems):
                        continue
                    actual = rmap[cr].get(cp)
                    if actual is (not cv):
                        refuted = True
                        break
                    if actual is cv:
                        support_sids.append(sid)
                    else:
                        unlocks += 1

                if refuted or len(support_sids) < min_support:
                    continue

                # Refutation check against evaluated base-space probes (also counts probe unlocks!)
                probe_unlocks = 0
                for _, rmap, rcond in refute_probes:
                    if conds and not all(cid in rcond.get(r, set()) for r, cid in conds):
                        continue
                    if not all(rmap[r].get(p) is v for r, p, v in prems):
                        continue
                    actual = rmap[cr].get(cp)
                    if actual is (not cv):
                        refuted = True
                        break
                    if actual is None:
                        probe_unlocks += 1

                if refuted:
                    continue

                # Check Role-SAT entailment (removes already-known / implied transfer rules!)
                if role_sat.entails(prems, concl, assume_conditions=conds):
                    continue

                if direction == "creation":
                    accepted_uncond.add(concl)

                lhs = ", ".join(_fmt_role_lit(r, p, v) for r, p, v in prems)
                cond_s = ", ".join(f"{r}[{c}]" for r, c in conds)
                if cond_s:
                    lhs = f"{lhs}, {cond_s}" if lhs else cond_s
                rhs = _fmt_role_lit(cr, cp, cv)
                stmt = f"{oid}: {lhs} => {rhs}" if lhs else f"{oid}: => {rhs}"

                op_conjs.append(
                    TransferConjecture(
                        operator=oid,
                        direction=direction,
                        premises=[[r, p, v] for r, p, v in prems],
                        conclusion=[cr, cp, cv],
                        statement=stmt,
                        support_count=len(support_sids),
                        support_spaces=support_sids[:8],
                        unlocks_recorded_count=unlocks,
                        unary_base_unlock_count=probe_unlocks,
                        assumed_conditions=[[r, c] for r, c in conds],
                    )
                )
        finally:
            role_sat.close()

        # Prioritize: same-property preservation/reflection first, then highest unlock & support
        def _sort_key(c: TransferConjecture) -> tuple[Any, ...]:
            same_prop = any(pr[1] == c.conclusion[1] for pr in c.premises)
            return (
                0 if same_prop else (1 if c.direction == "creation" else 2),
                -(c.unlocks_recorded_count + min(c.unary_base_unlock_count, 50)),
                -c.support_count,
                len(c.premises),
                c.statement,
            )

        op_conjs.sort(key=_sort_key)
        kept = op_conjs[:limit_per_operator]
        results_by_op[oid] = {
            "recorded_instances": len(instances),
            "probe_instances": len(probes),
            "total_candidates": len(op_conjs),
            "conjectures": [c.to_dict() for c in kept],
        }
        all_conjectures.extend(kept)

    return {
        "operators": op_ids,
        "total_conjectures": len(all_conjectures),
        "by_operator": results_by_op,
    }


# ---------------------------------------------------------------------------
# 2. Single-Space Implication Conjecture Mining + Lakatosian Refutation
# ---------------------------------------------------------------------------

@dataclass
class ImplicationConjecture:
    hypotheses: list[list[Any]]
    conclusion: list[Any]
    statement: str
    support_count: int
    unknown_cell_unlocks: int
    status: str  # candidate | auto_refuted | pibase_refuted
    refutation_recipe: str | None = None
    pibase_counterexamples: list[str] = field(default_factory=list)

    def to_dict(self) -> dict[str, Any]:
        return asdict(self)


def _select_property_group(content: Content, group_id: str) -> list[str]:
    groups_file = content.root / "property-groups.yaml"
    if not groups_file.is_file():
        raise ValueError("content/property-groups.yaml not found")
    groups = safe_load_yaml(groups_file.read_text(encoding="utf-8")) or []
    for g in groups:
        if isinstance(g, dict) and g.get("id") == group_id:
            return list(g.get("properties") or ())
    raise ValueError(f"unknown property group: {group_id}")


def mine_implication_conjectures(
    content: Content,
    *,
    properties: Sequence[str],
    ambient: Sequence[str] = (),
    assume: Sequence[str] = (),
    max_premises: int = 2,
    min_support: int = 3,
    include_negated_premises: bool = False,
    include_negated_conclusions: bool = True,
    try_refute: bool = False,
    refute_steps: int = 500,
    use_sources: bool = False,
    limit: int = 50,
) -> dict[str, Any]:
    """Mine minimal unrefuted, unentailed implications over ``properties``.

    When ``ambient`` is non-empty, every candidate implication includes all ambient
    properties as standing positive hypotheses (e.g. ``compact, t2`` for the Compact
    Hausdorff study) and filters spaces/counterexamples accordingly.

    Optionally runs bounded :class:`ConstructionSearch` (``try_refute=True``) to
    automatically refute false conjectures with Lean-exportable counterexample recipes.
    """
    ambient_list = list(dict.fromkeys(ambient))
    prop_list = [p for p in dict.fromkeys(properties) if p not in ambient_list]
    unknown = [p for p in (*ambient_list, *prop_list) if p not in content.properties]
    if unknown:
        raise ValueError(f"unknown properties: {', '.join(unknown)}")

    ambient_lits: tuple[tuple[str, bool], ...] = tuple((a, True) for a in ambient_list)
    profiles = all_space_profiles(content, min_status="lean", assume=assume)
    # Precompute bitsets (Python ints) per signed literal for ultra-fast filtering!
    sids = sorted(profiles.keys())
    ambient_mask = (1 << len(sids)) - 1
    if ambient_lits:
        for a, v in ambient_lits:
            a_mask = 0
            for i, sid in enumerate(sids):
                if profiles[sid].get(a) is v:
                    a_mask |= 1 << i
            ambient_mask &= a_mask

    sid_bits: dict[tuple[str, bool], int] = {}
    sid_known: dict[str, int] = {}
    for p in prop_list:
        t_mask = 0
        f_mask = 0
        for i, sid in enumerate(sids):
            val = profiles[sid].get(p)
            if val is True:
                t_mask |= 1 << i
            elif val is False:
                f_mask |= 1 << i
        sid_bits[(p, True)] = t_mask
        sid_bits[(p, False)] = f_mask
        sid_known[p] = t_mask | f_mask

    prem_lits: list[tuple[str, bool]] = [
        (p, v)
        for p in prop_list
        for v in ((True, False) if include_negated_premises else (True,))
    ]
    concl_lits: list[tuple[str, bool]] = [
        (p, v)
        for p in prop_list
        for v in ((True, False) if include_negated_conclusions else (True,))
    ]

    refutations = Refutations(content, assume)
    pibase_rows = _load_pibase_space_rows(content) if use_sources else None
    searcher = ConstructionSearch(content, assume=assume) if try_refute else None

    # Track accepted/entailed premise sets per conclusion so we only emit minimal clauses
    minimal_prems_for_concl: dict[tuple[str, bool], list[frozenset[tuple[str, bool]]]] = {}
    mined: list[ImplicationConjecture] = []

    try:
        min_k = 0 if ambient_lits else 1
        for k in range(min_k, max_premises + 1):
            for prem_tuple in combinations(prem_lits, k):
                # No duplicate property in premises
                prem_props = {p for p, _ in prem_tuple}
                if len(prem_props) != k:
                    continue

                # Compute spaces satisfying ambient and all premises
                prem_mask = ambient_mask
                for lit in prem_tuple:
                    prem_mask &= sid_bits[lit]
                if prem_mask.bit_count() < min_support:
                    continue

                full_prems = (*ambient_lits, *prem_tuple)
                # Skip if premises themselves are inconsistent in SAT
                if refutations.refute(full_prems) is not None:
                    continue

                prem_fs = frozenset(prem_tuple)
                for concl in concl_lits:
                    cp, cv = concl
                    if cp in prem_props:
                        continue

                    # Fast bitmask counterexample check: any space with prem_mask and ¬concl?
                    neg_concl_mask = sid_bits[(cp, not cv)]
                    if prem_mask & neg_concl_mask:
                        continue

                    # Support check: spaces confirming ambient ∧ prem ∧ concl
                    confirm_mask = prem_mask & sid_bits[concl]
                    support = confirm_mask.bit_count()
                    if support < min_support:
                        continue

                    # Skip if a strictly smaller premise subset already holds or is entailed
                    prev_sets = minimal_prems_for_concl.get(concl, ())
                    if any(ps <= prem_fs for ps in prev_sets):
                        continue

                    # Check SAT entailment
                    neg_query = (*full_prems, (cp, not cv))
                    if refutations.refute(neg_query) is not None:
                        minimal_prems_for_concl.setdefault(concl, []).append(prem_fs)
                        continue

                    unlocks = (prem_mask & ~sid_known[cp]).bit_count()
                    stmt = (
                        ", ".join(_fmt_lit(p, v) for p, v in full_prems)
                        + " => "
                        + _fmt_lit(cp, cv)
                    )

                    status = "candidate"
                    refutation_recipe = None
                    pb_cexs: list[str] = []

                    # Optional Lakatosian refutation via bounded ConstructionSearch
                    if searcher is not None:
                        if not searcher.matches(neg_query):
                            searcher.advance(
                                max_evaluations=refute_steps,
                                queries=[neg_query],
                                stop_when_found=True,
                                seconds=2,
                            )
                        ans = searcher.answer(neg_query, near=0)
                        if ans.get("status") == "witness":
                            status = "auto_refuted"
                            refutation_recipe = ans.get("recipe")

                    # Optional π-Base counterexample check
                    if status == "candidate" and pibase_rows is not None:
                        for pb_sid, pb_prof in pibase_rows.items():
                            if all(pb_prof.get(p) is v for p, v in neg_query):
                                pb_cexs.append(pb_sid)
                        if pb_cexs:
                            status = "pibase_refuted"

                    # Only block supersets if this conjecture itself wasn't refuted
                    if status == "candidate":
                        minimal_prems_for_concl.setdefault(concl, []).append(prem_fs)

                    mined.append(
                        ImplicationConjecture(
                            hypotheses=[[p, v] for p, v in full_prems],
                            conclusion=[cp, cv],
                            statement=stmt,
                            support_count=support,
                            unknown_cell_unlocks=unlocks,
                            status=status,
                            refutation_recipe=refutation_recipe,
                            pibase_counterexamples=sorted(pb_cexs)[:8],
                        )
                    )
    finally:
        refutations.close()
        if searcher is not None:
            searcher.close()

    candidates = [m for m in mined if m.status == "candidate"]
    auto_refuted = [m for m in mined if m.status == "auto_refuted"]
    pb_refuted = [m for m in mined if m.status == "pibase_refuted"]

    candidates.sort(key=lambda c: (-c.unknown_cell_unlocks, len(c.hypotheses), -c.support_count, c.statement))
    auto_refuted.sort(key=lambda c: (len(c.hypotheses), -c.support_count, c.statement))
    pb_refuted.sort(key=lambda c: (len(c.hypotheses), -c.support_count, c.statement))

    return {
        "ambient": ambient_list,
        "properties": prop_list,
        "max_premises": max_premises,
        "counts": {
            "candidate": len(candidates),
            "auto_refuted": len(auto_refuted),
            "pibase_refuted": len(pb_refuted),
        },
        "candidates": [c.to_dict() for c in candidates[:limit]],
        "auto_refuted": [c.to_dict() for c in auto_refuted[:limit]],
        "pibase_refuted": [c.to_dict() for c in pb_refuted[:limit]],
    }


# ---------------------------------------------------------------------------
# CLI
# ---------------------------------------------------------------------------

def main(argv: Sequence[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        prog="python -m topology_by_example.mine_conjectures",
        description="Mine candidate operator transfer rules and single-space implications.",
    )
    parser.add_argument("--content-dir", type=Path, default=CONTENT_DIR)
    parser.add_argument("--assume", action="append", default=[], help="Axiom IDs to assume")
    parser.add_argument("--format", choices=("text", "json"), default="text")
    parser.add_argument("-o", "--output", type=Path)
    sub = parser.add_subparsers(dest="mode", required=True)

    p_tr = sub.add_parser("transfers", help="Mine candidate operator transfer rules")
    p_tr.add_argument("--operator", action="append", default=[], help="Operator ID(s) (default: all non-stub)")
    p_tr.add_argument("--properties", help="Comma-separated property IDs (default: main properties)")
    p_tr.add_argument("--min-support", type=int, default=2)
    p_tr.add_argument("--positive-only", action="store_true")
    p_tr.add_argument("--same-property-only", action="store_true", help="Only mine same-property preservation/reflection rules")
    p_tr.add_argument("--include-secondary", action="store_true", help="Also include secondary/study properties")
    p_tr.add_argument("--limit", type=int, default=20, help="Max conjectures shown per operator")

    p_im = sub.add_parser("implications", help="Mine candidate single-space implications")
    scope = p_im.add_mutually_exclusive_group(required=True)
    scope.add_argument("--study", help="Study/slice ID from content/slices/")
    scope.add_argument("--group", help="Property group ID from content/property-groups.yaml")
    scope.add_argument("--properties", help="Comma-separated property IDs")
    p_im.add_argument("--ambient", help="Comma-separated standing ambient property IDs (auto-populated for --study)")
    p_im.add_argument("--max-premises", type=int, default=2)
    p_im.add_argument("--min-support", type=int, default=3)
    p_im.add_argument("--include-negated-premises", action="store_true")
    p_im.add_argument("--positive-conclusions-only", action="store_true")
    p_im.add_argument("--try-refute", action="store_true", help="Run bounded construction search to auto-refute")
    p_im.add_argument("--refute-steps", type=int, default=400)
    p_im.add_argument("--sources", action="store_true", help="Cross-check against π-Base spaces")
    p_im.add_argument("--limit", type=int, default=40)

    args = parser.parse_args(argv)
    content = load_content(args.content_dir)

    if args.mode == "transfers":
        props = [p.strip() for p in args.properties.split(",") if p.strip()] if args.properties else ()
        res = mine_transfer_conjectures(
            content,
            operators=args.operator,
            properties=props,
            assume=args.assume,
            min_support=args.min_support,
            include_negations=not args.positive_only,
            same_property_only=args.same_property_only,
            include_secondary=args.include_secondary,
            limit_per_operator=args.limit,
        )
        if args.format == "json":
            out_s = json.dumps(res, indent=2)
        else:
            lines = [f"Mined {res['total_conjectures']} transfer-rule conjecture(s) across {len(res['operators'])} operator(s):"]
            for oid, block in res["by_operator"].items():
                if not block["conjectures"]:
                    continue
                lines.append(
                    f"\n[{oid}] recorded instances={block['recorded_instances']}, "
                    f"total candidates={block['total_candidates']} (showing {len(block['conjectures'])}):"
                )
                for c in block["conjectures"]:
                    lines.append(
                        f"  - ({c['direction']}) {c['statement']}  "
                        f"[support={c['support_count']}, unlocks={c['unlocks_recorded_count']}]"
                    )
            out_s = "\n".join(lines)
    else:
        ambient: list[str] = []
        if args.study:
            if args.study not in content.slices:
                raise SystemExit(f"unknown study: {args.study}")
            sl = content.slices[args.study]
            props = list(sl.properties)
            ambient = list(sl.ambient)
        elif args.group:
            props = _select_property_group(content, args.group)
        else:
            props = [p.strip() for p in args.properties.split(",") if p.strip()]
        if args.ambient:
            for a in args.ambient.split(","):
                a = a.strip()
                if a and a not in ambient:
                    ambient.append(a)

        res = mine_implication_conjectures(
            content,
            properties=props,
            ambient=ambient,
            assume=args.assume,
            max_premises=args.max_premises,
            min_support=args.min_support,
            include_negated_premises=args.include_negated_premises,
            include_negated_conclusions=not args.positive_conclusions_only,
            try_refute=args.try_refute,
            refute_steps=args.refute_steps,
            use_sources=args.sources,
            limit=args.limit,
        )
        if args.format == "json":
            out_s = json.dumps(res, indent=2)
        else:
            c = res["counts"]
            lines = [
                f"Implication mining over {len(props)} properties (max_premises={args.max_premises}):",
                f"  surviving candidates: {c['candidate']}, auto-refuted by construction: {c['auto_refuted']}, "
                f"π-Base refuted: {c['pibase_refuted']}",
            ]
            if res["auto_refuted"]:
                lines.append("\nAuto-refuted by construction search (composite counterexamples!):")
                for item in res["auto_refuted"]:
                    lines.append(f"  - REFUTED: {item['statement']}  <-  {item['refutation_recipe']}")
            if res["candidates"]:
                lines.append("\nSurviving conjecture candidates:")
                for item in res["candidates"]:
                    lines.append(
                        f"  - {item['statement']}  [support={item['support_count']}, unlocks={item['unknown_cell_unlocks']}]"
                    )
            if res["pibase_refuted"]:
                lines.append("\nRefuted by π-Base spaces (missing canonical counterexamples):")
                for item in res["pibase_refuted"]:
                    lines.append(
                        f"  - {item['statement']}  <-  π-Base {item['pibase_counterexamples'][:4]}"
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
