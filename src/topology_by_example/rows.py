"""Fast Rust-backed query engine over unresolved, conditional, independent, and witnessed rows.

Provides an independence-aware columnar bitset index over every canonical study (dense and
sparse) plus Rust SAT projection and exact projected `#SAT` model counting over arbitrary
property subsets.

Every ZFC-consistent candidate row is classified into a mutually exclusive 6-way partition:

* ``zfc_witness``       — Lean-verified ZFC witness (named space, recipe, or existential solution)
* ``independent``       — witnessed under a jointly consistent axiom context AND refuted under
                          a jointly consistent axiom context
* ``cond_witness_only`` — witnessed under >= 1 consistent axiom context, no ZFC witness, no
                          opposing conditional refutation
* ``cond_refuted_only`` — refuted under >= 1 consistent axiom context, no ZFC witness, no
                          opposing conditional witness
* ``pending``           — none of the above, but a space with this non-T0 row exists iff one with
                          one of the T0 rows in ``pending_on`` does (:mod:`.pending`)
* ``unresolved``        — none of the above

Open-problem links from ``content/problems/`` are tracked as an orthogonal metadata tag
(``open_problem``), never conflated with resolution status.

CLI::

    uv run python -m topology_by_example.rows summary
    uv run python -m topology_by_example.rows marginals polish-spaces
    uv run python -m topology_by_example.rows pairs polish-spaces --where "connected & ~compact"
    uv run python -m topology_by_example.rows group-by compact-hausdorff connected,separable
    uv run python -m topology_by_example.rows splits polish-spaces --k 2 --metric entropy
    uv run python -m topology_by_example.rows gaps homeomorphism-groups --max-size 3
    uv run python -m topology_by_example.rows implications polish-spaces --max-premises 2
    uv run python -m topology_by_example.rows project --properties t0,t1,t2,compact,connected
"""

from __future__ import annotations

import argparse
import csv
import fcntl
import hashlib
import io
import json
import sys
import time
from pathlib import Path
from typing import Any, Iterable, Sequence

from . import REPO_ROOT, _query as _rows_rs
from .content import (
    CONTENT_DIR,
    Content,
    Slice,
    axiom_closure,
    consistency_covered,
    evaluate,
    induced_implications,
    load_content,
    no_collection,
    parse_expr,
    prefetch_rows,
    space_requirements,
    space_row,
)
from .profile_seeds import verified_values
from .slices import (
    Independent,
    Refuted,
    Witness,
    conditional_results,
    conditional_witness,
    decide_all,
    pretty,
    row_str,
    slice_problems,
)
from .sparse_studies import (
    _consistent_axiom_contexts,
    _eligible_conditional_implications,
    conditional_refutations,
    conditional_witnesses,
    ensure_sparse_manifests,
)

DEFAULT_CACHE_PATH = REPO_ROOT / "work" / "rows-index" / "snapshot.bin"

STATUS_ZFC_WITNESS = 0
STATUS_INDEPENDENT = 1
STATUS_COND_WITNESS_ONLY = 2
STATUS_COND_REFUTED_ONLY = 3
STATUS_UNRESOLVED = 4
STATUS_PENDING = 5


# ---------------------------------------------------------------------------
# Canonical Content -> Rust Snapshot compiler


def _matching_problems(
    problems: Sequence[tuple[str, tuple[tuple[str, bool], ...]]],
    prop_idx: dict[str, int],
    row_word: int,
) -> list[str]:
    if not problems:
        return []
    found: list[str] = []
    seen: set[str] = set()
    for pid, cl in problems:
        if pid in seen:
            continue
        if all(bool((row_word >> prop_idx[p]) & 1) == v for p, v in cl):
            seen.add(pid)
            found.append(pid)
    return found


def _compile_sparse_study(c: Content, s: Slice) -> dict[str, Any]:
    assert s.sparse is not None
    if s.sparse.manifest is None:
        ensure_sparse_manifests(c)
    assert s.sparse.manifest is not None

    candidates = s.sparse.candidates
    witnesses = s.sparse.witnesses
    cond_wits = conditional_witnesses(c, s)
    cond_refs = conditional_refutations(c, s)
    problems = slice_problems(c, s)
    prop_idx = {p: i for i, p in enumerate(s.properties)}

    ctx_to_id: dict[tuple[str, ...], int] = {}
    axiom_contexts: list[list[str]] = []

    def intern_ctx(axioms: Iterable[str]) -> int:
        key = tuple(sorted(set(axioms)))
        cid = ctx_to_id.get(key)
        if cid is None:
            cid = len(axiom_contexts)
            ctx_to_id[key] = cid
            axiom_contexts.append(list(key))
        return cid

    rows: list[dict[str, Any]] = []
    for row_word, pattern in sorted(candidates.items(), key=lambda kv: kv[1]):
        probs = _matching_problems(problems, prop_idx, row_word)
        w = witnesses.get(row_word)
        if w is not None:
            rows.append({
                "pattern": pattern,
                "status": STATUS_ZFC_WITNESS,
                "open_problems": probs,
                "witness_ctx_ids": [],
                "refute_ctx_ids": [],
                "zfc_recipe": w["recipe"],
                "cond_witnesses": [],
                "cond_refutations": [],
            })
            continue

        cw_list: list[tuple[int, str]] = []
        cw_cids: list[int] = []
        seen_cw: set[tuple[int, str]] = set()
        for wit in cond_wits.get(row_word, ()):
            if not wit.requires or not consistency_covered(c, wit.requires):
                continue
            cid = intern_ctx(wit.requires)
            rec = pretty(wit.expression)
            if (cid, rec) not in seen_cw:
                seen_cw.add((cid, rec))
                cw_list.append((cid, rec))
                if cid not in cw_cids:
                    cw_cids.append(cid)

        cr_list: list[tuple[int, str]] = []
        cr_cids: list[int] = []
        seen_cr: set[tuple[int, str]] = set()
        for ref in cond_refs.get(row_word, ()):
            if not ref.axioms or not consistency_covered(c, ref.axioms):
                continue
            cid = intern_ctx(ref.axioms)
            if (cid, ref.theorem) not in seen_cr:
                seen_cr.add((cid, ref.theorem))
                cr_list.append((cid, ref.theorem))
                if cid not in cr_cids:
                    cr_cids.append(cid)

        if cw_list and cr_list:
            st = STATUS_INDEPENDENT
        elif cw_list:
            st = STATUS_COND_WITNESS_ONLY
        elif cr_list:
            st = STATUS_COND_REFUTED_ONLY
        else:
            st = STATUS_UNRESOLVED

        rows.append({
            "pattern": pattern,
            "status": st,
            "open_problems": probs,
            "witness_ctx_ids": cw_cids,
            "refute_ctx_ids": cr_cids,
            "zfc_recipe": None,
            "cond_witnesses": cw_list,
            "cond_refutations": cr_list,
        })

    return {
        "id": s.id,
        "name": s.name,
        "mode": "sparse",
        "properties": list(s.properties),
        "ambient": list(s.ambient),
        "order": s.order if s.order is not None else 999,
        "in_progress": bool(s.in_progress),
        "allow_unresolved": bool(s.sparse.allow_unresolved),
        "axiom_contexts": axiom_contexts,
        "rows": rows,
    }


def _compile_dense_study(c: Content, s: Slice) -> dict[str, Any]:
    n = len(s.properties)
    results = decide_all(c, s)
    problems = slice_problems(c, s)
    prop_idx = {p: i for i, p in enumerate(s.properties)}

    ctx_to_id: dict[tuple[str, ...], int] = {}
    axiom_contexts: list[list[str]] = []

    def intern_ctx(axioms: Iterable[str]) -> int:
        key = tuple(sorted(set(axioms)))
        cid = ctx_to_id.get(key)
        if cid is None:
            cid = len(axiom_contexts)
            ctx_to_id[key] = cid
            axiom_contexts.append(list(key))
        return cid

    candidates = [
        (row_word, row_str(row_word, n), res)
        for row_word, res in enumerate(results)
        if not isinstance(res, Refuted)
    ]
    candidates.sort(key=lambda item: item[1])

    rows: list[dict[str, Any]] = []
    for row_word, pattern, res in candidates:
        probs = _matching_problems(problems, prop_idx, row_word)
        if isinstance(res, Witness) and not res.requires:
            rows.append({
                "pattern": pattern,
                "status": STATUS_ZFC_WITNESS,
                "open_problems": probs,
                "witness_ctx_ids": [],
                "refute_ctx_ids": [],
                "zfc_recipe": pretty(res.expression),
                "cond_witnesses": [],
                "cond_refutations": [],
            })
            continue

        cw_list: list[tuple[int, str]] = []
        cw_cids: list[int] = []
        cr_list: list[tuple[int, str]] = []
        cr_cids: list[int] = []

        def add_cw(w: Witness | None) -> None:
            if w is None or not w.requires or not consistency_covered(c, w.requires):
                return
            cid = intern_ctx(w.requires)
            rec = pretty(w.expression)
            if (cid, rec) not in cw_list:
                cw_list.append((cid, rec))
                if cid not in cw_cids:
                    cw_cids.append(cid)

        def add_cr(r: Refuted | None) -> None:
            if r is None or not r.axioms or not consistency_covered(c, r.axioms):
                return
            cid = intern_ctx(r.axioms)
            if (cid, r.theorem) not in cr_list:
                cr_list.append((cid, r.theorem))
                if cid not in cr_cids:
                    cr_cids.append(cid)

        if isinstance(res, Independent):
            add_cw(res.witness)
            add_cr(res.refutation)
        elif isinstance(res, Witness):
            add_cw(res)
        else:
            w, ref = conditional_results(c, s, row_word)
            add_cw(w)
            add_cr(ref)
            for cr in s.conditional:
                if consistency_covered(c, cr.axioms):
                    add_cw(conditional_witness(c, s, row_word, cr.axioms))

        if cw_list and cr_list:
            st = STATUS_INDEPENDENT
        elif cw_list:
            st = STATUS_COND_WITNESS_ONLY
        elif cr_list:
            st = STATUS_COND_REFUTED_ONLY
        else:
            st = STATUS_UNRESOLVED

        rows.append({
            "pattern": pattern,
            "status": st,
            "open_problems": probs,
            "witness_ctx_ids": cw_cids,
            "refute_ctx_ids": cr_cids,
            "zfc_recipe": None,
            "cond_witnesses": cw_list,
            "cond_refutations": cr_list,
        })

    return {
        "id": s.id,
        "name": s.name,
        "mode": "dense",
        "properties": list(s.properties),
        "ambient": list(s.ambient),
        "order": s.order if s.order is not None else 999,
        "in_progress": bool(s.in_progress),
        "allow_unresolved": False,
        "axiom_contexts": axiom_contexts,
        "rows": rows,
    }


def _compile_theory(c: Content) -> dict[str, Any]:
    """Compile canonical Lean implication clauses + space profiles for Rust SAT projection."""
    props = sorted(c.properties)
    conds = sorted(c.conditions)
    prop_idx = {p: i for i, p in enumerate(props)}
    cond_var = {cid: len(props) + i + 1 for i, cid in enumerate(conds)}

    def lit_code(prop: str, val: bool) -> int:
        v = prop_idx[prop] + 1
        return v if val else -v

    zfc_clauses: list[list[int]] = []
    for th in list(c.theorems.values()) + induced_implications(c, ()):
        if th.kind != "implication" or th.status != "lean" or th.axioms:
            continue
        cl = [lit_code(p, v) for p, v in th.implication_clause() if p in prop_idx]
        cl += [-cond_var[cid] for _, cid in th.conditions if cid in cond_var]
        if cl:
            zfc_clauses.append(cl)
    for cond in c.conditions.values():
        cv = cond_var[cond.id]
        for p, v in cond.implied_by:
            if p in prop_idx:
                zfc_clauses.append([-lit_code(p, v), cv])

    eligible = _eligible_conditional_implications(c)
    contexts = _consistent_axiom_contexts(c, eligible)

    ctx_to_id: dict[tuple[str, ...], int] = {}
    axiom_contexts: list[list[str]] = []

    def intern_ctx(axioms: Iterable[str]) -> int:
        key = tuple(sorted(set(axioms)))
        cid = ctx_to_id.get(key)
        if cid is None:
            cid = len(axiom_contexts)
            ctx_to_id[key] = cid
            axiom_contexts.append(list(key))
        return cid

    cond_clauses: list[tuple[int, str, list[int]]] = []
    for base, cl_closure in contexts:
        cid = intern_ctx(base)
        for th in eligible:
            if set(th.axioms) <= cl_closure:
                cl = [lit_code(p, v) for p, v in th.implication_clause() if p in prop_idx]
                cl += [-cond_var[c_id] for _, c_id in th.conditions if c_id in cond_var]
                if cl:
                    cond_clauses.append((cid, th.id, cl))

    def pack_row(name: str, row_obj) -> tuple[str, list[int], list[int]]:
        pos: list[int] = []
        neg: list[int] = []
        # Read the signs directly so compound witnesses can keep their proofs lazy.
        for p, value in verified_values(row_obj).items():
            if p in prop_idx:
                (pos if value else neg).append(prop_idx[p])
        pos.sort()
        neg.sort()
        return (name, pos, neg)

    zfc_spaces: list[tuple[str, list[int], list[int]]] = []
    cond_spaces: list[tuple[int, str, list[int], list[int]]] = []
    seen_zfc_names: set[str] = set()
    seen_cond_keys: set[tuple[int, str]] = set()

    prefetch_rows(c, ((sid, ()) for sid in c.spaces if not space_requirements(c, sid)))
    for sid in sorted(c.spaces):
        reqs = space_requirements(c, sid)
        if not reqs:
            r = space_row(c, sid)
            if not r.contradictions:
                zfc_spaces.append(pack_row(sid, r))
                seen_zfc_names.add(sid)
        elif consistency_covered(c, reqs):
            cid = intern_ctx(reqs)
            r = space_row(c, sid, reqs)
            if not r.contradictions:
                name, pos, neg = pack_row(sid, r)
                cond_spaces.append((cid, name, pos, neg))
                seen_cond_keys.add((cid, name))

    # Also include distinct sparse-study ZFC and conditional recipes so ad-hoc projections
    # inherit all known constructed witnesses without redoing operator search.
    for s in c.slices.values():
        if s.sparse is None or s.sparse.manifest is None:
            continue
        # Derive shared subexpressions in batches, retaining the scalar fallback
        # below for unsupported expressions and builds without native propagation.
        recipes = {}
        for w in s.sparse.manifest["witnesses"]:
            rec = w["recipe"]
            if rec in seen_zfc_names or rec.startswith("solution("):
                continue
            try:
                recipes[rec] = parse_expr(rec)
            except ValueError:
                continue
        prefetch_rows(c, ((expr, ()) for expr in recipes.values()))
        for rec, expr in recipes.items():
            try:
                r = evaluate(c, expr)
            except (ValueError, KeyError):
                continue
            if not r.contradictions:
                zfc_spaces.append(pack_row(rec, r))
                seen_zfc_names.add(rec)
        for entry in s.sparse.conditional_recipes:
            if not consistency_covered(c, entry.axioms):
                continue
            cid = intern_ctx(entry.axioms)
            if (cid, entry.recipe) in seen_cond_keys:
                continue
            try:
                r = evaluate(c, parse_expr(entry.recipe), tuple(entry.axioms))
            except (ValueError, KeyError):
                continue
            if not r.contradictions:
                name, pos, neg = pack_row(entry.recipe, r)
                cond_spaces.append((cid, name, pos, neg))
                seen_cond_keys.add((cid, entry.recipe))

    # Also index any axiom closure implications across contexts so conditional spaces under
    # weaker axioms apply in stronger contexts when projecting.
    extra_cond_spaces: list[tuple[int, str, list[int], list[int]]] = []
    closures = [frozenset(axiom_closure(c, ax)) for ax in axiom_contexts]
    for target_cid, target_cl in enumerate(closures):
        for src_cid, name, pos, neg in cond_spaces:
            if src_cid == target_cid:
                continue
            if set(axiom_contexts[src_cid]) <= target_cl and (target_cid, name) not in seen_cond_keys:
                extra_cond_spaces.append((target_cid, name, pos, neg))
                seen_cond_keys.add((target_cid, name))
    cond_spaces.extend(extra_cond_spaces)

    return {
        "properties": props,
        "conditions": conds,
        "zfc_clauses": zfc_clauses,
        "axiom_contexts": axiom_contexts,
        "cond_clauses": cond_clauses,
        "zfc_spaces": zfc_spaces,
        "cond_spaces": cond_spaces,
    }


