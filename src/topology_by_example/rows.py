"""Fast Rust-backed query engine over unresolved, conditional, independent, and witnessed rows.

Provides an independence-aware columnar bitset index over every canonical study (dense and
sparse) plus Rust SAT projection and exact projected `#SAT` model counting over arbitrary
property subsets.

Every ZFC-consistent candidate row is classified into a mutually exclusive 5-way partition:

* ``zfc_witness``       — Lean-verified ZFC witness (named space, recipe, or existential solution)
* ``independent``       — witnessed under a jointly consistent axiom context AND refuted under
                          a jointly consistent axiom context
* ``cond_witness_only`` — witnessed under >= 1 consistent axiom context, no ZFC witness, no
                          opposing conditional refutation
* ``cond_refuted_only`` — refuted under >= 1 consistent axiom context, no ZFC witness, no
                          opposing conditional witness
* ``unresolved``        — no ZFC witness, no conditional witness, and no conditional refutation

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
import io
import json
import sys
import time
from pathlib import Path
from typing import Any, Iterable, Sequence

from . import REPO_ROOT, _rows_rs
from .content import (
    CONTENT_DIR,
    Content,
    Slice,
    axiom_closure,
    consistency_covered,
    evaluate,
    induced_implications,
    load_content,
    parse_expr,
    space_requirements,
    space_row,
)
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
        for p, deriv in row_obj.derivations.items():
            if deriv.status == "lean" and p in prop_idx:
                (pos if deriv.value else neg).append(prop_idx[p])
        pos.sort()
        neg.sort()
        return (name, pos, neg)

    zfc_spaces: list[tuple[str, list[int], list[int]]] = []
    cond_spaces: list[tuple[int, str, list[int], list[int]]] = []
    seen_zfc_names: set[str] = set()
    seen_cond_keys: set[tuple[int, str]] = set()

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
        for w in s.sparse.manifest["witnesses"]:
            rec = w["recipe"]
            if rec in seen_zfc_names or rec.startswith("solution("):
                continue
            try:
                r = evaluate(c, parse_expr(rec))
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


def _compile_content(c: Content, fingerprint: str) -> _rows_rs.RsEngine:
    ensure_sparse_manifests(c)
    studies_payload = [
        _compile_sparse_study(c, s) if s.sparse is not None else _compile_dense_study(c, s)
        for s in sorted(c.slices.values(), key=lambda sl: (sl.order if sl.order is not None else 999, sl.id))
    ]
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
        """Full 5-way resolution status counts (+ orthogonal open_problem) within this selection."""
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

    def marginals(self, *, sort: str = "index", ref_status: str | None = None) -> list[dict[str, Any]]:
        """Per-property counts, true/false fractions, entropy, forced flag, and reference contrast."""
        return self._rs.marginals(sort=sort, ref_status=ref_status)

    def pairs(
        self,
        props: Sequence[str] | None = None,
        *,
        sort: str = "index",
        only_missing_witness: bool = False,
        top: int | None = None,
        ref_status: str | None = None,
    ) -> list[dict[str, Any]]:
        """Pairwise TT/TF/FT/FF counts, fractions, MI, entropy, and missing-witness impact."""
        prop_list = None if props is None else list(props)
        return self._rs.pairs(
            props=prop_list,
            sort=sort,
            only_missing_witness=only_missing_witness,
            top=top,
            ref_status=ref_status,
        )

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

    def minimal_gaps(
        self,
        *,
        max_size: int = 3,
        witness_status: str = "witnessed",
        rank_by_impact: bool = False,
        top: int | None = None,
    ) -> list[dict[str, Any]]:
        """Minimal combinations present in this selection with zero rows in `witness_status`."""
        return self._rs.minimal_gaps(
            max_size=max_size,
            witness_status=witness_status,
            rank_by_impact=rank_by_impact,
            top=top,
        )

    def candidate_implications(
        self,
        *,
        max_premises: int = 2,
        witness_status: str = "witnessed",
        top: int = 30,
    ) -> list[dict[str, Any]]:
        """Minimal clauses safe against `witness_status`, ranked by selected rows eliminated."""
        gaps = self.minimal_gaps(
            max_size=max_premises + 1,
            witness_status=witness_status,
            rank_by_impact=True,
            top=top,
        )
        for g in gaps:
            g["forbidden"] = ", ".join(
                p if v else f"~{p}" for p, v in g["literals"]
            )
        return gaps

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

    def list_rows(self, *, limit: int | None = None, offset: int = 0) -> list[dict[str, Any]]:
        """Return detailed row records (pattern, status, open problems, recipes, refutations)."""
        return self._rs.list_rows(limit=limit, offset=offset)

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


def open_engine(
    *,
    content_dir: Path = CONTENT_DIR,
    cache_path: Path | None = DEFAULT_CACHE_PATH,
    refresh: bool = False,
    use_cache: bool = True,
) -> RowEngine:
    """Open the Rust row query engine, using the automatically invalidated binary cache."""
    content_dir = Path(content_dir)
    fp = _rows_rs.py_fingerprint_content(str(content_dir))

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


def _add_common_filter_args(p: argparse.ArgumentParser, default_status: str = "unresolved") -> None:
    p.add_argument(
        "--status",
        default=default_status,
        help=f"Row status preset or boolean expression (default: {default_status}). "
             "Presets: unresolved, zfc_open, one_sided, unwitnessed, unrefuted, "
             "zfc_witness, independent, cond_witness_only, cond_refuted_only, "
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

    p = sub.add_parser("summary", help="Full 5-way resolution counts (with independence) across studies.")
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
    _add_common_filter_args(p)

    p = sub.add_parser("pairs", help="Pairwise TT/TF/FT/FF counts, fractions, MI, and theorem impact.")
    p.add_argument("study")
    p.add_argument("--props", default=None, help="Restrict to comma-separated subset of properties.")
    p.add_argument("--sort", default="impact", choices=["index", "impact", "mi", "entropy", "imbalance", "max_cell"])
    p.add_argument("--only-missing-witness", action="store_true", help="Keep only pairs with an unwitnessed cell.")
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
    p.add_argument("--top", type=int, default=50, help="Limit output rows (0 = all).")
    _add_common_filter_args(p)

    p = sub.add_parser("implications", help="Candidate implications safe against witnesses, ranked by rows killed.")
    p.add_argument("study")
    p.add_argument("--max-premises", type=int, default=2)
    p.add_argument("--witness-status", default="witnessed")
    p.add_argument("--top", type=int, default=30)
    _add_common_filter_args(p)

    p = sub.add_parser("list", help="Inspect concrete rows with patterns, statuses, and axiom provenance.")
    p.add_argument("study")
    p.add_argument("--limit", type=int, default=50)
    p.add_argument("--offset", type=int, default=0)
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
            "cond_w", "cond_r", "unres", "zfc_open", "open_pr",
        ]
        rows = [
            [
                s["id"], s["num_properties"], len(s["ambient"]), s["mode"],
                s["candidates"], s["zfc_witness"], s["independent"],
                s["cond_witness_only"], s["cond_refuted_only"], s["unresolved"],
                s["zfc_open"], s["open_problem"],
            ]
            for s in sums
        ]
        _emit_tabular(args.format, headers, rows, sums, {1, 2, 4, 5, 6, 7, 8, 9, 10, 11})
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

    study = eng.study(args.study)
    rs = _select_rowset(study, args.status, args.where)

    if args.cmd == "count":
        cdict = rs.counts()
        if args.format == "json":
            print(json.dumps({"study": study.id, "status": args.status, "where": args.where, **cdict}, indent=2))
        else:
            headers = ["total", "zfc_witness", "independent", "cond_witness_only", "cond_refuted_only", "unresolved", "open_problem"]
            _emit_tabular(args.format, headers, [[cdict[h] for h in headers]], cdict, set(range(len(headers))))
        return 0

    if args.cmd == "marginals":
        ms = rs.marginals(sort=args.sort, ref_status=args.ref_status)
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
        ps = rs.pairs(
            props=prop_subset,
            sort=args.sort,
            only_missing_witness=args.only_missing_witness,
            top=args.top if args.top > 0 else None,
            ref_status=args.ref_status,
        )
        headers = ["prop_a", "prop_b", "TT", "TF", "FT", "FF", "TT%", "TF%", "FT%", "FF%", "MI", "H", "miss", "cell"]
        rows = [
            [
                p["prop_a"], p["prop_b"],
                p["tt"], p["tf"], p["ft"], p["ff"],
                f"{100 * p['tt_frac']:.1f}%", f"{100 * p['tf_frac']:.1f}%",
                f"{100 * p['ft_frac']:.1f}%", f"{100 * p['ff_frac']:.1f}%",
                f"{p['mutual_info']:.3f}", f"{p['entropy']:.3f}",
                p["max_missing_witness_count"],
                "" if p["max_missing_witness_cell"] is None else
                ("T" if p["max_missing_witness_cell"][0] else "F")
                + ("T" if p["max_missing_witness_cell"][1] else "F"),
            ]
            for p in ps
        ]
        _emit_tabular(args.format, headers, rows, ps, {2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12})
        return 0

    if args.cmd == "group-by":
        props = _parse_csv_list(args.props)
        gs = rs.group_by(props)
        headers = ["assignment", "sel", "sel%", "cands", "zfc", "indep", "cond_w", "cond_r", "unres"]
        rows = [
            [
                g["label"], g["selected_count"], f"{100 * g['selected_frac']:.1f}%",
                g["breakdown"]["total"], g["breakdown"]["zfc_witness"], g["breakdown"]["independent"],
                g["breakdown"]["cond_witness_only"], g["breakdown"]["cond_refuted_only"],
                g["breakdown"]["unresolved"],
            ]
            for g in gs
        ]
        _emit_tabular(args.format, headers, rows, gs, {1, 2, 3, 4, 5, 6, 7, 8})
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

    if args.cmd == "gaps":
        gs = rs.minimal_gaps(
            max_size=args.max_size,
            witness_status=args.witness_status,
            rank_by_impact=False,
            top=args.top if args.top > 0 else None,
        )
        headers = ["size", "combination", "rows", "frac", "zfc_safe", "all_wit_safe"]
        rows = [
            [
                g["size"],
                ", ".join(p if v else f"~{p}" for p, v in g["literals"]),
                g["target_count"],
                f"{100 * g['target_frac']:.1f}%",
                g["zfc_safe"],
                g["all_witnesses_safe"],
            ]
            for g in gs
        ]
        _emit_tabular(args.format, headers, rows, gs, {0, 2, 3})
        return 0

    if args.cmd == "implications":
        imps = rs.candidate_implications(
            max_premises=args.max_premises,
            witness_status=args.witness_status,
            top=args.top,
        )
        headers = ["size", "forbidden_combination", "eliminates", "frac", "zfc_safe", "all_wit_safe"]
        rows = [
            [
                g["size"], g["forbidden"], g["target_count"],
                f"{100 * g['target_frac']:.1f}%", g["zfc_safe"], g["all_witnesses_safe"],
            ]
            for g in imps
        ]
        _emit_tabular(args.format, headers, rows, imps, {0, 2, 3})
        return 0

    if args.cmd == "list":
        items = rs.list_rows(limit=args.limit if args.limit > 0 else None, offset=args.offset)
        headers = ["pattern", "status", "open_problems", "provenance"]
        rows = []
        for it in items:
            prov_parts = []
            if it["zfc_recipe"]:
                prov_parts.append(f"ZFC: {it['zfc_recipe']}")
            for ctx, rec in it["cond_witnesses"]:
                prov_parts.append(f"wit[{','.join(ctx)}]: {rec}")
            for ctx, thm in it["cond_refutations"]:
                prov_parts.append(f"ref[{','.join(ctx)}]: {thm}")
            rows.append([
                it["pattern"], it["status"], ",".join(it["open_problems"]), "; ".join(prov_parts)
            ])
        _emit_tabular(args.format, headers, rows, items, set())
        return 0

    return 2


if __name__ == "__main__":
    raise SystemExit(main())
