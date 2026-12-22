"""What the published site lists: only results proved in Lean.

The owner's rule: results are proved in Lean before they are listed. :func:`lean_only` restricts
the content to Lean-verified material (theorems and directly proved values with status ``lean``);
rows are then re-derived from that material alone, so a derived value is listed only if
everything it depends on is Lean-verified. A space with a formal carrier is listed when the
spaces it is built from are listed. Missing values are shown as currently unknown; only a
``value: unknown`` file naming a researched open problem is labelled an open question.

A row of a slice is classified by :func:`classify_row` from the slice algorithm's answer on the
full content:

* ``witness`` / ``refuted`` / ``independent``: verified, using Lean-verified material only;
* ``expected``: the content records an answer (a witness or a refuting theorem) but some of it is
  not yet formalised;
* ``open``: the algorithm has no answer at all: either a recorded open problem asks about the
  row (the algorithm's ``open`` result, which ``--strict`` accepts) or nothing explains it.
"""

from __future__ import annotations

import dataclasses
from dataclasses import dataclass, field

from ..content import space_requirements
from ..content import Content, Expr, evaluate
from ..profile_seeds import witness_values as _witness_values
from ..slices import Independent, Open, Refuted, SolutionExpression, Unresolved, Witness


def publishable(c: Content) -> Content:
    """The content a publishing build starts from: without the slices that are in progress, and
    with the main properties that only in-progress slices list demoted to secondary (so that they
    are not columns of the published grid; its Lean-verified values of them are shown as facts).
    A property in a named group of ``property-groups.yaml`` is a column whatever the slices list.
    Spaces, theorems and values are unchanged:
    the Lean-only rule then decides what of them is listed."""
    in_progress = {sid for sid, s in c.slices.items() if s.in_progress}
    if not in_progress:
        return c
    published_props = {p for s in c.slices.values() if not s.in_progress for p in s.properties}
    published_props.update(p for g in c.property_groups for p in g.properties)
    progress_props = {p for sid in in_progress for p in c.slices[sid].properties}
    props = {pid: (dataclasses.replace(p, role="secondary")
                   if p.main and pid in progress_props and pid not in published_props else p)
             for pid, p in c.properties.items()}
    out = dataclasses.replace(c, properties=props,
                              slices={sid: s for sid, s in c.slices.items() if sid not in in_progress})
    out._rows.clear()
    return out


def explained_open(v) -> bool:
    """Is the value file an open cell that a recorded open problem asks (``value: unknown`` with
    ``problem``)? Such a cell is published as an open question; it contributes nothing to
    derivations."""
    return v.value == "unknown" and v.problem is not None


def lean_only(c: Content) -> Content:
    """A copy of ``c`` with only Lean-verified theorems, directly proved values and results about
    spaces (and unknown cells, which assert nothing), and Lean-verified values and results
    of families (so a member takes from its family only what is Lean-verified)."""
    spaces = {
        sid: dataclasses.replace(sp, values={p: v for p, v in sp.values.items()
                                             if v.status == "lean" or v.value == "unknown"},
                                 results={r: x for r, x in sp.results.items() if x.status == "lean"},
                                 conditions={k: sc for k, sc in sp.conditions.items() if sc.status == "lean"})
        for sid, sp in c.spaces.items()
    }
    theorems = {tid: t for tid, t in c.theorems.items() if t.status == "lean"}
    families = {
        fid: dataclasses.replace(f, values={k: v for k, v in f.values.items() if v.status == "lean"},
                                 results={k: r for k, r in f.results.items() if r.status == "lean"})
        for fid, f in c.families.items()
    }
    return dataclasses.replace(c, spaces=spaces, theorems=theorems, properties=dict(c.properties),
                               slices=dict(c.slices), problems=list(c.problems), families=families,
                               glossary=dict(c.glossary))


