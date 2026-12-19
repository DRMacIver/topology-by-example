"""Views of pages: everything a page's template reads, as plain data.

A template rendered from a view calls nothing of the builder: it reads the view (strings,
numbers, booleans, None, lists and dictionaries of these, with markup as ``Markup``), ``root``,
``page_path`` and the few parts of ``site`` every page shows. The same view renders the page
with Jinja here and with the Rust renderer (:mod:`.native`, which takes it as JSON), so a page
type whose template reads only its view can be rendered natively.
"""

from __future__ import annotations

from typing import TYPE_CHECKING, Any

from markupsafe import Markup, escape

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


class Pieces:
    """Markup that is a run of strings of a view's string table (:class:`StringTable`), as their
    numbers: the long lists of a page, whose items are few strings in many arrangements. Jinja
    prints it joined; the native renderer is given the numbers and joins them itself."""

    __slots__ = ("table", "ids")

    def __init__(self, table: StringTable, ids: list[int]) -> None:
        self.table = table
        self.ids = ids

    def __html__(self) -> str:
        strings = self.table.strings
        return "".join([strings[i] for i in self.ids])

    def __bool__(self) -> bool:
        return bool(self.ids)


class StringTable:
    """The strings the :class:`Pieces` of a build's views are made of, numbered as they are first
    asked for (:meth:`number`); the native renderer holds a copy (``native.render_view_pages``
    sends it what is new)."""

    def __init__(self) -> None:
        self.strings: list[str] = []
        self.numbers: dict[Any, int] = {}

    def number(self, key: Any, make: Any) -> int:
        """The number of the string known by ``key``, made by ``make()`` when first asked for."""
        n = self.numbers.get(key)
        if n is None:
            n = self.numbers[key] = len(self.strings)
            self.strings.append(str(make()))
        return n


#: the headings of the places that cite a record (``_macros.html``, ``citations``)
_CITED_HEADINGS = {"space": "Cited on space pages", "theorem": "Cited in proofs of other theorems",
                   "other": "Cited elsewhere"}


def theorem_view(site: Site, rid: str, root: str) -> dict[str, Any]:
    """The view of a theorem's page (``theorem.html``)."""
    t = site.c.theorems[rid]
    table = site.view_strings
    number = table.number
    link, href, draft = site.link, site.href, site.draft_html
    axiom = site.axiom_literal_html

    concerns = None
    properties, operators = t.concerns.get("properties", ()), t.concerns.get("operators")
    if t.kind == "general" and (properties or operators):
        listed = [o for o in t.concerns.get("operators", ()) if site.listed("operator", o)]
        parts = [f'{link("property", p, root)}{", " if i < len(properties) - 1 or operators else ""}'
                 for i, p in enumerate(properties)]
        parts += [f'{link("operator", o, root)}{", " if i < len(listed) - 1 else ""}' for i, o in enumerate(listed)]
        concerns = Markup("".join(parts))

    uses = site.theorem_uses(rid)
    impossible = []
    for sid, xs in uses["impossible"]:
        study = site.studies[sid]
        entries = []
        for x in xs:
            phrase = site.combination_phrase(x.literals, initial=False)
            if x.entry.axioms:
                head = f'{phrase}, assuming {" and ".join(str(axiom(a, root)) for a in x.entry.axioms)}'
            else:
                target = escape(root) + escape(href("slice", sid, f"x-{sid}-{x.key}"))
                head = f'<a href="{target}">{phrase}</a>'
            together = ""
            if len(x.theorems) > 1:
                others = ", ".join(str(site.theorem_ref(u, root, lean=False)) for u in x.theorems if u != rid)
                together = f" (together with {others})"
            entries.append(Markup(f"{head}{together}. That rules out {2 ** (study.n - len(x.literals))} of the "
                                  f"{study.total} combinations of its properties."))
        impossible.append({"slice": link("slice", sid, root), "entries": entries})

    witnessed = []
    for sid, occurring in uses["witnessed"]:
        base = f"{escape(root + href('slice', sid))}#c-{escape(sid)}-"
        expr_text = site.expr_text
        ids = [number(("witnessed", sid, base, o.rv.row),
                      lambda o=o: f'<li><a href="{base}{o.rv.row}">{expr_text(o.expression)}</a></li>')
               for o in occurring]
        witnessed.append({"slice": link("slice", sid, root), "count": len(occurring), "examples": Pieces(table, ids)})

    derived = None
    if uses["derived"]:
        ids = []
        for cell in uses["derived"]:
            s, p, value = cell.space, cell.property, cell.value == "true"
            ids += (
                number(("derived-space", s, root), lambda: (
                    f'    <li>{link("space", s, root)}: <a href="{escape(root)}{escape(href("space", s, "p-"))}')),
                number(("id", p), lambda: escape(p)),
                number(("derived-is", p, value), lambda: (
                    f'">{escape(site.predicate(p, value, subject="it"))}</a> ')),
                number(("derived-end", cell.status), lambda: f"{draft(cell.status)}</li>\n"),
            )
        derived = Pieces(table, ids)

    cited = [{"heading": _CITED_HEADINGS[g], "places": [{"href": x.href, "label": x.label} for x in xs]}
             for g, xs in site.citations("theorem", rid, skip=uses["derived_hrefs"])]
    return {
        "title_text": site.plain("theorem", rid),
        "name": site.name("theorem", rid),
        "statement": site.statement_html(t, root) if t.kind != "general" else None,
        "see_lean": site.see_lean("theorem", rid, root) if site.lean_href("theorem", rid, root) else None,
        "status": draft(t.status) if t.status != "lean" else None,
        "axioms": [axiom(a, root) for a in t.axioms],
        "construction": link("operator", t.operator, root) if t.kind == "transfer" else None,
        "concerns": concerns,
        "body": site.body(t.body, t.path, root),
        "consequences": (site.characterisation_consequences(rid, root) or None) if t.kind == "characterisation"
        else None,
        "impossible": impossible,
        "witnessed": witnessed,
        "derived": derived,
        "cited": cited,
        "references": [site.reference_html(r, root) for r in site.references(t)],
    }