def _mark_pending(c: Content, studies: Sequence[dict[str, Any]]) -> None:
    """Move unresolved rows that are equivalent to T0 rows from ``unresolved`` to ``pending``."""
    from .pending import BLOW_UPS, PENDING, QUOTIENT, T0Reduction
    from .profile_dag import OperatorEngine, extract_theory_cnf

    if QUOTIENT not in c.operators or not any("t0" in s["properties"] for s in studies):
        return
    with OperatorEngine(c, extract_theory_cnf(c), only={QUOTIENT, *BLOW_UPS}) as engine:
        for study in studies:
            props = study["properties"]
            reduction = T0Reduction.build(engine, props, study["ambient"])
            if reduction is None:
                continue
            t0 = props.index("t0")
            with reduction:
                for row in study["rows"]:
                    if row["status"] != STATUS_UNRESOLVED or row["pattern"][t0] == "1":
                        continue
                    bits = sum(1 << i for i, ch in enumerate(row["pattern"]) if ch == "1")
                    kind = reduction.classify(reduction.literals(bits))
                    if kind is None:
                        continue
                    if kind == PENDING:
                        targets, complete = reduction.targets(bits)
                        if not complete:  # a partial list would misstate the equivalence
                            continue
                        row["pending_on"] = [row_str(q, len(props)) for q in targets]
                    row["status"] = STATUS_PENDING


def _compile_content(c: Content, fingerprint: str) -> _rows_rs.RsEngine:
    ensure_sparse_manifests(c)
    studies_payload = [
        _compile_sparse_study(c, s) if s.sparse is not None else _compile_dense_study(c, s)
        for s in sorted(c.slices.values(), key=lambda sl: (sl.order if sl.order is not None else 999, sl.id))
    ]
    _mark_pending(c, studies_payload)
    with no_collection():
        theory_payload = _compile_theory(c)
    return _rows_rs.RsEngine.build(fingerprint, studies_payload, theory_payload)


# ---------------------------------------------------------------------------
# Python ergonomic facade


class RowSet:
    """A Rust-backed bitset selection of candidate rows within one study."""

    def __init__(self, study: Study, rs: _rows_rs.RsRowSet):
        self._study = study
        self._rs = rs

    @property
    def study(self) -> Study:
        return self._study

    def __len__(self) -> int:
        return self._rs.count()

    def count(self) -> int:
        return self._rs.count()

    def counts(self) -> dict[str, int]:
        """Full 6-way resolution status counts (+ orthogonal open_problem) within this selection."""
        return self._rs.counts()

    def where(self, expr: str) -> RowSet:
        """Filter this selection by a boolean expression over properties, statuses, and axioms."""
        return RowSet(self._study, self._rs.where_expr(expr))

    def status(self, spec: str) -> RowSet:
        """Intersect with a status preset or boolean expression of statuses."""
        return RowSet(self._study, self._rs.with_status(spec))

    def __and__(self, other: RowSet) -> RowSet:
        return RowSet(self._study, self._rs.intersect(other._rs))

    def __or__(self, other: RowSet) -> RowSet:
        return RowSet(self._study, self._rs.union(other._rs))

    def __sub__(self, other: RowSet) -> RowSet:
        return RowSet(self._study, self._rs.difference(other._rs))

    def __invert__(self) -> RowSet:
        return RowSet(self._study, self._rs.invert())

    def marginals(
        self,
        *,
        sort: str = "index",
        ref_status: str | None = None,
        hide_forced: bool = False,
    ) -> list[dict[str, Any]]:
        """Per-property counts, true/false fractions, entropy, forced flag, and reference contrast."""
        ms = self._rs.marginals(sort=sort, ref_status=ref_status)
        if hide_forced:
            ms = [m for m in ms if m["forced"] is None]
        return ms

    def _pairs_with_total(
        self,
        props: Sequence[str] | None = None,
        *,
        with_props: Sequence[str] | None = None,
        sort: str = "index",
        only_missing_witness: bool = False,
        max_cell_count: int | None = None,
        top: int | None = None,
        ref_status: str | None = None,
    ) -> tuple[list[dict[str, Any]], int]:
        prop_list = None if props is None else list(props)
        with_list = None if with_props is None else list(with_props)
        return self._rs.pairs(
            props=prop_list,
            with_props=with_list,
            sort=sort,
            only_missing_witness=only_missing_witness,
            max_cell_count=max_cell_count,
            top=top,
            ref_status=ref_status,
        )

    def pairs(
        self,
        props: Sequence[str] | None = None,
        *,
        with_props: Sequence[str] | None = None,
        sort: str = "index",
        only_missing_witness: bool = False,
        max_cell_count: int | None = None,
        top: int | None = None,
        ref_status: str | None = None,
    ) -> list[dict[str, Any]]:
        """Pairwise TT/TF/FT/FF counts, fractions, MI, entropy, rare-cell, and theorem impact."""
        rows, _total = self._pairs_with_total(
            props=props,
            with_props=with_props,
            sort=sort,
            only_missing_witness=only_missing_witness,
            max_cell_count=max_cell_count,
            top=top,
            ref_status=ref_status,
        )
        return rows

    def group_by(
        self,
        props: Sequence[str],
        *,
        scope_status: str = "candidates",
    ) -> list[dict[str, Any]]:
        """Group rows by exact assignment to `props`, returning selected count + full status breakdown."""
        prop_list = list(props)
        raw = self._rs.group_by(prop_list, scope_status=scope_status)
        for row in raw:
            row["properties"] = prop_list
            row["label"] = ", ".join(
                p if val else f"~{p}" for p, val in zip(prop_list, row["assignment"])
            )
        return raw

    def forced_literals(self) -> list[tuple[str, bool]]:
        """Properties that are identically true or identically false across all selected rows."""
        return self._rs.forced_literals()

    def best_splits(
        self,
        *,
        k: int = 1,
        metric: str = "entropy",
        top: int = 20,
    ) -> list[dict[str, Any]]:
        """Rank 1- or 2-property splits of this selection by entropy, balance, or forced-literal gain."""
        return self._rs.best_splits(k=k, metric=metric, top=top)

    def _minimal_gaps_meta(
        self,
        *,
        max_size: int = 3,
        witness_status: str = "witnessed",
        rank_by_impact: bool = False,
        dedup: bool = True,
        cover: bool = False,
        auto_size: bool = False,
        top: int | None = None,
    ) -> tuple[list[dict[str, Any]], int, int]:
        return self._rs.minimal_gaps(
            max_size=max_size,
            witness_status=witness_status,
            rank_by_impact=rank_by_impact,
            dedup=dedup,
            cover=cover,
            auto_size=auto_size,
            top=top,
        )

    def minimal_gaps(
        self,
        *,
        max_size: int = 3,
        witness_status: str = "witnessed",
        rank_by_impact: bool = False,
        dedup: bool = True,
        cover: bool = False,
        auto_size: bool = False,
        top: int | None = None,
    ) -> list[dict[str, Any]]:
        """Minimal combinations present in this selection with zero rows in `witness_status`."""
        rows, _eff_size, _total_before = self._minimal_gaps_meta(
            max_size=max_size,
            witness_status=witness_status,
            rank_by_impact=rank_by_impact,
            dedup=dedup,
            cover=cover,
            auto_size=auto_size,
            top=top,
        )
        return rows

    def _candidate_implications_meta(
        self,
        *,
        max_premises: int = 2,
        witness_status: str = "witnessed",
        dedup: bool = True,
        cover: bool = False,
        auto_size: bool = False,
        top: int | None = 30,
    ) -> tuple[list[dict[str, Any]], int, int]:
        gaps, eff_size, total_before = self._minimal_gaps_meta(
            max_size=max_premises + 1,
            witness_status=witness_status,
            rank_by_impact=True,
            dedup=dedup,
            cover=cover,
            auto_size=auto_size,
            top=top,
        )
        for g in gaps:
            g["forbidden"] = ", ".join(p if v else f"~{p}" for p, v in g["literals"])
            g["aliases_text"] = [
                ", ".join(p if v else f"~{p}" for p, v in al) for al in g["aliases"]
            ]
        return gaps, eff_size, total_before

    def candidate_implications(
        self,
        *,
        max_premises: int = 2,
        witness_status: str = "witnessed",
        dedup: bool = True,
        cover: bool = False,
        auto_size: bool = False,
        top: int | None = 30,
    ) -> list[dict[str, Any]]:
        """Minimal clauses safe against `witness_status`, ranked by selected rows eliminated."""
        gaps, _eff_size, _total_before = self._candidate_implications_meta(
            max_premises=max_premises,
            witness_status=witness_status,
            dedup=dedup,
            cover=cover,
            auto_size=auto_size,
            top=top,
        )
        return gaps

    def _pockets_with_total(
        self,
        *,
        max_size: int = 2,
        max_rows: int = 15,
        max_ratio: float = 0.35,
        ref_status: str = "zfc_witness",
        sort: str = "score",
        top: int | None = None,
    ) -> tuple[list[dict[str, Any]], int]:
        return self._rs.pockets(
            max_size=max_size,
            max_rows=max_rows,
            max_ratio=max_ratio,
            ref_status=ref_status,
            sort=sort,
            top=top,
        )

    def pockets(
        self,
        *,
        max_size: int = 2,
        max_rows: int = 15,
        max_ratio: float = 0.35,
        ref_status: str = "zfc_witness",
        sort: str = "score",
        top: int | None = 25,
    ) -> list[dict[str, Any]]:
        """Small 1- or 2-literal pockets whose elimination simplifies the remaining SAT theory."""
        rows, _total = self._pockets_with_total(
            max_size=max_size,
            max_rows=max_rows,
            max_ratio=max_ratio,
            ref_status=ref_status,
            sort=sort,
            top=top,
        )
        return rows

    def axioms(self) -> list[dict[str, Any]]:
        """Exact per-axiom-context conditional witness and refutation breakdown (no double-counting)."""
        return self._rs.axioms()

    def neighbors(
        self,
        *,
        ref_status: str = "zfc_witness",
        max_dist: int = 1,
        top_flips: int = 20,
        examples_per_flip: int = 3,
    ) -> dict[str, Any]:
        """Hamming-distance report to `ref_status` witnesses, with aggregated single-property flips."""
        return self._rs.neighbors(
            ref_status=ref_status,
            max_dist=max_dist,
            top_flips=top_flips,
            examples_per_flip=examples_per_flip,
        )

    def _witness_targets_meta(
        self,
        *,
        max_gap_size: int = 3,
        witness_status: str = "witnessed",
        cover: bool = True,
        top: int = 20,
    ) -> tuple[list[dict[str, Any]], int, int]:
        return self._rs.witness_targets(
            max_gap_size=max_gap_size,
            witness_status=witness_status,
            cover=cover,
            top=top,
        )

    def witness_targets(
        self,
        *,
        max_gap_size: int = 3,
        witness_status: str = "witnessed",
        cover: bool = True,
        top: int = 20,
    ) -> list[dict[str, Any]]:
        """Rank selected rows by how many minimal unwitnessed gaps a single space realizing them would close."""
        rows, _eff_size, _total_gaps = self._witness_targets_meta(
            max_gap_size=max_gap_size,
            witness_status=witness_status,
            cover=cover,
            top=top,
        )
        return rows

    def generators(
        self,
        *,
        base_status: str = "zfc_witness",
        op: str = "and",
        cover: bool = True,
        top: int = 20,
    ) -> dict[str, Any]:
        """Bitwise meet (`and`, product-like) or join (`or`) irreducibility and unlock ranking."""
        return self._rs.generators(
            base_status=base_status,
            op=op,
            cover=cover,
            top=top,
        )

    def project_onto(
        self,
        props: Sequence[str],
        *,
        witness_status: str = "witnessed",
    ) -> list[dict[str, Any]]:
        """Project selected rows onto a subset of study properties and compare against witnesses."""
        prop_list = list(props)
        raw = self._rs.project_onto(prop_list, witness_status=witness_status)
        for row in raw:
            row["properties"] = prop_list
            row["pattern"] = "".join("1" if v else "0" for v in row["assignment"])
        return raw

    def list_rows(
        self,
        *,
        limit: int | None = None,
        offset: int = 0,
        nearest_status: str | None = None,
    ) -> list[dict[str, Any]]:
        """Return detailed row records (pattern, true/diff props, status, provenance, optional nearest witness)."""
        return self._rs.list_rows(limit=limit, offset=offset, nearest_status=nearest_status)

    def discover(
        self,
        qe: Any,
        *,
        operators: Sequence[str] | None = None,
        axioms: Sequence[str] | None = None,
        seed_study_witnesses: bool = True,
        expand_unary_seeds: bool = True,
        run_unary: bool = True,
        run_binary: bool = True,
        rounds: int = 2,
        backward_limit: int = 12,
        max_depth: int = 2,
        timeout_ms: int = 5000,
    ) -> dict[str, Any]:
        """Rust parallel multi-round witness discovery, strictly bounded by `timeout_ms`."""
        raw_qe = qe._engine if hasattr(qe, "_engine") else qe
        return _rows_rs.discover_study_witnesses(
            raw_qe,
            self._rs,
            operators=None if operators is None else list(operators),
            axioms=None if axioms is None else list(axioms),
            seed_study_witnesses=seed_study_witnesses,
            expand_unary_seeds=expand_unary_seeds,
            run_unary=run_unary,
            run_binary=run_binary,
            rounds=rounds,
            backward_limit=backward_limit,
            max_depth=max_depth,
            timeout_ms=timeout_ms,
        )

    def near_misses(
        self,
        qe: Any,
        *,
        max_unknown: int = 2,
        max_rows: int = 0,
        per_row_limit: int = 5,
        include_constructions: bool = False,
        include_binary: bool = False,
        binary_seed_limit: int = 200,
        binary_operators: Sequence[str] | None = None,
        axioms: Sequence[str] | None = None,
        timeout_ms: int = 5000,
    ) -> dict[str, Any]:
        """Find 0-contradiction partial matches aggregated by missing Lean facts, bounded by `timeout_ms`.

        A match is only not refuted by what is known: its missing facts may be false. `transfer_gaps`
        groups the matching constructions by operator and missing facts; it lists open cases, not
        laws. With `axioms`, `requires` names axioms that suffice for the match and of which none can
        be left out. Matches whose axioms were not worked out in time are left out and reported as a
        timeout."""
        raw_qe = qe._engine if hasattr(qe, "_engine") else qe
        return _rows_rs.near_misses_study(
            raw_qe,
            self._rs,
            max_unknown=max_unknown,
            max_rows=max_rows,
            per_row_limit=per_row_limit,
            include_constructions=include_constructions,
            include_binary=include_binary,
            binary_seed_limit=binary_seed_limit,
            binary_operators=list(binary_operators) if binary_operators is not None else None,
            axioms=list(axioms) if axioms is not None else None,
            timeout_ms=timeout_ms,
        )

    def patterns(self, *, limit: int | None = None, offset: int = 0) -> list[str]:
        return self._rs.patterns(limit=limit, offset=offset)