@dataclass
class Exclusions:
    """What a publishing build leaves out, and why (items awaiting formalisation)."""

    theorems: list[tuple[str, str]] = field(default_factory=list)  # (id, reason)
    values: list[tuple[str, str]] = field(default_factory=list)  # ("space/property", reason)
    results: list[tuple[str, str]] = field(default_factory=list)  # ("space/result", reason)
    spaces: list[tuple[str, str]] = field(default_factory=list)  # (id, reason)
    rows_expected: list[tuple[str, str, str, str]] = field(default_factory=list)  # (slice, row, direction, awaiting)
    rows_open: list[tuple[str, str]] = field(default_factory=list)  # (slice, row)
    #: declared incomplete sparse studies; gaps are informational, not failed proofs
    rows_unresolved: list[tuple[str, str]] = field(default_factory=list)
    #: the open rows that a recorded open problem asks about: (slice, row, problem)
    rows_explained: list[tuple[str, str, str]] = field(default_factory=list)
    unverified_cells: list[tuple[str, str, str]] = field(default_factory=list)  # (space, property, state)
    #: the open cells that a recorded open problem asks: (space, property, problem)
    cells_explained: list[tuple[str, str, str]] = field(default_factory=list)
    #: published gaps without a researched open problem; informational, not strict failures
    cells_unknown: list[tuple[str, str]] = field(default_factory=list)
    links: list[tuple[str, str]] = field(default_factory=list)  # (where, target): body links left as text
    in_progress: list[str] = field(default_factory=list)  # slices in progress, left out of the build
    #: the front page's featured items (content/home.md links) whose pages this build leaves out
    featured: list[str] = field(default_factory=list)

    @property
    def rows_unexplained(self) -> list[tuple[str, str]]:
        """The open rows that no recorded open problem explains."""
        explained = {(s, r) for s, r, _ in self.rows_explained}
        return [x for x in self.rows_open if x not in explained]

    @property
    def unverified(self) -> bool:
        """Is any row or cell in a non-verified state (what ``--strict`` refuses)? A row that is
        open because a recorded open problem asks about it is not: that is a known state of
        knowledge, not missing formalisation."""
        return bool(self.rows_expected or self.rows_unexplained or self.unverified_cells)

    def lines(self) -> list[str]:
        out = []
        unexplained = self.rows_unexplained
        if self.rows_expected or unexplained:
            out.append(f"NOT VERIFIED: {len(self.rows_expected)} expected row(s), {len(unexplained)} open row(s)")
            out += [f"  expected {d}: slice {s} row {r} (awaiting {a})" for s, r, d, a in self.rows_expected]
            out += [f"  open: slice {s} row {r}" for s, r in unexplained]
        if self.rows_explained:
            out.append(f"{len(self.rows_explained)} row(s) open because an open problem asks about them:")
            out += [f"  open: slice {s} row {r} (problem {pid})" for s, r, pid in self.rows_explained]
        if self.rows_unresolved:
            out.append(f"{len(self.rows_unresolved)} candidate(s) without an unconditional resolution in declared incomplete studies")
        if self.unverified_cells:
            out.append(f"NOT VERIFIED: {len(self.unverified_cells)} grid cell(s)")
            out += [f"  {s}/{p}: {st}" for s, p, st in self.unverified_cells]
        if self.cells_explained:
            out.append(f"{len(self.cells_explained)} grid cell(s) open because an open problem asks them:")
            out += [f"  open: {s}/{p} (problem {pid})" for s, p, pid in self.cells_explained]
        if self.cells_unknown:
            out.append(f"{len(self.cells_unknown)} grid cell(s) currently unknown (partial profiles allowed)")
        for label, items in (("theorem(s)", self.theorems), ("directly proved value(s)", self.values),
                             ("result(s) about spaces", self.results), ("space(s)", self.spaces)):
            if items:
                out.append(f"excluded {len(items)} {label}:")
                out += [f"  {i}: {why}" for i, why in items]
        if self.in_progress:
            out.append(f"left out {len(self.in_progress)} slice(s) in progress: {', '.join(self.in_progress)}")
        if self.featured:
            out.append(f"left out {len(self.featured)} featured item(s) of the front page: {', '.join(self.featured)}")
        if self.links:
            out.append(f"{len(self.links)} body link(s) to excluded items shown as plain text:")
            out += [f"  {w} -> {t}" for w, t in self.links]
        return out or ["nothing excluded: every result is Lean-verified"]


def listed_spaces(pub: Content, order: list[str]) -> tuple[list[str], list[tuple[str, str]]]:
    """Spaces with a formal carrier and listed arguments, allowing partial property profiles.

    Every displayed value is separately derived from ``pub``'s verified inputs.
    """
    listed: list[str] = []
    excluded: list[tuple[str, str]] = []
    for sid in order:
        sp = pub.spaces[sid]
        # A named construction may inherit its formal carrier from its operator
        # and arguments without repeating a Lean type in its own index.
        if sp.lean is None and not (sp.operator and pub.operators[sp.operator].lean):
            excluded.append((sid, "space has no Lean type"))
            continue
        missing_args = [a for a in sp.args if a not in listed]
        if missing_args:
            excluded.append((sid, "built from unlisted space(s) " + ", ".join(missing_args)))
            continue
        listed.append(sid)
    return listed, excluded


