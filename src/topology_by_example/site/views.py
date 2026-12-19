"""Views of pages: everything a page's template reads, as plain data.

A template rendered from a view calls nothing of the builder: it reads the view (strings,
numbers, booleans, None, lists and dictionaries of these, with markup as ``Markup``), ``root``,
``page_path`` and the few parts of ``site`` every page shows. The same view renders the page
with Jinja here and with the Rust renderer (:mod:`.native`, which takes it as JSON), so a page
type whose template reads only its view can be rendered natively.
"""

from __future__ import annotations

from typing import TYPE_CHECKING, Any

from .render import notation_text

if TYPE_CHECKING:
    from ..open_problems import OpenProblemEntry, SolutionRecord
    from .build import Site

_ENTRY_FIELDS = (
    "id", "title", "domain", "domain_label", "status", "status_label", "tier", "difficulty", "points_waived",
    "is_half_solved", "is_solved", "legacy_points", "logical_type", "provenance_label", "is_merged", "survivor",
    "merged_into", "is_model_question", "statement_prose", "model_question", "difficulty_reason",
    "axioms_or_forcing_note", "type_slug", "lean_name", "lean_file", "lean_line", "lean_module", "short_lean_name",
)
_AWARD_FIELDS = (
    "contributor", "github", "agent", "model", "agent_label", "lean_declaration", "forcing_declaration", "is_half",
    "pr_url", "points_waived", "date", "notes", "negated", "side", "side_label", "resolution_label",
)


def _problem_link(e: OpenProblemEntry) -> dict[str, Any]:
    """What a link to another catalogue problem shows."""
    return {"id": e.id, "title": e.title, "page_path": e.page_path, "status": e.status,
            "status_label": e.status_label}


def catalogue_problem_view(site: Site, p: OpenProblemEntry, root: str) -> dict[str, Any]:
    """The view of a catalogue problem's page (``catalogue_problem.html``)."""
    from .build import SIDE_LABELS

    cat = site.catalogue
    assert cat is not None

    def award(a: SolutionRecord) -> dict[str, Any]:
        out = {k: getattr(a, k) for k in _AWARD_FIELDS}
        out["lean_href"] = site.catalogue_solution_lean_href(a, root)
        out["award_points"] = None if a.points_waived else p.award_points(a)
        return out

    view: dict[str, Any] = {k: getattr(p, k) for k in _ENTRY_FIELDS}
    prev_e, next_e = site.catalogue_neighbours(p)
    parent = cat.follow_up_parent(p)
    view.update(
        title_text=notation_text(p.title),
        points_text=f"{p.points:,}",
        rating_text=f"{p.rating:,}",
        hist=dict(site.catalogue_history(p)),
        lean_href=site.catalogue_lean_href(p, root),
        prev=None if prev_e is None else _problem_link(prev_e),
        next=None if next_e is None else _problem_link(next_e),
        parent=None if parent is None else _problem_link(parent),
        follow_ups=[_problem_link(e) for e in cat.follow_ups(p.id)],
        solution=None if p.solution is None else award(p.solution),
        half_awards=[award(a) for a in p.half_awards],
        remaining_points=p.remaining_points if p.is_half_solved else None,
        merged_in=[{**_problem_link(m), "negated": m.solution.negated} for m in cat.merged_from(p.id)],
        bonuses=[{"points": b.points, "contributor": b.contributor, "labelled": bool(b.model or b.agent),
                  "agent_label": b.agent_label, "date": b.date, "note": b.note} for b in cat.bonuses_for(p.id)],
        standing_assumptions=list(p.standing_assumptions or ()),
        origin_authors=list(p.origin_authors or ()),
        citation_html=site.catalogue_citation_html(p, root),
        answers=[[positive, [[_problem_link(other), negative, equivalent, [list(step) for step in steps]]
                             for other, negative, equivalent, steps in targets]]
                 for positive, targets in site.catalogue_consequences(p.id, root)],
        lean_html=site.catalogue_lean_html(p, root),
        prompt=site.catalogue_prompt(p),
    )
    if p.solution is not None and p.is_merged:
        view["surv"] = _problem_link(cat.by_id[p.survivor])
        view["direct"] = _problem_link(cat.by_id[p.merged_into])
        view["survivor_sides_text"] = "; ".join(SIDE_LABELS.get(s, s) for s in p.survivor_sides)
    return view