class Study:
    """One study (canonical dense/sparse slice or ad-hoc Rust SAT projection)."""

    def __init__(self, rs: _rows_rs.RsStudy):
        self._rs = rs

    @property
    def id(self) -> str:
        return self._rs.id

    @property
    def name(self) -> str:
        return self._rs.name

    @property
    def mode(self) -> str:
        return self._rs.mode

    @property
    def properties(self) -> list[str]:
        return self._rs.properties

    @property
    def ambient(self) -> list[str]:
        return self._rs.ambient

    @property
    def order(self) -> int:
        return self._rs.order

    @property
    def num_rows(self) -> int:
        return self._rs.num_rows

    @property
    def axiom_contexts(self) -> list[list[str]]:
        return self._rs.axiom_contexts

    def summary(self) -> dict[str, Any]:
        return self._rs.summary()

    def counts(self) -> dict[str, int]:
        return self._rs.counts()

    def rows(self, status: str = "unresolved") -> RowSet:
        """Select candidate rows matching `status` (default: strictly `unresolved`)."""
        return RowSet(self, self._rs.rows(status))

    def unresolved(self) -> RowSet:
        """Strictly unresolved rows (excludes ZFC witnesses, independent, and conditional)."""
        return self.rows("unresolved")

    def zfc_open(self) -> RowSet:
        """Rows not settled in ZFC (excludes ZFC witnesses and proved independent rows)."""
        return self.rows("zfc_open")

    def one_sided(self) -> RowSet:
        """Rows with only one conditional side (witness-only or refutation-only)."""
        return self.rows("one_sided")

    def independent(self) -> RowSet:
        return self.rows("independent")

    def zfc_witnesses(self) -> RowSet:
        return self.rows("zfc_witness")

    def candidates(self) -> RowSet:
        return self.rows("candidates")

    def where(self, expr: str, *, status: str = "candidates") -> RowSet:
        return RowSet(self, self._rs.where_expr(expr, status))

    def check(self, expr: str, *, witness_limit: int = 5) -> dict[str, Any]:
        """What-if impact and counterexample check for a hypothetical clause/expression."""
        return self._rs.check(expr, witness_limit=witness_limit)

    def axioms(self, *, status: str = "candidates") -> list[dict[str, Any]]:
        """Exact per-axiom-context conditional witness and refutation breakdown."""
        return self.rows(status).axioms()

    def eval_recipe(
        self,
        qe: Any,
        recipe: str,
        *,
        target: RowSet | None = None,
        axioms: Sequence[str] = (),
    ) -> dict[str, Any]:
        """Evaluate a construction recipe against this study and diff it against `target` (default: unresolved)."""
        raw_qe = qe._engine if hasattr(qe, "_engine") else qe
        tgt = target if target is not None else self.unresolved()
        return _rows_rs.eval_recipe_for_study(
            raw_qe,
            self._rs,
            tgt._rs,
            recipe,
            axioms=list(axioms),
        )


class RowEngine:
    """Top-level Rust-backed query engine across all canonical studies and the full theory."""

    def __init__(self, rs: _rows_rs.RsEngine, *, cache_hit: bool = False):
        self._rs = rs
        self.cache_hit = cache_hit

    @property
    def content_fingerprint(self) -> str:
        return self._rs.content_fingerprint

    @classmethod
    def from_content(cls, content: Content) -> RowEngine:
        """Build an in-memory engine directly from an already-loaded `Content` (ideal for tests)."""
        return cls(_compile_content(content, "in-memory"), cache_hit=False)

    def study_ids(self) -> list[str]:
        return self._rs.study_ids()

    def studies(self, *, sparse_only: bool = False, dense_only: bool = False) -> list[Study]:
        out = [Study(self._rs.study(sid)) for sid in self.study_ids()]
        if sparse_only:
            out = [s for s in out if s.mode == "sparse"]
        if dense_only:
            out = [s for s in out if s.mode == "dense"]
        return out

    def study(self, study_id: str) -> Study:
        return Study(self._rs.study(study_id))

    def summaries(
        self,
        studies: Sequence[str] | None = None,
        *,
        sparse_only: bool = False,
        dense_only: bool = False,
    ) -> list[dict[str, Any]]:
        if studies is not None:
            return [self.study(sid).summary() for sid in studies]
        all_s = self._rs.all_summaries()
        if sparse_only:
            all_s = [x for x in all_s if x["mode"] == "sparse"]
        if dense_only:
            all_s = [x for x in all_s if x["mode"] == "dense"]
        return all_s

    def project(
        self,
        properties: Sequence[str],
        *,
        ambient: Sequence[str] = (),
        candidate_limit: int = 100_000,
    ) -> Study:
        """Project the canonical theory onto an arbitrary `(properties, ambient)` set in Rust."""
        rs_study = self._rs.project(list(properties), list(ambient), candidate_limit)
        return Study(rs_study)

    def count_projected(
        self,
        properties: Sequence[str],
        *,
        ambient: Sequence[str] = (),
        assumptions: Sequence[tuple[str, bool]] = (),
    ) -> dict[str, int]:
        """Exact projected `#SAT` count of ZFC-consistent rows without materializing them."""
        return self._rs.count_projected(list(properties), list(ambient), list(assumptions))

    def check_all(self, expr: str, *, witness_limit: int = 5) -> list[dict[str, Any]]:
        """Check a hypothetical clause/expression across every study containing its properties."""
        return self._rs.check_all(expr, witness_limit=witness_limit)

    def pockets_all(
        self,
        *,
        status: str = "unresolved",
        exclude_open_problems: bool = False,
        sparse_only: bool = False,
        dense_only: bool = False,
        max_size: int = 2,
        max_rows: int = 15,
        max_ratio: float = 0.35,
        ref_status: str = "zfc_witness",
        sort: str = "score",
        top: int | None = 30,
    ) -> tuple[list[dict[str, Any]], int]:
        """Scan all canonical studies for SAT-simplifying low-count pockets, merged and ranked."""
        all_rows: list[dict[str, Any]] = []
        for st in self.studies(sparse_only=sparse_only, dense_only=dense_only):
            rs = st.rows(status)
            if exclude_open_problems:
                rs = rs.where("~open_problem")
            if rs.count() <= 1:
                continue
            rows, _ = rs._pockets_with_total(
                max_size=max_size,
                max_rows=max_rows,
                max_ratio=max_ratio,
                ref_status=ref_status,
                sort=sort,
                top=None,
            )
            all_rows.extend(rows)

        if sort == "rows":
            all_rows.sort(key=lambda r: (r["target_count"], -r["score"], r["study"], r["literals"]))
        elif sort == "forced":
            all_rows.sort(
                key=lambda r: (-len(r["new_forced"]), r["target_count"], -r["new_zero_pairs"], r["study"])
            )
        elif sort == "clauses":
            all_rows.sort(key=lambda r: (-r["new_zero_pairs"], r["target_count"], r["study"]))
        elif sort == "d1":
            all_rows.sort(
                key=lambda r: (
                    -(r["d1_count"] / r["target_count"]),
                    r["target_count"],
                    -r["score"],
                    r["study"],
                )
            )
        elif sort == "safe":
            all_rows.sort(
                key=lambda r: (
                    not r["all_witnesses_safe"],
                    not r["zfc_safe"],
                    r["target_count"],
                    -r["score"],
                    r["study"],
                )
            )
        else:
            all_rows.sort(key=lambda r: (-r["score"], r["target_count"], r["size"], r["study"]))

        total = len(all_rows)
        if top is not None:
            all_rows = all_rows[:top]
        return all_rows, total


def _fingerprint(content_dir: Path) -> str:
    """The content, and the modules and list that decide which rows are pending."""
    from . import pending, profile_clauses

    h = hashlib.sha256(_rows_rs.py_fingerprint_content(str(content_dir)).encode())
    for path in (pending.__file__, profile_clauses.__file__, profile_clauses.QUOTIENT_INPUTS):
        h.update(Path(path).read_bytes())
    return h.hexdigest()


def open_engine(
    *,
    content_dir: Path = CONTENT_DIR,
    cache_path: Path | None = DEFAULT_CACHE_PATH,
    refresh: bool = False,
    use_cache: bool = True,
) -> RowEngine:
    """Open the Rust row query engine, using the automatically invalidated binary cache."""
    content_dir = Path(content_dir)
    fp = _fingerprint(content_dir)

    if not use_cache or cache_path is None:
        c = load_content(content_dir)
        return RowEngine(_compile_content(c, fp), cache_hit=False)

    cache_path = Path(cache_path)
    if not refresh and cache_path.is_file():
        try:
            rs = _rows_rs.RsEngine.load_file(str(cache_path))
            if rs.content_fingerprint == fp:
                return RowEngine(rs, cache_hit=True)
        except RuntimeError:
            pass

    cache_path.parent.mkdir(parents=True, exist_ok=True)
    lock_path = cache_path.parent / ".snapshot.lock"
    with lock_path.open("a+", encoding="utf-8") as lf:
        fcntl.flock(lf.fileno(), fcntl.LOCK_EX)
        try:
            if not refresh and cache_path.is_file():
                try:
                    rs = _rows_rs.RsEngine.load_file(str(cache_path))
                    if rs.content_fingerprint == fp:
                        return RowEngine(rs, cache_hit=True)
                except RuntimeError:
                    pass
            c = load_content(content_dir)
            rs = _compile_content(c, fp)
            rs.save_file(str(cache_path))
            return RowEngine(rs, cache_hit=False)
        finally:
            fcntl.flock(lf.fileno(), fcntl.LOCK_UN)


def open_query_engine(
    *,
    content_dir: Path = CONTENT_DIR,
    cache_dir: Path | None = DEFAULT_CACHE_PATH.parent,
    refresh: bool = False,
    use_cache: bool = True,
) -> Any:
    """Open the Rust `tbe-query-core` `Engine` (lean-only), using `query_kb`'s own cache so
    edits to `content/certificates/*/witnesses.json` do not force a KB rebuild."""
    from .query_kb import compile_kb_json

    content_dir = Path(content_dir)
    c_kb = None if content_dir == CONTENT_DIR else load_content(content_dir)
    kb_json = compile_kb_json(
        c_kb,
        lean_only=True,
        include_open_problems=False,
        use_cache=use_cache and not refresh and content_dir == CONTENT_DIR,
    )
    return _rows_rs.Engine.from_json(kb_json)


# ---------------------------------------------------------------------------
# Formatting & CLI


def _fmt_table(headers: Sequence[str], rows: Sequence[Sequence[Any]], right_align: set[int]) -> str:
    str_rows = [[str(v) for v in r] for r in rows]
    widths = [len(h) for h in headers]
    for r in str_rows:
        for i, cell in enumerate(r):
            if len(cell) > widths[i]:
                widths[i] = len(cell)

    def fmt_line(vals: Sequence[str]) -> str:
        return "  ".join(
            val.rjust(widths[i]) if i in right_align else val.ljust(widths[i])
            for i, val in enumerate(vals)
        )

    lines = [fmt_line(headers), "  ".join("-" * w for w in widths)]
    lines.extend(fmt_line(r) for r in str_rows)
    return "\n".join(lines)


def _fmt_markdown(headers: Sequence[str], rows: Sequence[Sequence[Any]], right_align: set[int]) -> str:
    lines = ["| " + " | ".join(headers) + " |"]
    sep = ["---:" if i in right_align else "---" for i in range(len(headers))]
    lines.append("| " + " | ".join(sep) + " |")
    for r in rows:
        lines.append("| " + " | ".join(str(v) for v in r) + " |")
    return "\n".join(lines)


def _emit_tabular(
    fmt: str,
    headers: Sequence[str],
    rows: Sequence[Sequence[Any]],
    raw_json: Any,
    right_align: set[int],
) -> None:
    if fmt == "json":
        sys.stdout.write(json.dumps(raw_json, indent=2, ensure_ascii=False) + "\n")
    elif fmt == "csv":
        buf = io.StringIO()
        writer = csv.writer(buf)
        writer.writerow(headers)
        writer.writerows(rows)
        sys.stdout.write(buf.getvalue())
    elif fmt == "md":
        print(_fmt_markdown(headers, rows, right_align))
    else:
        print(_fmt_table(headers, rows, right_align))


def _parse_csv_list(text: str | None) -> list[str]:
    if not text:
        return []
    return [tok.strip() for tok in text.split(",") if tok.strip()]