def expr_leaves(e: Expr) -> list[str]:
    if isinstance(e, str):
        return [e]
    return [x for a in e[1] for x in expr_leaves(a)]


@dataclass
class RowClass:
    kind: str  # witness / refuted / independent / expected / open
    direction: str | None = None  # for expected: witness / refuted / independent
    awaiting: list[tuple[str, str]] = field(default_factory=list)  # (kind, id) not yet formalised


def witness_verified(pub: Content, listed: set[str], props, row: str, e: Expr, axioms=()) -> bool:
    """Do the Lean-verified material and listed spaces give ``e`` exactly ``row``, under the
    axioms its spaces require (and ``axioms``, those of a conditional witness)?"""
    if isinstance(e, str):
        if e not in listed:
            return False
        req = space_requirements(pub, e)
        ax = sorted(set(req) | set(axioms)) if axioms else (sorted(req) if req else ())
    else:
        leaves = expr_leaves(e)
        if not all(x in listed for x in leaves):
            return False
        ax_set = {a for x in leaves for a in space_requirements(pub, x)}
        if axioms:
            ax_set.update(axioms)
        ax = sorted(ax_set) if ax_set else ()
    ev = evaluate(pub, e, ax)
    if ev.contradictions or len(props) != len(row):
        return False
    values = _witness_values(pub, e, ev, props)
    return all(values.get(p) == (ch == "1") for p, ch in zip(props, row))


def witness_awaiting(full: Content, listed: set[str], e: Expr, axioms=()) -> list[tuple[str, str]]:
    """Unlisted spaces and unformalised values or theorems used by a prospective witness."""
    out: list[tuple[str, str]] = [("space", x) for x in dict.fromkeys(expr_leaves(e)) if x not in listed]
    seen: set[Expr] = set()

    def walk(node: Expr) -> None:
        if node in seen:
            return
        seen.add(node)
        for prop, d in evaluate(full, node, sorted(axioms)).derivations.items():
            if isinstance(node, str) and d.asserted and d.status != "lean":
                item = ("value", f"{node}/{prop}")
                if item not in out:
                    out.append(item)
            if d.theorem and full.theorems[d.theorem].status != "lean" and ("theorem", d.theorem) not in out:
                out.append(("theorem", d.theorem))
        if isinstance(node, str):
            for arg in full.spaces[node].args:
                walk(arg)
            return
        for a in node[1]:
            walk(a)

    walk(e)
    return out


def _unformalised(full: Content, ref: Refuted) -> list[tuple[str, str]]:
    """The theorems of a refutation (one, or the steps of a chain) not yet in Lean."""
    if ref.certificate is not None:
        s = full.slices[ref.certificate]
        from ..sparse_studies import proof_problems
        return [] if (s.lean or s.sparse.manifest.get("external_sat")) and not proof_problems(full, s) else [("slice", s.id)]
    return [("theorem", t) for t in ref.theorems if full.theorems[t].status != "lean"]


def classify_row(full: Content, pub: Content, listed: set[str], props, row: str, res, *,
                 checked_study=None, catalogue=None) -> RowClass:
    if isinstance(res, Refuted):
        missing = _unformalised(full, res)
        if not missing:
            return RowClass("refuted")
        return RowClass("expected", "refuted", missing)
    if isinstance(res, Witness):
        if isinstance(res.expression, SolutionExpression):
            from ..sparse_studies import check_witness, proof_problems, word
            study = full.slices[res.expression.study]
            witness = study.sparse.witnesses.get(word(row)) if study.sparse else None
            if (witness and not res.requires and tuple(props) == tuple(study.properties)
                    and witness["recipe"] == res.expression.recipe
                    and (study.lean or study.sparse.manifest.get("external_sat"))
                    and (study is checked_study or not proof_problems(full, study))):
                check_witness(pub, study, witness, catalogue=catalogue)
                return RowClass("witness")
            return RowClass("expected", "witness", [("slice", study.id)])
        # a witness's own axioms matter only for a conditional witness (from conditional spaces)
        if witness_verified(pub, listed, props, row, res.expression, res.requires):
            return RowClass("witness")
        return RowClass("expected", "witness", witness_awaiting(full, listed, res.expression, res.requires))
    if isinstance(res, Independent):
        ok_w = witness_verified(pub, listed, props, row, res.witness.expression, res.witness.requires)
        missing = _unformalised(full, res.refutation)
        if ok_w and not missing:
            return RowClass("independent")
        aw = [] if ok_w else witness_awaiting(full, listed, res.witness.expression, res.witness.requires)
        aw += missing
        return RowClass("expected", "independent", aw)
    assert isinstance(res, (Open, Unresolved))
    return RowClass("open")