def _parse_assumptions(text: str | None) -> list[tuple[str, bool]]:
    out = []
    for tok in _parse_csv_list(text):
        if tok.startswith("~") or tok.startswith("!"):
            out.append((tok[1:].strip(), False))
        else:
            out.append((tok, True))
    return out


def _select_rowset(study: Study, status: str, where: str | None) -> RowSet:
    rs = study.rows(status)
    if where:
        rs = rs.where(where)
    return rs


def _fmt_lits(lits: Sequence[tuple[str, bool]]) -> str:
    return ", ".join(p if v else f"~{p}" for p, v in lits)


def _fmt_props(props: Sequence[str]) -> str:
    return ", ".join(props) if props else "(none)"


def _fmt_flips(flips: Sequence[tuple[str, bool]] | None) -> str:
    if not flips:
        return ""
    return ", ".join(f"+{p}" if v else f"-{p}" for p, v in flips)


def _fmt_forced_summary(
    forced: Sequence[tuple[str, bool]],
    *,
    show_all: bool = False,
    max_pos: int = 24,
    max_neg: int = 10,
) -> str:
    """Format forced literals positive-first so positive facts are never buried behind negations."""
    if not forced:
        return "none"
    pos = [p for p, v in forced if v]
    neg = [f"~{p}" for p, v in forced if not v]
    if show_all:
        parts = []
        if pos:
            parts.append(", ".join(pos))
        if neg:
            parts.append(", ".join(neg))
        return ", ".join(parts)
    parts = []
    if pos:
        shown_p = ", ".join(pos[:max_pos])
        if len(pos) > max_pos:
            shown_p += f", ... (+{len(pos) - max_pos} more pos)"
        parts.append(shown_p)
    if neg:
        shown_n = ", ".join(neg[:max_neg])
        if len(neg) > max_neg:
            shown_n += f", ... (+{len(neg) - max_neg} more neg)"
        parts.append(shown_n)
    return " | ".join(parts) if (pos and neg) else "".join(parts)


def _add_common_filter_args(p: argparse.ArgumentParser, default_status: str = "unresolved") -> None:
    p.add_argument(
        "--status",
        default=default_status,
        help=f"Row status preset or boolean expression (default: {default_status}). "
             "Presets: unresolved, zfc_open, one_sided, unwitnessed, unrefuted, "
             "pending, zfc_witness, independent, cond_witness_only, cond_refuted_only, "
             "witnessed, resolved, candidates, open_problem.",
    )
    p.add_argument(
        "--where",
        default=None,
        help="Boolean filter expression over properties/statuses/axioms (e.g. 'connected & ~compact').",
    )
    p.add_argument("--format", choices=["table", "json", "csv", "md"], default="table")


def main(argv: Sequence[str] | None = None) -> int:
    ap = argparse.ArgumentParser(
        prog="python -m topology_by_example.rows",
        description="Fast Rust-backed, independence-aware query engine over study rows.",
    )
    ap.add_argument("--content", type=Path, default=CONTENT_DIR, help="Path to content/ directory.")
    ap.add_argument("--cache", type=Path, default=DEFAULT_CACHE_PATH, help="Binary snapshot cache path.")
    ap.add_argument("--refresh", action="store_true", help="Force rebuild of the binary cache.")
    ap.add_argument("--no-cache", action="store_true", help="Bypass the disk cache completely.")
    sub = ap.add_subparsers(dest="cmd", required=True)

    p = sub.add_parser("summary", help="Full 6-way resolution counts (with independence) across studies.")
    p.add_argument("--studies", default=None, help="Comma-separated study IDs.")
    p.add_argument("--sparse-only", action="store_true")
    p.add_argument("--dense-only", action="store_true")
    p.add_argument("--format", choices=["table", "json", "csv", "md"], default="table")

    p = sub.add_parser("count", help="Count rows matching a status and filter expression.")
    p.add_argument("study")
    _add_common_filter_args(p)

    p = sub.add_parser("marginals", help="Per-property fraction of selected rows where each property holds.")
    p.add_argument("study")
    p.add_argument("--sort", default="index", choices=["index", "true_frac", "true_frac_asc", "entropy", "imbalance", "diff"])
    p.add_argument("--ref-status", default=None, help="Reference status for contrast (default: zfc_witness).")
    p.add_argument("--hide-forced", action="store_true", help="Omit properties that are constant across the selection.")
    p.add_argument("--show-forced", action="store_true", help="Print the full untruncated list of forced properties in the header.")
    _add_common_filter_args(p)

    p = sub.add_parser("pairs", help="Pairwise TT/TF/FT/FF counts, fractions, MI, rare cells, and theorem impact.")
    p.add_argument("study")
    p.add_argument("--props", default=None, help="Restrict both axes to comma-separated subset of properties.")
    p.add_argument("--with", dest="with_props", default=None, help="Keep only pairs touching at least one listed property.")
    p.add_argument(
        "--sort",
        default="impact",
        choices=["index", "impact", "mi", "entropy", "imbalance", "max_cell", "min_cell"],
    )
    p.add_argument("--only-missing-witness", action="store_true", help="Keep only pairs with an unwitnessed cell.")
    p.add_argument("--max-cell-count", type=int, default=None, help="Keep only pairs with a positive cell <= N rows.")
    p.add_argument("--top", type=int, default=30, help="Limit output rows (0 = all).")
    p.add_argument("--ref-status", default=None, help="Reference witness status (default: witnessed).")
    _add_common_filter_args(p)

    p = sub.add_parser("group-by", help="Group selected rows by assignments to a tuple of properties.")
    p.add_argument("study")
    p.add_argument("props", help="Comma-separated property IDs.")
    _add_common_filter_args(p)

    p = sub.add_parser("splits", help="Rank 1- or 2-property splits to partition remaining unresolved rows.")
    p.add_argument("study")
    p.add_argument("--k", type=int, choices=[1, 2], default=1)
    p.add_argument("--metric", choices=["entropy", "balance", "forced"], default="entropy")
    p.add_argument("--top", type=int, default=20)
    _add_common_filter_args(p)

    p = sub.add_parser("gaps", help="Minimal unwitnessed combinations present in the selected rows.")
    p.add_argument("study")
    p.add_argument("--max-size", type=int, default=3)
    p.add_argument("--witness-status", default="witnessed", help="Witness pool (default: witnessed; or zfc_witness).")
    p.add_argument("--no-dedup", action="store_true", help="Disable clustering of gaps hitting the exact same row set.")
    p.add_argument("--cover", action="store_true", help="Order by greedy set-cover with marginal & cumulative coverage.")
    p.add_argument("--auto", action="store_true", help="Automatically raise --max-size (up to 5) if empty.")
    p.add_argument("--show-aliases", action="store_true", help="Include equivalent alias combinations in table output.")
    p.add_argument("--top", type=int, default=50, help="Limit output rows (0 = all).")
    _add_common_filter_args(p)

    p = sub.add_parser("implications", help="Candidate implications safe against witnesses, ranked by rows killed.")
    p.add_argument("study")
    p.add_argument("--max-premises", type=int, default=2)
    p.add_argument("--witness-status", default="witnessed")
    p.add_argument("--no-dedup", action="store_true", help="Disable clustering of equivalent clauses hitting the same rows.")
    p.add_argument("--cover", action="store_true", help="Order by greedy set-cover with marginal & cumulative coverage.")
    p.add_argument("--auto", action="store_true", help="Automatically raise --max-premises if empty.")
    p.add_argument("--show-aliases", action="store_true", help="Include equivalent alias clauses in table output.")
    p.add_argument("--top", type=int, default=30, help="Limit output rows (0 = all).")
    _add_common_filter_args(p)

    p = sub.add_parser("list", help="Inspect concrete rows with readable properties, statuses, and provenance.")
    p.add_argument("study")
    p.add_argument("--limit", type=int, default=50)
    p.add_argument("--offset", type=int, default=0)
    p.add_argument("--diff", action="store_true", help="Show only properties varying across the selected rows.")
    p.add_argument("--show-forced", action="store_true", help="Print the complete untruncated forced-property list.")
    p.add_argument("--bits", action="store_true", help="Include raw binary pattern column.")
    p.add_argument(
        "--nearest",
        nargs="?",
        const="zfc_witness",
        default=None,
        metavar="STATUS",
        help="Show nearest witness distance, flipped properties, and recipe (default status: zfc_witness).",
    )
    _add_common_filter_args(p)

    p = sub.add_parser(
        "pockets",
        help="Find tiny 1- or 2-literal pockets whose elimination simplifies the remaining SAT theory.",
    )
    p.add_argument("study", nargs="?", default=None, help="Study ID (omit or pass --all to scan all studies).")
    p.add_argument("--all", dest="all_studies", action="store_true", help="Scan across all canonical studies.")
    p.add_argument("--sparse-only", action="store_true", help="With --all, scan only sparse studies.")
    p.add_argument("--dense-only", action="store_true", help="With --all, scan only dense studies.")
    p.add_argument("--max-size", type=int, choices=[1, 2], default=2, help="Max pocket size (1 or 2; default: 2).")
    p.add_argument("--max-rows", type=int, default=15, help="Max rows in a pocket (0 = auto; default: 15).")
    p.add_argument("--max-ratio", type=float, default=0.35, help="For size-2 pockets, max cnt / min_marginal ratio (default: 0.35).")
    p.add_argument("--ref-status", default="zfc_witness", help="Reference witness pool for d=1 count (default: zfc_witness).")
    p.add_argument("--sort", default="score", choices=["score", "rows", "forced", "clauses", "d1", "safe"])
    p.add_argument("--exclude-open-problems", action="store_true", help="Exclude rows tagged with an existing open problem.")
    p.add_argument("--show-aliases", action="store_true", help="Include equivalent alias clauses in table output.")
    p.add_argument("--top", type=int, default=25, help="Limit output rows (0 = all).")
    _add_common_filter_args(p)

    p = sub.add_parser("check", help="What-if impact and witness counterexample check for a hypothetical clause.")
    p.add_argument("arg1", help="Study ID, or boolean expression when --all is set.")
    p.add_argument("arg2", nargs="?", default=None, help="Boolean expression (required unless --all is set).")
    p.add_argument("--all", dest="all_studies", action="store_true", help="Check across every study containing the expression's properties.")
    p.add_argument("--witness-limit", type=int, default=5, help="Max sample counterexamples per category (default: 5).")
    p.add_argument("--format", choices=["table", "json", "csv", "md"], default="table")

    p = sub.add_parser("axioms", help="Exact per-axiom-context conditional witness and refutation breakdown.")
    p.add_argument("study")
    _add_common_filter_args(p, default_status="candidates")

    p = sub.add_parser("neighbors", help="Hamming-distance frontier to witnesses and aggregated single-property flips.")
    p.add_argument("study")
    p.add_argument("--ref-status", default="zfc_witness", help="Reference witness pool (default: zfc_witness).")
    p.add_argument("--max-dist", type=int, default=1, help="Distance threshold for frontier summary (default: 1).")
    p.add_argument("--top", type=int, default=20, help="Max 1-flip entries to show (default: 20).")
    p.add_argument("--examples", type=int, default=2, help="Example witness recipes per 1-flip (default: 2).")
    _add_common_filter_args(p)

    p = sub.add_parser("witness-targets", help="Rank unresolved rows by how many minimal unwitnessed gaps one space closes.")
    p.add_argument("study")
    p.add_argument("--max-size", type=int, default=3, help="Max minimal-gap size to cover (auto-steps if empty; default: 3).")
    p.add_argument("--witness-status", default="witnessed", help="Witness pool (default: witnessed).")
    p.add_argument("--no-cover", action="store_true", help="Rank by total gaps closed rather than greedy set-cover.")
    p.add_argument("--top", type=int, default=15)
    p.add_argument("--diff", action="store_true", help="Show only properties varying across the selected rows.")
    p.add_argument("--bits", action="store_true", help="Include raw binary pattern column.")
    _add_common_filter_args(p)

    p = sub.add_parser("generators", help="Bitwise meet (AND, product-like) or join (OR) irreducibility and unlock cover.")
    p.add_argument("study")
    p.add_argument("--base-status", default="zfc_witness", help="Existing witness base pool (default: zfc_witness).")
    p.add_argument("--op", choices=["and", "or"], default="and", help="Bitwise closure operator (default: and).")
    p.add_argument("--no-cover", action="store_true", help="Rank by direct unlock rather than greedy set-cover.")
    p.add_argument("--top", type=int, default=20)
    p.add_argument("--diff", action="store_true", help="Show only properties varying across the selected rows.")
    p.add_argument("--bits", action="store_true", help="Include raw binary pattern column.")
    _add_common_filter_args(p)

    p = sub.add_parser(
        "discover",
        help="Timeout-bounded parallel Rust witness discovery (named + unary + binary + backward search).",
    )
    p.add_argument("study", nargs="?", default=None, help="Study ID (omit or pass --all for all sparse studies).")
    p.add_argument("--all", dest="all_studies", action="store_true", help="Scan across all sparse studies.")
    p.add_argument("--operators", default=None, help="Comma-separated operator IDs (default: all Lean unary + binary).")
    p.add_argument("--axioms", default="", help="Comma-separated active axiom IDs for conditional witness discovery.")
    p.add_argument("--sweep-axioms", action="store_true", help="Sweep consistency-covered axiom contexts (strictly bounded by --sweep-timeout-ms).")
    p.add_argument("--sweep-timeout-ms", type=int, default=15000, help="Overall wall-clock cap in ms for --sweep-axioms (default: 15000).")
    p.add_argument("--no-study-seeds", action="store_true", help="Do not seed from existing study witnesses.")
    p.add_argument("--no-expand-unary-seeds", action="store_true", help="Do not retain non-hit depth-1 unary images as binary seeds.")
    p.add_argument("--no-unary", action="store_true", help="Skip unary operator pass.")
    p.add_argument("--no-binary", action="store_true", help="Skip binary operator pass.")
    p.add_argument("--rounds", type=int, default=2, help="Multi-round closure iterations (default: 2).")
    p.add_argument("--backward-limit", type=int, default=12, help="Max target rows for backward search (default: 12).")
    p.add_argument("--max-depth", type=int, default=2, help="Max depth for backward search (default: 2).")
    p.add_argument("--timeout-ms", type=int, default=5000, help="Hard wall-clock timeout per study in ms (default: 5000).")
    p.add_argument("--exclude-open-problems", action="store_true", help="Exclude rows tagged with an open problem.")
    p.add_argument("--apply", action="store_true", help="Verify and write discovered witnesses (ZFC to witnesses.json; with --axioms to slice conditional_recipes).")
    _add_common_filter_args(p)

    p = sub.add_parser(
        "near-misses",
        help="Timeout-bounded Rust scan for 0-contradiction near-misses aggregated by missing Lean facts.",
    )
    p.add_argument("study", nargs="?", default=None, help="Study ID (omit or pass --all for all sparse studies).")
    p.add_argument("--all", dest="all_studies", action="store_true", help="Scan across all sparse studies.")
    p.add_argument("--max-unknown", type=int, default=2, help="Max unknown properties allowed (default: 2).")
    p.add_argument("--max-rows", type=int, default=0, help="Max selected rows to scan per study (0 = all up to timeout).")
    p.add_argument("--include-constructions", action="store_true", help="Also try unary constructions.")
    p.add_argument("--include-binary", action="store_true", help="Also try binary constructions (product/sum by default) over a curated study-diverse shortlist.")
    p.add_argument("--binary-seed-limit", type=int, default=200, help="Max curated shortlist seeds for --include-binary (default: 200; 0 = all).")
    p.add_argument("--binary-operators", default="", help="Comma-separated Lean binary operators for --include-binary (default: product,sum; or 'all').")
    p.add_argument("--axioms", default="", help="Comma-separated active axiom IDs for conditional near-miss scanning.")
    p.add_argument("--sweep-axioms", action="store_true", help="Sweep consistency-covered axiom contexts (strictly bounded by --sweep-timeout-ms).")
    p.add_argument("--sweep-timeout-ms", type=int, default=15000, help="Overall wall-clock cap in ms for --sweep-axioms (default: 15000).")
    p.add_argument("--group-by-operator", action="store_true", help="Group construction near-misses by (operator, missing_facts): open cases, not laws.")
    p.add_argument("--exclude-open-problems", action="store_true", help="Exclude rows tagged with an open problem.")
    p.add_argument("--timeout-ms", type=int, default=5000, help="Hard wall-clock timeout per study in ms (default: 5000).")
    p.add_argument("--top", type=int, default=25, help="Max aggregated obligations to display (default: 25).")
    p.add_argument("--per-study", type=int, default=0, help="With --all, cap obligations per study before merging (0 = unlimited).")
    _add_common_filter_args(p)

    p = sub.add_parser(
        "transfer-gaps",
        help="Rank facts still unknown for unary and binary constructions, by operator and target rows (open cases, not laws).",
    )
    p.add_argument("study", nargs="?", default=None, help="Study ID (omit or pass --all for all sparse studies).")
    p.add_argument("--all", dest="all_studies", action="store_true", help="Scan across all sparse studies.")
    p.add_argument("--max-unknown", type=int, default=1, help="Max unknown properties allowed (default: 1).")
    p.add_argument("--max-rows", type=int, default=0, help="Max selected rows to scan per study (0 = all up to timeout).")
    p.add_argument("--binary-seed-limit", type=int, default=200, help="Max curated shortlist seeds for binary operators (default: 200; 0 = all).")
    p.add_argument("--binary-operators", default="all", help="Comma-separated Lean binary operators (default: all).")
    p.add_argument("--axioms", default="", help="Comma-separated active axiom IDs.")
    p.add_argument("--sweep-axioms", action="store_true", help="Sweep consistency-covered axiom contexts.")
    p.add_argument("--sweep-timeout-ms", type=int, default=15000, help="Overall wall-clock cap in ms for --sweep-axioms (default: 15000).")
    p.add_argument("--exclude-open-problems", action="store_true", help="Exclude rows tagged with an open problem.")
    p.add_argument("--timeout-ms", type=int, default=5000, help="Hard wall-clock timeout per study in ms (default: 5000).")
    p.add_argument("--top", type=int, default=25, help="Max transfer gaps to display (default: 25).")
    p.add_argument("--per-study", type=int, default=0, help="With --all, cap gaps per study before merging (0 = unlimited).")
    _add_common_filter_args(p)

    p = sub.add_parser(
        "eval",
        help="Evaluate a candidate recipe against a study and diff against the nearest target row.",
    )
    p.add_argument("study")
    p.add_argument("recipe", help="Recipe string, e.g. 'product(circle-two-origins, compact-uncountable-star)'.")
    p.add_argument("--axioms", default="", help="Comma-separated active axiom IDs.")
    _add_common_filter_args(p)

    p = sub.add_parser("project", help="Ad-hoc Rust SAT projection or exact #SAT count over arbitrary properties.")
    p.add_argument("--properties", required=True, help="Comma-separated canonical property IDs.")
    p.add_argument("--ambient", default="", help="Comma-separated ambient property IDs.")
    p.add_argument("--assumptions", default="", help="Signed assumptions for --count-only (e.g. 'connected,~compact').")
    p.add_argument("--limit", type=int, default=100_000)
    p.add_argument("--count-only", action="store_true", help="Exact projected #SAT without materializing rows.")
    p.add_argument("--view", choices=["summary", "marginals", "pairs", "gaps"], default="summary")
    p.add_argument("--top", type=int, default=30)
    _add_common_filter_args(p)

    sub.add_parser("refresh", help="Rebuild the binary snapshot cache and report timing.")

    args = ap.parse_args(argv)
    t0 = time.perf_counter()
    eng = open_engine(
        content_dir=args.content,
        cache_path=None if args.no_cache else args.cache,
        refresh=args.refresh or args.cmd == "refresh",
        use_cache=not args.no_cache,
    )
    elapsed_ms = (time.perf_counter() - t0) * 1000.0

    if args.cmd == "refresh":
        sums = eng.summaries()
        print(f"Rebuilt snapshot ({len(sums)} studies, fp={eng.content_fingerprint[:12]}) in {elapsed_ms:.1f} ms")
        return 0

    if args.cmd == "summary":
        studies_arg = _parse_csv_list(args.studies) if args.studies else None
        sums = eng.summaries(studies_arg, sparse_only=args.sparse_only, dense_only=args.dense_only)
        headers = [
            "study", "props", "amb", "mode", "cands", "zfc", "indep",
            "cond_w", "cond_r", "pending", "unres", "zfc_open", "open_pr",
        ]
        rows = [
            [
                s["id"], s["num_properties"], len(s["ambient"]), s["mode"],
                s["candidates"], s["zfc_witness"], s["independent"],
                s["cond_witness_only"], s["cond_refuted_only"], s["pending"], s["unresolved"],
                s["zfc_open"], s["open_problem"],
            ]
            for s in sums
        ]
        _emit_tabular(args.format, headers, rows, sums, {1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12})
        return 0

    if args.cmd == "project":
        props = _parse_csv_list(args.properties)
        ambient = _parse_csv_list(args.ambient)
        if args.count_only:
            res = eng.count_projected(props, ambient=ambient, assumptions=_parse_assumptions(args.assumptions))
            if args.format == "json":
                print(json.dumps(res, indent=2))
            else:
                print(f"projected ZFC-consistent rows: {res['count']} "
                      f"(nodes={res['nodes']}, cache_hits={res['cache_hits']}, sat_calls={res['sat_calls']})")
            return 0
        study = eng.project(props, ambient=ambient, candidate_limit=args.limit)
        if args.view == "summary":
            s = study.summary()
            headers = ["study", "props", "amb", "cands", "zfc", "indep", "cond_w", "cond_r", "unres", "zfc_open"]
            row = [[s["id"], s["num_properties"], len(s["ambient"]), s["candidates"], s["zfc_witness"],
                    s["independent"], s["cond_witness_only"], s["cond_refuted_only"], s["unresolved"], s["zfc_open"]]]
            _emit_tabular(args.format, headers, row, s, {1, 2, 3, 4, 5, 6, 7, 8, 9})
            return 0
        rs = _select_rowset(study, args.status, args.where)
        if args.view == "marginals":
            ms = rs.marginals(sort="true_frac")
            headers = ["property", "true", "false", "total", "true%", "entropy", "forced", "ref_true%"]
            rows = [[m["property"], m["true_count"], m["false_count"], m["total"],
                     f"{100*m['true_frac']:.1f}%", f"{m['entropy']:.3f}",
                     "" if m["forced"] is None else ("T" if m["forced"] else "F"),
                     f"{100*m['ref_true_frac']:.1f}%"] for m in ms]
            _emit_tabular(args.format, headers, rows, ms, {1, 2, 3, 4, 5, 7})
        elif args.view == "pairs":
            ps = rs.pairs(sort="impact", top=args.top or None)
            headers = ["prop_a", "prop_b", "TT", "TF", "FT", "FF", "MI", "miss_cnt", "miss_cell"]
            rows = [[p["prop_a"], p["prop_b"], p["tt"], p["tf"], p["ft"], p["ff"],
                     f"{p['mutual_info']:.3f}", p["max_missing_witness_count"],
                     "" if p["max_missing_witness_cell"] is None else
                     ("T" if p["max_missing_witness_cell"][0] else "F") + ("T" if p["max_missing_witness_cell"][1] else "F")]
                    for p in ps]
            _emit_tabular(args.format, headers, rows, ps, {2, 3, 4, 5, 6, 7})
        else:
            gs = rs.minimal_gaps(max_size=3, top=args.top or None)
            headers = ["size", "combination", "rows", "frac", "zfc_safe", "all_wit_safe"]
            rows = [[g["size"], ", ".join(p if v else f"~{p}" for p, v in g["literals"]),
                     g["target_count"], f"{100*g['target_frac']:.1f}%", g["zfc_safe"], g["all_witnesses_safe"]]
                    for g in gs]
            _emit_tabular(args.format, headers, rows, gs, {0, 2, 3})
        return 0

    if args.cmd == "check":
        if args.all_studies:
            if args.arg2 is not None:
                ap.error("check --all takes only one positional argument: <expr>")
            expr = args.arg1
            reports = eng.check_all(expr, witness_limit=args.witness_limit)
        else:
            if args.arg2 is None:
                ap.error("check requires <study> <expr>, or pass --all <expr>")
            study = eng.study(args.arg1)
            expr = args.arg2
            reports = [study.check(expr, witness_limit=args.witness_limit)]

        headers = [
            "study", "match", "zfc", "indep", "cond_w", "cond_r",
            "unres", "open_pr", "unres%", "zfc_safe", "all_wit_safe",
        ]
        rows = [
            [
                r["study"],
                r["counts"]["total"],
                r["counts"]["zfc_witness"],
                r["counts"]["independent"],
                r["counts"]["cond_witness_only"],
                r["counts"]["cond_refuted_only"],
                r["counts"]["unresolved"],
                r["counts"]["open_problem"],
                f"{100 * r['unresolved_frac']:.1f}%",
                r["zfc_safe"],
                r["all_witnesses_safe"],
            ]
            for r in reports
        ]
        raw_out: Any = reports if args.all_studies else reports[0]
        _emit_tabular(args.format, headers, rows, raw_out, {1, 2, 3, 4, 5, 6, 7, 8})
        if args.format == "table" and args.witness_limit > 0:
            for r in reports:
                zfc_ex = r["zfc_counterexamples"]
                cond_ex = r["cond_counterexamples"]
                if not zfc_ex and not cond_ex:
                    continue
                prefix = f"[{r['study']}] " if args.all_studies else ""
                if zfc_ex:
                    samples = "; ".join(
                        ex["zfc_recipe"] or _fmt_props(ex["true_props"]) for ex in zfc_ex
                    )
                    extra = (
                        f" (+{r['counts']['zfc_witness'] - len(zfc_ex)} more)"
                        if r["counts"]["zfc_witness"] > len(zfc_ex)
                        else ""
                    )
                    print(f"{prefix}ZFC counterexamples: {samples}{extra}")
                if cond_ex:
                    parts = []
                    for ex in cond_ex:
                        if ex["cond_witnesses"]:
                            ctx, rec = ex["cond_witnesses"][0]
                            parts.append(f"[{','.join(ctx)}] {rec}")
                        else:
                            parts.append(_fmt_props(ex["true_props"]))
                    total_cw = r["counts"]["cond_witness_only"] + r["counts"]["independent"]
                    extra = f" (+{total_cw - len(cond_ex)} more)" if total_cw > len(cond_ex) else ""
                    print(f"{prefix}Conditional counterexamples: {'; '.join(parts)}{extra}")
        return 0

    if args.cmd == "pockets":
        scan_all = args.all_studies or args.study is None
        top_arg = args.top if args.top > 0 else None
        if scan_all:
            if args.where:
                ap.error("pockets --all does not accept --where (property names are study-specific)")
            pks, total_matching = eng.pockets_all(
                status=args.status,
                exclude_open_problems=args.exclude_open_problems,
                sparse_only=args.sparse_only,
                dense_only=args.dense_only,
                max_size=args.max_size,
                max_rows=args.max_rows,
                max_ratio=args.max_ratio,
                ref_status=args.ref_status,
                sort=args.sort,
                top=top_arg,
            )
        else:
            st = eng.study(args.study)
            rs_p = _select_rowset(st, args.status, args.where)
            if args.exclude_open_problems:
                rs_p = rs_p.where("~open_problem")
            pks, total_matching = rs_p._pockets_with_total(
                max_size=args.max_size,
                max_rows=args.max_rows,
                max_ratio=args.max_ratio,
                ref_status=args.ref_status,
                sort=args.sort,
                top=top_arg,
            )

        if args.format == "table" and not pks:
            print(
                f"No simplifying pockets found (max_size={args.max_size}, max_rows={args.max_rows}). "
                "Try raising --max-rows or --max-ratio."
            )
            return 0

        has_aliases = any(p["aliases"] for p in pks)
        headers: list[str] = []
        right_align: set[int] = set()
        if scan_all:
            headers.append("study")
        right_align.add(len(headers))
        headers.extend(["sz", "pocket"])
        if has_aliases:
            right_align.add(len(headers))
            headers.append("equiv")
        right_align.update({len(headers), len(headers) + 1, len(headers) + 2, len(headers) + 3, len(headers) + 4, len(headers) + 5})
        headers.extend(["rows", "of", "+vars", "+2cl", "d1", "open", "wit", "score"])
        right_align.add(len(headers) - 1)
        if args.show_aliases and has_aliases:
            headers.append("aliases")

        rows = []
        for p in pks:
            r: list[Any] = []
            if scan_all:
                r.append(p["study"])
            r.extend([p["size"], _fmt_lits(p["literals"])])
            if has_aliases:
                r.append(f"+{len(p['aliases'])}" if p["aliases"] else "")
            if p["all_witnesses_safe"]:
                wit_label = "0 (ALL_SAFE)"
            elif p["zfc_safe"]:
                wit_label = f"0z/{p['all_witness_count']}c"
            else:
                wit_label = str(p["zfc_witness_count"])
            of_label = (
                f"{p['min_marginal']}" if p["size"] == 2 else f"{p['study_target_total']}"
            )
            r.extend([
                p["target_count"],
                of_label,
                len(p["new_forced"]),
                p["new_zero_pairs"],
                f"{p['d1_count']}/{p['target_count']}",
                p["open_problem_count"],
                wit_label,
                f"{p['score']:.2f}",
            ])
            if args.show_aliases and has_aliases:
                r.append(" | ".join(_fmt_lits(al) for al in p["aliases"]))
            rows.append(r)

        _emit_tabular(args.format, headers, rows, pks, right_align)
        if args.format == "table":
            notes = []
            if top_arg is not None and len(pks) < total_matching:
                notes.append(f"showing {len(pks)} of {total_matching} pockets; pass --top 0 for all")
            if has_aliases and not args.show_aliases:
                notes.append("pass --show-aliases to inspect equivalent pockets")
            if notes:
                print(f"({'; '.join(notes)})")
        return 0

    if args.cmd == "discover":
        scan_all = args.all_studies or args.study is None
        if scan_all and args.where:
            ap.error("discover --all does not accept --where")
        qe = open_query_engine(
            content_dir=args.content,
            cache_dir=None if args.no_cache else args.cache.parent,
            refresh=args.refresh,
            use_cache=not args.no_cache,
        )
        ops = _parse_csv_list(args.operators) if args.operators else None
        target_studies = (
            [st for st in eng.studies(sparse_only=True) if st.rows(args.status).count() > 0]
            if scan_all
            else [eng.study(args.study)]
        )
        raw_axioms = _parse_csv_list(args.axioms) if args.axioms else []
        if raw_axioms and args.sweep_axioms:
            ap.error("discover: --axioms and --sweep-axioms are mutually exclusive")
        axiom_contexts: list[tuple[list[str], list[str] | None]] = []
        if args.sweep_axioms:
            from .content import axiom_closure, consistency_covered
            c_ax = load_content(args.content)
            seen_ctx: set[tuple[str, ...]] = set()
            cand_ctxs: list[tuple[str, ...]] = []
            for st in target_studies:
                for ax_info in st.axioms():
                    ctx = tuple(sorted(ax_info["axioms"]))
                    if ctx and ctx not in seen_ctx:
                        seen_ctx.add(ctx)
                        cand_ctxs.append(ctx)
            for sp in c_ax.spaces.values():
                if sp.requires:
                    ctx = tuple(sorted(sp.requires))
                    if ctx not in seen_ctx:
                        seen_ctx.add(ctx)
                        cand_ctxs.append(ctx)
            for ctx in sorted(cand_ctxs):
                if consistency_covered(c_ax, list(ctx)):
                    axiom_contexts.append((list(ctx), sorted(axiom_closure(c_ax, list(ctx)))))
            # Weaker contexts come first, so that --apply records an example under one of them.
            axiom_contexts.sort(key=lambda entry: (len(entry[1] or ()), entry[0]))
        elif raw_axioms:
            from .content import axiom_closure, consistency_covered
            c_ax = load_content(args.content)
            if args.apply and not consistency_covered(c_ax, raw_axioms):
                ap.error(f"discover --apply: axioms {raw_axioms!r} have no recorded joint consistency")
            axiom_contexts.append((raw_axioms, sorted(axiom_closure(c_ax, raw_axioms))))
        else:
            axiom_contexts.append(([], None))

        reports = []
        sweep_start = time.monotonic()
        sweep_budget_s = (args.sweep_timeout_ms / 1000.0) if (args.sweep_axioms and args.sweep_timeout_ms > 0) else None
        sweep_timed_out = False
        for raw_ax, closed_ax in axiom_contexts:
            if sweep_budget_s is not None and (time.monotonic() - sweep_start) >= sweep_budget_s:
                sweep_timed_out = True
                break
            for st in target_studies:
                if sweep_budget_s is not None and (time.monotonic() - sweep_start) >= sweep_budget_s:
                    sweep_timed_out = True
                    break
                rs_d = _select_rowset(st, args.status, args.where)
                if args.exclude_open_problems:
                    rs_d = rs_d.where("~open_problem")
                if rs_d.count() == 0:
                    continue
                eff_timeout_ms = args.timeout_ms
                if sweep_budget_s is not None:
                    rem_ms = int((sweep_budget_s - (time.monotonic() - sweep_start)) * 1000)
                    if rem_ms < 50:
                        sweep_timed_out = True
                        break
                    eff_timeout_ms = min(eff_timeout_ms, rem_ms)
                rep = rs_d.discover(
                    qe,
                    operators=ops,
                    axioms=closed_ax,
                    seed_study_witnesses=not args.no_study_seeds,
                    expand_unary_seeds=not args.no_expand_unary_seeds,
                    run_unary=not args.no_unary,
                    run_binary=not args.no_binary,
                    rounds=args.rounds,
                    backward_limit=args.backward_limit,
                    max_depth=args.max_depth,
                    timeout_ms=eff_timeout_ms,
                )
                rep["axioms"] = raw_ax
                reports.append(rep)

        cut_short = sum(1 for rep in reports if rep["timed_out"])
        if args.sweep_axioms and (sweep_timed_out or cut_short):
            print(
                f"sweep cut short: {cut_short} of {len(reports)} search(es) hit their time limit"
                + (f", and --sweep-timeout-ms {args.sweep_timeout_ms} ended the sweep early" if sweep_timed_out else ""),
                file=sys.stderr,
            )

        applied_counts: dict[str, int] = {}
        rejected_notes: dict[str, list[str]] = {}
        problem_notes: dict[str, list[str]] = {}
        if args.apply and not raw_axioms and not args.sweep_axioms:
            from .sparse_studies import (
                WITNESSES_FORMAT,
                check_witness,
                load_witnesses_config,
                solution_catalogue,
                write_witnesses_config,
            )
            c_apply = load_content(args.content)
            for rep in reports:
                if not rep["hits"]:
                    continue
                sid = rep["study"]
                sl = c_apply.slices[sid]
                if sl.sparse is None:
                    continue
                existing = load_witnesses_config(sl.sparse.path, sl.properties)["witnesses"]
                seen_pats = {w["pattern"] for w in existing}
                cat = solution_catalogue(c_apply, existing)
                added = 0
                for h in rep["hits"]:
                    if h["pattern"] in seen_pats:
                        continue
                    row_entry = {"pattern": h["pattern"], "recipe": h["recipe"]}
                    try:
                        check_witness(c_apply, sl, row_entry, catalogue=cat)
                    except (ValueError, KeyError) as exc:
                        rejected_notes.setdefault(sid, []).append(f"{h['recipe']}: {exc}")
                        continue
                    existing.append(row_entry)
                    seen_pats.add(h["pattern"])
                    added += 1
                    from .slices import row_problems
                    from .sparse_studies import word as sparse_word
                    settled = row_problems(c_apply, sl, sparse_word(h["pattern"]))
                    if settled:
                        pids = ", ".join(sorted({pid for pid, _ in settled}))
                        problem_notes.setdefault(sid, []).append(
                            f"{h['recipe']} settles open problem(s) [{pids}] — update content/problems/"
                        )
                if added > 0:
                    write_witnesses_config(
                        sl.sparse.path, {"format": WITNESSES_FORMAT, "witnesses": existing}
                    )
                applied_counts[sid] = added
        elif args.apply and (raw_axioms or args.sweep_axioms):
            from .sparse_studies import conditional_witnesses, recipe_pattern, word as sparse_word
            c_apply = load_content(args.content)
            by_study: dict[str, list[tuple[list[str], dict[str, Any]]]] = {}
            for rep in reports:
                for h in rep["hits"]:
                    by_study.setdefault(rep["study"], []).append((rep["axioms"], h))
            for sid, items in by_study.items():
                sl = c_apply.slices[sid]
                if sl.sparse is None:
                    continue
                existing_cond_rows = set(conditional_witnesses(c_apply, sl).keys())
                existing_recipes = {(e.recipe, e.axioms) for e in sl.sparse.conditional_recipes}
                new_entries: list[str] = []
                for rep_ax, h in items:
                    ax_tuple = tuple(rep_ax)
                    w = sparse_word(h["pattern"])
                    if w in existing_cond_rows or (h["recipe"], ax_tuple) in existing_recipes:
                        continue
                    try:
                        bits, _ = recipe_pattern(c_apply, sl.properties, h["recipe"], ax_tuple, sl.ambient)
                    except (ValueError, KeyError) as exc:
                        rejected_notes.setdefault(sid, []).append(f"{h['recipe']}: {exc}")
                        continue
                    if bits != w:
                        rejected_notes.setdefault(sid, []).append(
                            f"{h['recipe']}: pattern mismatch against recipe_pattern"
                        )
                        continue
                    try:
                        recipe_pattern(c_apply, sl.properties, h["recipe"], (), sl.ambient)
                    except (ValueError, KeyError):
                        pass  # (the row needs the axioms)
                    else:
                        rejected_notes.setdefault(sid, []).append(
                            f"{h['recipe']}: holds in ZFC, so apply it without --axioms"
                        )
                        continue
                    # Record only the axioms that the example uses.
                    for ax in rep_ax:
                        fewer = tuple(a for a in ax_tuple if a != ax)
                        try:
                            if recipe_pattern(c_apply, sl.properties, h["recipe"], fewer, sl.ambient)[0] == w:
                                ax_tuple = fewer
                        except (ValueError, KeyError):
                            pass  # (needs `ax`)
                    ax_yaml = "[" + ", ".join(ax_tuple) + "]"
                    existing_cond_rows.add(w)
                    existing_recipes.add((h["recipe"], ax_tuple))
                    new_entries.append(f"  - recipe: {h['recipe']}\n    axioms: {ax_yaml}\n")
                if new_entries:
                    slice_md = args.content / "slices" / f"{sid}.md"
                    text = slice_md.read_text(encoding="utf-8")
                    end_idx = text.find("\n---\n", 4)
                    if end_idx == -1:
                        rejected_notes.setdefault(sid, []).append(
                            f"could not locate YAML front-matter end in {slice_md}"
                        )
                    else:
                        insertion = "".join(new_entries)
                        if "conditional_recipes:" not in text[:end_idx]:
                            insertion = "  conditional_recipes:\n" + insertion
                        updated = text[: end_idx + 1] + insertion + text[end_idx + 1 :]
                        slice_md.write_text(updated, encoding="utf-8")
                        applied_counts[sid] = len(new_entries)
                else:
                    applied_counts[sid] = 0

        if args.format == "json":
            out_json: Any = reports if (scan_all or args.sweep_axioms) else (reports[0] if reports else {})
            if args.apply:
                out_json = {
                    "applied": applied_counts,
                    "rejected": rejected_notes,
                    "open_problems": problem_notes,
                    "reports": reports,
                }
            sys.stdout.write(json.dumps(out_json, indent=2, ensure_ascii=False) + "\n")
            return 0

        show_ax = bool(args.sweep_axioms)
        all_rows = []
        for rep in reports:
            if args.format == "table":
                to_s = " [TIMED OUT]" if rep["timed_out"] else ""
                sid = rep["study"]
                ax_tag = f" axioms={','.join(rep['axioms'])}" if rep.get("axioms") else ""
                if show_ax and not rep["hits"]:
                    continue
                app_s = f", applied={applied_counts.get(sid, 0)}" if args.apply else ""
                rej_list = rejected_notes.get(sid, [])
                rej_s = f", rejected={len(rej_list)}" if rej_list else ""
                print(
                    f"[{sid}{ax_tag}] hits={len(rep['hits'])}/{rep['initial_targets']} "
                    f"(eval={rep['evaluated']}, seeds={rep['seeds']}, {rep['elapsed_ms']} ms{to_s}{app_s}{rej_s})"
                )
                for note in rej_list[:5]:
                    print(f"  skipped by check_witness: {note}")
                for note in problem_notes.get(sid, [])[:5]:
                    print(f"  open-problem note: {note}")
            for h in rep["hits"]:
                r_out: list[Any] = []
                if scan_all:
                    r_out.append(rep["study"])
                if show_ax:
                    r_out.append(",".join(rep.get("axioms") or []))
                r_out.extend([h["source"], h["depth"], h["pattern"], h["recipe"]])
                all_rows.append(r_out)
        if all_rows:
            headers = (["study"] if scan_all else []) + (["axioms"] if show_ax else []) + ["source", "depth", "pattern", "recipe"]
            depth_col = (1 if scan_all else 0) + (1 if show_ax else 0) + 1
            _emit_tabular(args.format, headers, all_rows, reports, {depth_col})
        elif args.format != "table":
            headers = (["study"] if scan_all else []) + (["axioms"] if show_ax else []) + ["source", "depth", "pattern", "recipe"]
            _emit_tabular(args.format, headers, [], reports, set())
        elif show_ax:
            to_note = " [SWEEP TIMED OUT]" if sweep_timed_out else ""
            print(f"Swept {len(reports)} (study, axiom) pair(s) across {len(axiom_contexts)} context(s): 0 new hits{to_note}.")
        if args.format == "table" and show_ax and all_rows and sweep_timed_out:
            print(f"(Stopped early at --sweep-timeout-ms {args.sweep_timeout_ms}; {len(reports)}/{len(axiom_contexts) * len(target_studies)} pairs checked.)")
        return 0

    if args.cmd in ("near-misses", "transfer-gaps"):
        is_tg = args.cmd == "transfer-gaps"
        group_by_op = is_tg or bool(getattr(args, "group_by_operator", False))
        include_constructions = True if is_tg else bool(args.include_constructions)
        include_binary = True if is_tg else bool(args.include_binary)
        scan_all = args.all_studies or args.study is None
        if scan_all and args.where:
            ap.error(f"{args.cmd} --all does not accept --where")
        qe = open_query_engine(
            content_dir=args.content,
            cache_dir=None if args.no_cache else args.cache.parent,
            refresh=args.refresh,
            use_cache=not args.no_cache,
        )
        target_studies = (
            [st for st in eng.studies(sparse_only=True) if st.rows(args.status).count() > 0]
            if scan_all
            else [eng.study(args.study)]
        )
        raw_axioms = _parse_csv_list(args.axioms) if args.axioms else []
        if raw_axioms and args.sweep_axioms:
            ap.error(f"{args.cmd}: --axioms and --sweep-axioms are mutually exclusive")
        axiom_contexts: list[tuple[list[str], list[str] | None]] = []
        if args.sweep_axioms:
            from .content import axiom_closure, consistency_covered
            c_ax = load_content(args.content)
            seen_ctx: set[tuple[str, ...]] = set()
            cand_ctxs: list[tuple[str, ...]] = []
            for st in target_studies:
                for ax_info in st.axioms():
                    ctx = tuple(sorted(ax_info["axioms"]))
                    if ctx and ctx not in seen_ctx:
                        seen_ctx.add(ctx)
                        cand_ctxs.append(ctx)
            for sp in c_ax.spaces.values():
                if sp.requires:
                    ctx = tuple(sorted(sp.requires))
                    if ctx not in seen_ctx:
                        seen_ctx.add(ctx)
                        cand_ctxs.append(ctx)
            for ctx in sorted(cand_ctxs):
                if consistency_covered(c_ax, list(ctx)):
                    axiom_contexts.append((list(ctx), sorted(axiom_closure(c_ax, list(ctx)))))
            axiom_contexts.sort(key=lambda entry: (len(entry[1] or ()), entry[0]))
        elif raw_axioms:
            from .content import _contradictory, axiom_closure, consistency_covered
            c_ax = load_content(args.content)
            unknown_ax = [a for a in raw_axioms if a.lstrip("~") not in c_ax.axioms]
            if unknown_ax:
                ap.error(f"{args.cmd}: unknown axiom(s): {', '.join(unknown_ax)}")
            if _contradictory(c_ax, raw_axioms):
                ap.error(f"{args.cmd}: the axioms {', '.join(raw_axioms)} contradict each other")
            if not consistency_covered(c_ax, raw_axioms):
                print(
                    f"note: no recorded result shows that {', '.join(raw_axioms)} are consistent together",
                    file=sys.stderr,
                )
            axiom_contexts.append((raw_axioms, sorted(axiom_closure(c_ax, raw_axioms))))
        else:
            axiom_contexts.append(([], None))

        bin_ops = _parse_csv_list(args.binary_operators) if args.binary_operators else None
        reports = []
        merged_obligs: list[dict[str, Any]] = []
        merged_gaps: list[dict[str, Any]] = []
        sweep_start = time.monotonic()
        sweep_budget_s = (
            (args.sweep_timeout_ms / 1000.0) if (args.sweep_axioms and args.sweep_timeout_ms > 0) else None
        )
        sweep_timed_out = False
        for raw_ax, closed_ax in axiom_contexts:
            if sweep_budget_s is not None and (time.monotonic() - sweep_start) >= sweep_budget_s:
                sweep_timed_out = True
                break
            for st in target_studies:
                if sweep_budget_s is not None and (time.monotonic() - sweep_start) >= sweep_budget_s:
                    sweep_timed_out = True
                    break
                rs_nm = _select_rowset(st, args.status, args.where)
                if args.exclude_open_problems:
                    rs_nm = rs_nm.where("~open_problem")
                if rs_nm.count() == 0:
                    continue
                eff_timeout_ms = args.timeout_ms
                if sweep_budget_s is not None:
                    rem_ms = int((sweep_budget_s - (time.monotonic() - sweep_start)) * 1000)
                    if rem_ms < 50:
                        sweep_timed_out = True
                        break
                    eff_timeout_ms = min(eff_timeout_ms, rem_ms)
                rep = rs_nm.near_misses(
                    qe,
                    max_unknown=args.max_unknown,
                    max_rows=args.max_rows,
                    include_constructions=include_constructions,
                    include_binary=include_binary,
                    binary_seed_limit=args.binary_seed_limit,
                    binary_operators=bin_ops,
                    axioms=closed_ax,
                    timeout_ms=eff_timeout_ms,
                )
                rep["axioms"] = raw_ax
                reports.append(rep)
                obligs_st = rep["obligations"]
                if scan_all and args.per_study > 0:
                    obligs_st = obligs_st[: args.per_study]
                for o in obligs_st:
                    merged_obligs.append({"study": st.id, "axioms": raw_ax, **o})
                gaps_st = rep["transfer_gaps"]
                if scan_all and args.per_study > 0:
                    gaps_st = gaps_st[: args.per_study]
                for g in gaps_st:
                    merged_gaps.append({"study": st.id, "axioms": raw_ax, **g})

        show_ax = bool(args.sweep_axioms)
        cut_short = sum(1 for rep in reports if rep["timed_out"])
        if show_ax and (sweep_timed_out or cut_short):
            print(
                f"sweep cut short: {cut_short} of {len(reports)} search(es) hit their time limit"
                + (f", and --sweep-timeout-ms {args.sweep_timeout_ms} ended the sweep early" if sweep_timed_out else ""),
                file=sys.stderr,
            )
        if show_ax:
            # Deduplicate identical obligations/gaps across swept axiom contexts, keeping the weakest context first.
            seen_ob: set[tuple[str, str, tuple[str, ...], tuple[str, ...]]] = set()
            dedup_ob: list[dict[str, Any]] = []
            for o in merged_obligs:
                key = (o["study"], o["recipe"], tuple(o["missing_facts"]), tuple(o["requires"]))
                if key not in seen_ob:
                    seen_ob.add(key)
                    dedup_ob.append(o)
            merged_obligs = dedup_ob

            # (the pairs tried differ between contexts, so keep the report of a gap with most rows)
            best_tg: dict[tuple[str, str, tuple[str, ...], tuple[str, ...]], dict[str, Any]] = {}
            for g in merged_gaps:
                key = (g["study"], g["operator"], tuple(g["missing_facts"]), tuple(g["requires"]))
                if key not in best_tg or g["unlock_count"] > best_tg[key]["unlock_count"]:
                    best_tg[key] = g
            merged_gaps = list(best_tg.values())

        if group_by_op:
            merged_gaps.sort(
                key=lambda g: (
                    -g["unlock_count"],
                    len(g["missing_facts"]),
                    -g["dual_open_count"],
                    -g["recipe_count"],
                    g["study"],
                    g["operator"],
                    g["missing_facts"],
                )
            )
            shown_g = merged_gaps[: args.top] if args.top > 0 else merged_gaps
            if args.format == "table":
                for rep in reports:
                    if show_ax and not rep["transfer_gaps"] and not rep["timed_out"]:
                        continue
                    to_s = " [TIMED OUT]" if rep["timed_out"] else ""
                    ax_tag = f" axioms={','.join(rep['axioms'])}" if rep.get("axioms") else ""
                    bin_s = (
                        f" ({rep['binary_evaluated']} binary pairs from {rep['binary_seeds']} of {rep['binary_seed_pool']} seeds)"
                        if rep.get("binary_evaluated", 0) > 0
                        else ""
                    )
                    print(
                        f"[{rep['study']}{ax_tag}] scanned {rep['scanned']}/{rep['total_targets']} rows in "
                        f"{rep['elapsed_ms']} ms{to_s}{bin_s}; found {len(rep['transfer_gaps'])} transfer gaps"
                    )
                if not shown_g:
                    to_note = " [SWEEP TIMED OUT]" if sweep_timed_out else ""
                    print(f"No construction transfer gaps found within limits{to_note}.")
                    return 0
                print("Each line lists open cases, not a law: the facts are unknown for these recipes and may be false.")
            headers = (
                (["study"] if scan_all else [])
                + (["axioms"] if show_ax else [])
                + ["unlocks", "dual", "recipes", "operator", "missing_facts", "requires", "sample_recipes"]
            )
            off = (1 if scan_all else 0) + (1 if show_ax else 0)
            ra = {off, off + 1, off + 2}
            rows = [
                (
                    ([g["study"]] if scan_all else [])
                    + ([",".join(g["axioms"])] if show_ax else [])
                    + [
                        g["unlock_count"],
                        g["dual_open_count"],
                        g["recipe_count"],
                        g["operator"],
                        ", ".join(g["missing_facts"]),
                        ", ".join(g["requires"]),
                        "; ".join(g["sample_recipes"][:3]),
                    ]
                )
                for g in shown_g
            ]
            raw_out = reports if (scan_all or show_ax) else (reports[0] if reports else {})
            _emit_tabular(args.format, headers, rows, raw_out, ra)
            return 0

        def _flip_prio(o: dict[str, Any]) -> int:
            fs = o.get("flip_status")
            if fs == "unresolved":
                return 0
            if fs in ("cond_refuted_only", "cond_witness_only"):
                return 1
            if fs in ("zfc_witness", "independent"):
                return 3
            return 2

        merged_obligs.sort(
            key=lambda o: (
                -o["unlock_count"],
                len(o["missing_facts"]),
                o.get("raw_unknown_count", len(o["missing_facts"])),
                _flip_prio(o),
                len(o["requires"]),
                o["study"],
                o["recipe"],
            )
        )
        shown = merged_obligs[: args.top] if args.top > 0 else merged_obligs
        if args.format == "table":
            for rep in reports:
                if show_ax and not rep["obligations"] and not rep["timed_out"]:
                    continue
                to_s = " [TIMED OUT]" if rep["timed_out"] else ""
                ax_tag = f" axioms={','.join(rep['axioms'])}" if rep.get("axioms") else ""
                bin_s = (
                    f" ({rep['binary_evaluated']} binary pairs from {rep['binary_seeds']} of {rep['binary_seed_pool']} seeds)"
                    if rep.get("binary_evaluated", 0) > 0
                    else ""
                )
                print(
                    f"[{rep['study']}{ax_tag}] scanned {rep['scanned']}/{rep['total_targets']} rows in "
                    f"{rep['elapsed_ms']} ms{to_s}{bin_s}; found {len(rep['obligations'])} unique obligations"
                )
            if not shown:
                to_note = " [SWEEP TIMED OUT]" if sweep_timed_out else ""
                print(f"No 0-contradiction near-misses found within limits{to_note}.")
                return 0
        headers = (
            (["study"] if scan_all else [])
            + (["axioms"] if show_ax else [])
            + ["unlocks", "missing", "flip", "recipe", "missing_facts", "requires"]
        )
        off = (1 if scan_all else 0) + (1 if show_ax else 0)
        ra = {off, off + 1}

        def _fmt_flip(o: dict[str, Any]) -> str:
            fs = o.get("flip_status")
            if fs:
                return str(fs)
            raw_u = o.get("raw_unknown_count")
            if raw_u is not None and raw_u > len(o["missing_facts"]):
                return f"{raw_u} unk"
            return ""

        rows = [
            (
                ([o["study"]] if scan_all else [])
                + ([",".join(o["axioms"])] if show_ax else [])
                + [
                    o["unlock_count"],
                    len(o["missing_facts"]),
                    _fmt_flip(o),
                    o["recipe"],
                    ", ".join(o["missing_facts"]),
                    ", ".join(o["requires"]),
                ]
            )
            for o in shown
        ]
        raw_out = reports if (scan_all or show_ax) else (reports[0] if reports else {})
        _emit_tabular(args.format, headers, rows, raw_out, ra)
        return 0

    if args.cmd == "eval":
        qe = open_query_engine(
            content_dir=args.content,
            cache_dir=None if args.no_cache else args.cache.parent,
            refresh=args.refresh,
            use_cache=not args.no_cache,
        )
        st = eng.study(args.study)
        tgt = _select_rowset(st, args.status, args.where)
        rep = st.eval_recipe(qe, args.recipe, target=tgt, axioms=_parse_csv_list(args.axioms))
        if args.format == "json":
            sys.stdout.write(json.dumps(rep, indent=2, ensure_ascii=False) + "\n")
            return 0
        headers = ["study", "status", "hits_sel", "complete", "unknown", "nearest_dist", "nearest_flips"]
        flips_s = ", ".join(f"{p}({d})" for p, d in rep["nearest_target_flips"])
        row = [[
            rep["study"],
            rep["study_status"],
            rep["hits_selection"],
            rep["complete"],
            ", ".join(rep["unknown_props"]),
            "" if rep["nearest_target_dist"] is None else rep["nearest_target_dist"],
            flips_s,
        ]]
        _emit_tabular(args.format, headers, row, rep, {5})
        if args.format == "table":
            if rep["ambient_failed"]:
                print(f"Fails ambient: {', '.join(rep['ambient_failed'])}")
            if rep["ambient_unknown"]:
                print(f"Unknown ambient: {', '.join(rep['ambient_unknown'])}")
            comps = rep.get("completions") or []
            if comps:
                non_ref = [c for c in comps if c["status"] != "refuted"]
                print(f"Candidate completions ({len(non_ref)}/{len(comps)} not refuted):")
                for c in non_ref:
                    assign_s = ", ".join(p if v else f"~{p}" for p, v in c["assignment"])
                    print(f"  {assign_s:55s} -> {c['status']}")
        return 0

    study = eng.study(args.study)
    rs = _select_rowset(study, args.status, args.where)

    if args.cmd == "count":
        cdict = rs.counts()
        if args.format == "json":
            print(json.dumps({"study": study.id, "status": args.status, "where": args.where, **cdict}, indent=2))
        else:
            headers = ["total", "zfc_witness", "independent", "cond_witness_only", "cond_refuted_only", "pending", "unresolved", "open_problem"]
            _emit_tabular(args.format, headers, [[cdict[h] for h in headers]], cdict, set(range(len(headers))))
        return 0

    if args.cmd == "marginals":
        all_ms = rs.marginals(sort=args.sort, ref_status=args.ref_status, hide_forced=False)
        forced = [(m["property"], bool(m["forced"])) for m in all_ms if m["forced"] is not None]
        ms = [m for m in all_ms if m["forced"] is None] if args.hide_forced else all_ms
        if args.format == "table":
            print(
                f"Selected {rs.count()} / {study.num_rows} rows "
                f"({len(forced)} forced: {_fmt_forced_summary(forced, show_all=args.show_forced)})"
            )
            if not ms:
                if rs.count() == 0:
                    print(f"No rows selected (status={args.status!r}).")
                else:
                    print("All properties are forced across the selected rows.")
                return 0
        headers = ["property", "true", "false", "total", "true%", "entropy", "forced", "ref_true%"]
        rows = [
            [
                m["property"], m["true_count"], m["false_count"], m["total"],
                f"{100 * m['true_frac']:.1f}%", f"{m['entropy']:.3f}",
                "" if m["forced"] is None else ("T" if m["forced"] else "F"),
                f"{100 * m['ref_true_frac']:.1f}%",
            ]
            for m in ms
        ]
        _emit_tabular(args.format, headers, rows, ms, {1, 2, 3, 4, 5, 7})
        return 0

    if args.cmd == "pairs":
        prop_subset = _parse_csv_list(args.props) if args.props else None
        with_subset = _parse_csv_list(args.with_props) if args.with_props else None
        ps, total_matching = rs._pairs_with_total(
            props=prop_subset,
            with_props=with_subset,
            sort=args.sort,
            only_missing_witness=args.only_missing_witness,
            max_cell_count=args.max_cell_count,
            top=args.top if args.top > 0 else None,
            ref_status=args.ref_status,
        )
        show_min = args.sort == "min_cell" or args.max_cell_count is not None
        headers = ["prop_a", "prop_b", "TT", "TF", "FT", "FF", "TT%", "TF%", "FT%", "FF%", "MI", "H"]
        right_align = {2, 3, 4, 5, 6, 7, 8, 9, 10, 11}
        if show_min:
            right_align.add(len(headers))
            headers.extend(["min", "mcell"])
        right_align.add(len(headers))
        headers.extend(["miss", "cell"])
        rows = []
        for p in ps:
            r: list[Any] = [
                p["prop_a"], p["prop_b"],
                p["tt"], p["tf"], p["ft"], p["ff"],
                f"{100 * p['tt_frac']:.1f}%", f"{100 * p['tf_frac']:.1f}%",
                f"{100 * p['ft_frac']:.1f}%", f"{100 * p['ff_frac']:.1f}%",
                f"{p['mutual_info']:.3f}", f"{p['entropy']:.3f}",
            ]
            if show_min:
                mc = p["min_nonzero_cell"]
                r.extend([
                    p["min_nonzero_count"],
                    "" if mc is None else ("T" if mc[0] else "F") + ("T" if mc[1] else "F"),
                ])
            mmc = p["max_missing_witness_cell"]
            r.extend([
                p["max_missing_witness_count"],
                "" if mmc is None else ("T" if mmc[0] else "F") + ("T" if mmc[1] else "F"),
            ])
            rows.append(r)
        _emit_tabular(args.format, headers, rows, ps, right_align)
        if args.format == "table" and len(ps) < total_matching:
            print(f"(showing {len(ps)} of {total_matching} pairs; pass --top 0 for all)")
        return 0

    if args.cmd == "group-by":
        props = _parse_csv_list(args.props)
        gs = rs.group_by(props)
        headers = ["assignment", "sel", "sel%", "cands", "zfc", "indep", "cond_w", "cond_r", "pending", "unres"]
        rows = [
            [
                g["label"], g["selected_count"], f"{100 * g['selected_frac']:.1f}%",
                g["breakdown"]["total"], g["breakdown"]["zfc_witness"], g["breakdown"]["independent"],
                g["breakdown"]["cond_witness_only"], g["breakdown"]["cond_refuted_only"],
                g["breakdown"]["pending"], g["breakdown"]["unresolved"],
            ]
            for g in gs
        ]
        _emit_tabular(args.format, headers, rows, gs, {1, 2, 3, 4, 5, 6, 7, 8, 9})
        return 0

    if args.cmd == "splits":
        sp = rs.best_splits(k=args.k, metric=args.metric, top=args.top)
        headers = ["properties", "branches", "max_branch", "entropy", "forced_gain"]
        rows = [
            [
                ", ".join(x["properties"]),
                "/".join(str(c) for c in x["branch_counts"]),
                x["max_branch"],
                f"{x['entropy']:.3f}",
                f"{x['forced_gain']:.2f}",
            ]
            for x in sp
        ]
        _emit_tabular(args.format, headers, rows, sp, {2, 3, 4})
        return 0

    if args.cmd in ("gaps", "implications"):
        dedup = not args.no_dedup
        is_imp = args.cmd == "implications"
        req_max = (args.max_premises + 1) if is_imp else args.max_size
        top_arg = args.top if args.top > 0 else None
        if is_imp:
            gs, eff_size, total_before = rs._candidate_implications_meta(
                max_premises=args.max_premises,
                witness_status=args.witness_status,
                dedup=dedup,
                cover=args.cover,
                auto_size=args.auto,
                top=top_arg,
            )
        else:
            gs, eff_size, total_before = rs._minimal_gaps_meta(
                max_size=args.max_size,
                witness_status=args.witness_status,
                rank_by_impact=False,
                dedup=dedup,
                cover=args.cover,
                auto_size=args.auto,
                top=top_arg,
            )

        if args.format == "table" and not gs:
            if rs.count() == 0:
                print(f"No rows selected (status={args.status!r}).")
            else:
                next_flag = (
                    f"--max-premises {eff_size}" if is_imp else f"--max-size {eff_size + 1}"
                )
                print(
                    f"No unwitnessed combinations of size <= {eff_size} found across {rs.count()} "
                    f"selected rows (witness pool: {args.witness_status}). "
                    f"Try {next_flag} (or --auto), or --witness-status zfc_witness."
                )
            return 0

        if args.format == "table" and eff_size > req_max:
            print(f"(auto-increased max combination size from {req_max} to {eff_size})")

        has_aliases = dedup and any(g["aliases"] for g in gs)
        combo_hdr = "forbidden_combination" if is_imp else "combination"
        count_hdr = "eliminates" if is_imp else "rows"
        headers = ["size", combo_hdr, count_hdr, "frac"]
        right_align = {0, 2, 3}
        if args.cover:
            headers.extend(["marg", "cum%"])
            right_align.update({4, 5})
        if has_aliases:
            headers.append("equiv")
            right_align.add(len(headers) - 1)
        headers.extend(["zfc_safe", "all_wit_safe"])
        if args.show_aliases and has_aliases:
            headers.append("aliases")

        rows = []
        for g in gs:
            combo = g["forbidden"] if is_imp else _fmt_lits(g["literals"])
            r: list[Any] = [g["size"], combo, g["target_count"], f"{100 * g['target_frac']:.1f}%"]
            if args.cover:
                r.extend([g["marginal_count"], f"{100 * g['cumulative_frac']:.1f}%"])
            if has_aliases:
                r.append(f"+{len(g['aliases'])}" if g["aliases"] else "")
            r.extend([g["zfc_safe"], g["all_witnesses_safe"]])
            if args.show_aliases and has_aliases:
                al_txt = " | ".join(_fmt_lits(al) for al in g["aliases"])
                r.append(al_txt)
            rows.append(r)

        _emit_tabular(args.format, headers, rows, gs, right_align)
        if args.format == "table":
            notes = []
            if args.cover and gs:
                unit = "clusters" if dedup else "gaps"
                notes.append(
                    f"greedy cover selected {len(gs)} of {total_before} {unit}, covering "
                    f"{gs[-1]['cumulative_count']}/{rs.count()} "
                    f"({100 * gs[-1]['cumulative_frac']:.1f}%) selected rows"
                )
            elif top_arg is not None and total_before > len(gs):
                unit = "clusters" if dedup else "gaps"
                notes.append(f"showing {len(gs)} of {total_before} {unit}; pass --top 0 for all")
            if has_aliases and not args.show_aliases:
                notes.append("pass --show-aliases or --no-dedup to inspect equivalent clauses")
            if notes:
                print(f"({'; '.join(notes)})")
        return 0

    if args.cmd == "list":
        items = rs.list_rows(
            limit=args.limit if args.limit > 0 else None,
            offset=args.offset,
            nearest_status=args.nearest,
        )
        if args.format == "table" and (args.diff or args.show_forced):
            forced = rs.forced_literals()
            if args.where and not args.show_forced:
                base_forced = set(study.rows(args.status).forced_literals())
                newly = [fl for fl in forced if fl not in base_forced]
                shared = len(forced) - len(newly)
                suffix = f" (+{shared} baseline forced; pass --show-forced for all)" if shared else ""
                print(
                    f"Newly forced across all {rs.count()} selected rows ({len(newly)}): "
                    f"{_fmt_forced_summary(newly, show_all=True)}{suffix}"
                )
            else:
                print(
                    f"Forced across all {rs.count()} selected rows ({len(forced)}): "
                    f"{_fmt_forced_summary(forced, show_all=args.show_forced)}"
                )
        headers: list[str] = []
        right_align: set[int] = set()
        if args.bits:
            headers.append("pattern")
        headers.append("diff" if args.diff else "true_props")
        headers.append("status")
        if args.nearest:
            right_align.add(len(headers))
            headers.extend(["dist", "flips", "nearest_witness"])
        headers.extend(["open_problems", "provenance"])

        rows = []
        for it in items:
            prov_parts = []
            if it["zfc_recipe"]:
                prov_parts.append(f"ZFC: {it['zfc_recipe']}")
            for ctx, rec in it["cond_witnesses"]:
                prov_parts.append(f"wit[{','.join(ctx)}]: {rec}")
            for ctx, thm in it["cond_refutations"]:
                prov_parts.append(f"ref[{','.join(ctx)}]: {thm}")
            if it["status"] == "pending":
                prov_parts.append(f"pending: {' or '.join(it['pending_on']) or 'no possible T0 row'}")
            r = []
            if args.bits:
                r.append(it["pattern"])
            r.append(_fmt_lits(it["diff_props"]) if args.diff else _fmt_props(it["true_props"]))
            r.append(it["status"])
            if args.nearest:
                d = it["nearest_witness_dist"]
                r.extend([
                    "" if d is None else d,
                    _fmt_flips(it["nearest_witness_flips"]),
                    it["nearest_witness_recipe"] or "",
                ])
            r.extend([",".join(it["open_problems"]), "; ".join(prov_parts)])
            rows.append(r)
        _emit_tabular(args.format, headers, rows, items, right_align)
        return 0

    if args.cmd == "axioms":
        ax = rs.axioms()
        if args.format == "table" and not ax:
            print(f"No conditional axiom contexts in {study.id}.")
            return 0
        headers = ["axioms", "wit", "wit_only", "wit_ind", "wit_excl", "ref", "ref_only", "ref_ind", "ref_excl"]
        rows = [
            [
                ", ".join(a["axioms"]),
                a["witness_total"],
                a["witness_only"],
                a["witness_independent"],
                a["witness_exclusive"],
                a["refute_total"],
                a["refute_only"],
                a["refute_independent"],
                a["refute_exclusive"],
            ]
            for a in ax
        ]
        _emit_tabular(args.format, headers, rows, ax, {1, 2, 3, 4, 5, 6, 7, 8})
        return 0

    if args.cmd == "neighbors":
        rep = rs.neighbors(
            ref_status=args.ref_status,
            max_dist=args.max_dist,
            top_flips=args.top,
            examples_per_flip=args.examples,
        )
        if args.format == "table":
            pct = (100.0 * rep["within_max_dist"] / rep["total_target"]) if rep["total_target"] else 0.0
            print(
                f"Selected {rep['total_target']} rows vs {rep['total_ref']} {args.ref_status} rows; "
                f"within dist <= {args.max_dist}: {rep['within_max_dist']} ({pct:.1f}%)"
            )
            if rep["distance_histogram"]:
                hist = ", ".join(f"d={d}: {c}" for d, c in rep["distance_histogram"])
                print(f"Min-distance histogram: {hist}")
            if not rep["by_flip"]:
                print("No distance-1 neighbor pairs found.")
                return 0
        headers = ["property", "dir", "rows", "edges", "example_witnesses"]
        rows = [
            [
                f["property"],
                "F->T" if f["target_value"] else "T->F",
                f["target_rows"],
                f["edges"],
                "; ".join(ex["witness_recipe"] or ex["witness_pattern"] for ex in f["examples"]),
            ]
            for f in rep["by_flip"]
        ]
        _emit_tabular(args.format, headers, rows, rep, {2, 3})
        return 0

    if args.cmd == "witness-targets":
        cover = not args.no_cover
        items, eff_size, total_gaps = rs._witness_targets_meta(
            max_gap_size=args.max_size,
            witness_status=args.witness_status,
            cover=cover,
            top=args.top,
        )
        if args.format == "table":
            print(
                f"Ranking {rs.count()} {args.status} rows by minimal unwitnessed gaps closed "
                f"(size <= {eff_size}, {total_gaps} distinct gaps)"
            )
            if args.diff:
                forced = rs.forced_literals()
                print(f"Forced ({len(forced)}): {_fmt_forced_summary(forced)}")
            if not items:
                print("No witness targets found.")
                return 0
        headers = ["#"]
        right_align = {0}
        if args.bits:
            headers.append("pattern")
        headers.append("diff" if args.diff else "true_props")
        right_align.add(len(headers))
        headers.append("gaps")
        if cover:
            right_align.update({len(headers), len(headers) + 1})
            headers.extend(["marg", "cum"])
        right_align.add(len(headers))
        headers.extend(["d_wit", "nearest_flips", "nearest_witness"])

        rows = []
        for rank, it in enumerate(items, 1):
            r: list[Any] = [rank]
            if args.bits:
                r.append(it["pattern"])
            r.append(_fmt_lits(it["diff_props"]) if args.diff else _fmt_props(it["true_props"]))
            r.append(it["gaps_closed"])
            if cover:
                r.extend([it["marginal_gaps_closed"], f"{it['cumulative_gaps_closed']}/{it['total_gaps']}"])
            d = it["nearest_witness_dist"]
            r.extend([
                "" if d is None else d,
                _fmt_flips(it["nearest_witness_flips"]),
                it["nearest_witness_recipe"] or "",
            ])
            rows.append(r)
        _emit_tabular(args.format, headers, rows, items, right_align)
        return 0

    if args.cmd == "generators":
        cover = not args.no_cover
        rep = rs.generators(
            base_status=args.base_status,
            op=args.op,
            cover=cover,
            top=args.top,
        )
        items = rep["rows"]
        if args.format == "table":
            print(
                f"Bitwise {rep['op'].upper()} closure over {rep['total_target']} selected rows + "
                f"{rep['total_base']} {args.base_status} base rows "
                f"({rep['irreducible_count']} irreducible)"
            )
            if args.diff:
                forced = rs.forced_literals()
                print(f"Forced ({len(forced)}): {_fmt_forced_summary(forced)}")
            if not items:
                print("No selected rows.")
                return 0
        headers = ["#", "irred"]
        right_align = {0}
        if args.bits:
            headers.append("pattern")
        headers.append("diff" if args.diff else "true_props")
        right_align.add(len(headers))
        headers.append("unlock")
        if cover:
            right_align.update({len(headers), len(headers) + 1, len(headers) + 2})
            headers.extend(["marg", "cum", "cum%"])
        rows = []
        for rank, it in enumerate(items, 1):
            r: list[Any] = [rank, "yes" if it["irreducible"] else "no"]
            if args.bits:
                r.append(it["pattern"])
            r.append(_fmt_lits(it["diff_props"]) if args.diff else _fmt_props(it["true_props"]))
            r.append(it["direct_unlock"])
            if cover:
                r.extend([
                    it["marginal_unlock"],
                    it["cumulative_unlock"],
                    f"{100 * it['cumulative_frac']:.1f}%",
                ])
            rows.append(r)
        _emit_tabular(args.format, headers, rows, rep, right_align)
        return 0

    return 2


if __name__ == "__main__":
    raise SystemExit(main())
