"""Views of pages: everything a page's template reads, as plain data.

A template rendered from a view calls nothing of the builder: it reads the view (strings,
numbers, booleans, None, lists and dictionaries of these, with markup as ``Markup``), ``root``,
``page_path`` and the few parts of ``site`` every page shows. The same view renders the page
with Jinja here and with the Rust renderer (:mod:`.native`, which takes it as JSON), so a page
type whose template reads only its view can be rendered natively.
"""

from __future__ import annotations

import operator
from typing import TYPE_CHECKING, Any

from markupsafe import Markup, escape

from .. import _query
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


_entry_fields = operator.attrgetter(*_ENTRY_FIELDS)
_award_fields = operator.attrgetter(*_AWARD_FIELDS)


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
        out = dict(zip(_AWARD_FIELDS, _award_fields(a)))
        out["lean_href"] = site.catalogue_solution_lean_href(a, root)
        out["award_points"] = None if a.points_waived else p.award_points(a)
        return out

    view: dict[str, Any] = dict(zip(_ENTRY_FIELDS, _entry_fields(p)))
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
        remaining_consistency_target=p.remaining_consistency_target,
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
        lean_html=site.catalogue_lean_code(p, root),
        prompt=site.catalogue_prompt(p),
    )
    if p.solution is not None and p.is_merged:
        view["surv"] = _problem_link(cat.by_id[p.survivor])
        view["direct"] = _problem_link(cat.by_id[p.merged_into])
        view["survivor_sides_text"] = "; ".join(SIDE_LABELS.get(s, s) for s in p.survivor_sides)
    return view


class LeanCode:
    """Lazy Lean syntax-highlighted code for a view: Jinja calls :meth:`__html__`, while the
    native renderer highlights directly in Rust and vouches its HTML scan region."""

    __slots__ = ("site", "code", "root", "namespace", "opens", "self_href")

    def __init__(self, site: Site, code: str, root: str, namespace: str,
                 opens: tuple[str, ...], self_href: str | None = None) -> None:
        self.site = site
        self.code = code
        self.root = root
        self.namespace = namespace
        self.opens = opens
        self.self_href = self_href

    def __html__(self) -> str:
        return str(self.site.lean_code(self.code, self.root, self.namespace, self.opens, self.self_href))

    def __bool__(self) -> bool:
        return bool(self.code)


class Pieces:
    """Markup that is a run of strings: those of a view's string table (:class:`StringTable`), as
    their numbers, and strings of its own, as themselves. The long lists of a page are few strings
    in many arrangements. Jinja prints it joined; the native renderer is given the numbers (and
    the page's own strings) and joins them itself."""

    __slots__ = ("table", "ids")

    def __init__(self, table: StringTable, ids: list[int | str]) -> None:
        self.table = table
        self.ids = ids

    def __html__(self) -> str:
        strings = self.table.strings
        return "".join([x if type(x) is str else strings[x] for x in self.ids])

    def __bool__(self) -> bool:
        return bool(self.ids)


class StringTable:
    """The strings the :class:`Pieces` of a build's views are made of, numbered as they are first
    asked for (:meth:`number`); the native renderer holds a copy (``native.render_view_pages``
    sends it what is new)."""

    def __init__(self) -> None:
        self.strings: list[str] = []
        self.numbers: dict[Any, int] = {}
        #: what the makers of views keep with the table: numbers of its strings under keys that
        #: are cheaper to ask for in a long loop (by a cell, by a row of a study)
        self.held: dict[Any, Any] = {}

    def number(self, key: Any, make: Any) -> int:
        """The number of the string known by ``key``, made by ``make()`` when first asked for."""
        n = self.numbers.get(key)
        if n is None:
            n = self.numbers[key] = len(self.strings)
            self.strings.append(str(make()))
        return n

    def add(self, key: Any, string: Any) -> int:
        """The number of a new string, known by ``key`` from now on (for a caller that has looked
        ``key`` up in :attr:`numbers` itself: the long loops, which make no function for each
        string they ask for)."""
        n = self.numbers[key] = len(self.strings)
        self.strings.append(str(string))
        return n


#: the headings of the places that cite a record (``_macros.html``, ``citations``)
_CITED_HEADINGS = {"space": "Cited on space pages", "theorem": "Cited in proofs of other theorems",
                   "other": "Cited elsewhere"}


def _derived_cited(site: Site, cells: Any, rid: str) -> list[str]:
    """Where the values the theorem gives are, of the places that cite it (for
    ``Site.citations`` to leave out): a place that cites it from a space's page says which
    space, so the values on the other spaces' pages are not asked for."""
    places = site._citations.get(("theorem", rid))
    if not places:
        return []
    on = {x.space for x in places if x.space is not None}
    if not on:
        return []
    sd = site.__dict__
    pfx = sd.get("_view_space_p_href_prefix")
    if pfx is None:
        pfx = sd["_view_space_p_href_prefix"] = {
            sid: (f"families/{sp.family}.html#m-{sid}-p-" if sp.family is not None else f"spaces/{sid}.html#p-")
            for sid, sp in site.c.spaces.items()
        }
    if all(s in pfx for s in on):
        return [pfx[s] + p for s, p in cells.derived_places(rid) if s in on]
    href = site.href
    return [pfx[s] + p if s in pfx else href("space", s, f"p-{p}") for s, p in cells.derived_places(rid)]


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

    cells = cell_table(site)
    if cells is None:
        uses = site.theorem_uses(rid)
        derived_cells, derived_hrefs = uses["derived"], uses["derived_hrefs"]
    else:
        # (the cell table has the values the theorem gives; where they are is for the places
        # that cite the theorem to leave out)
        derived_cells = ()
        derived_hrefs = _derived_cited(site, cells, rid)
    impossible = []
    for sid, xs in site.theorem_impossible(rid):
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

    examples = example_table(site)
    if examples is None:
        witnessed = [{"slice": link("slice", sid, root), "count": len(occurring),
                      "examples": _example_pieces(site, sid, root, occurring)}
                     for sid, occurring in site.theorem_witnessed(rid)]
    else:
        witnessed = [{"slice": link("slice", sid, root), "count": count, "examples": items}
                     for sid, count, items in examples.witnessed(rid, root)]

    derived = None
    if cells is not None:
        derived = cells.derived(rid, root)
    elif derived_cells:
        ids = []
        for cell in derived_cells:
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
             for g, xs in site.citations("theorem", rid, skip=derived_hrefs)]
    return {
        "title_text": site.plain("theorem", rid),
        "name": site.name("theorem", rid),
        "statement": site.statement_html(t, root) if t.kind != "general" else None,
        "see_lean": site.see_lean("theorem", rid, root) or None,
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


# ----- the page of a space (``space.html``), and a member's section of its family's page

def macros(site: Site, template: str, root: str) -> Any:
    """The macros of ``template`` for a page at depth ``root``, to call from here: a fragment a
    view holds as markup is made by the macro that would have made it in the page."""
    held = site.__dict__.setdefault("_view_macros", {})
    module = held.get((template, root))
    if module is None:
        from . import build, native

        if build.NATIVE_LIVE_PAGES:
            module = native.Macros(site, template, root)
        else:
            module = site.env.get_template(template).make_module({"site": site, "root": root})
        held[template, root] = module
    return module


#: Whether the lists of a study's examples that a theorem or a space is used in are made by the
#: native table of them (``tbe_site::examples``), where the pages are rendered natively.
#: :func:`_example_pieces`, over ``Site.theorem_witnessed``, is its reference.
NATIVE_EXAMPLES = hasattr(_query, "ExampleTable")


class _ExampleHost:
    """What the native table of the studies' examples asks of the builder: the items of a list,
    each the first time a page at that depth needs it."""

    def __init__(self, site: Site) -> None:
        self.site = site
        #: for each study, the place of each of its examples (by the example's identity)
        self.places: dict[str, dict[int, int]] = {}
        #: for each study, the example that stands for each row (the first with it)
        self.first: dict[str, dict[Any, Any]] = {}

    def example_items(self, sid: str, root: str, examples: list[int]) -> list[str]:
        site = self.site
        occurring = site.studies[sid].occurring
        first = self.first.get(sid)
        if first is None:
            first = self.first[sid] = {}
            for o in occurring:
                first.setdefault(o.rv.row, o)
        base = f"{escape(root + site.href('slice', sid))}#c-{escape(sid)}-"
        expr_text = site.expr_text
        out = []
        for k in examples:
            row = occurring[k].rv.row
            out.append(f'<li><a href="{base}{row}">{expr_text(first[row].expression)}</a></li>')
        return out

    def place(self, sid: str) -> dict[int, int]:
        places = self.places.get(sid)
        if places is None:
            places = self.places[sid] = {id(o): k for k, o in enumerate(self.site.studies[sid].occurring)}
        return places


def example_table(site: Site) -> Any:
    """The native table of the studies' examples of this process's build
    (``_query.ExampleTable``): which theorems each example uses, read once, of which it makes
    the lists a theorem's page and a space's page show. None where the pages are not rendered
    natively (:func:`_example_pieces` makes the lists then)."""
    if not (NATIVE_EXAMPLES and site.is_view_page("theorem.html")):
        return None
    table = site.__dict__.get("_example_table")
    if table is None:
        host = _ExampleHost(site)
        table = site.__dict__["_example_table"] = (_query.ExampleTable(
            [(sid, [o.used_theorems for o in st.occurring]) for sid, st in site.studies.items()], host), host)
    return table[0]


def _examples(site: Site, sid: str, root: str, occurring: Any) -> Any:
    """The items of a list of examples of the study ``sid`` (the builder's own choice of them):
    the native table's markup, or :func:`_example_pieces`."""
    table = example_table(site)
    if table is None:
        return _example_pieces(site, sid, root, occurring)
    place = site.__dict__["_example_table"][1].place(sid)
    return table.items(sid, root, [place[id(o)] for o in occurring])


def _example_pieces(site: Site, sid: str, root: str, occurring: Any) -> Pieces:
    """The items of a list of the examples of the study ``sid``, each linked to its place on the
    study's page."""
    table = site.view_strings
    add, expr_text = table.add, site.expr_text
    # the numbers of the study's items for pages at this depth, by row
    held = table.held.get(("witnessed", sid, root))
    if held is None:
        held = table.held["witnessed", sid, root] = (
            f"{escape(root + site.href('slice', sid))}#c-{escape(sid)}-", {})
    base, rows = held
    try:
        return Pieces(table, [rows[o.rv.row] for o in occurring])  # (every item made already)
    except KeyError:
        pass
    get = rows.get
    ids = []
    for o in occurring:
        row = o.rv.row
        n = get(row)
        if n is None:
            n = rows[row] = add(("witnessed", sid, root, row),
                                f'<li><a href="{base}{row}">{expr_text(o.expression)}</a></li>')
        ids.append(n)
    return Pieces(table, ids)


def _proof_references(site: Site, rec: Any, root: str) -> str:
    """A proof's own references, shown with the proof."""
    refs = site.references(rec)
    if not refs:
        return ""
    items = "".join(f"<li>{site.reference_html(r, root)}</li>" for r in refs)
    return f'<div class="proof-refs"><p class="refs-label">References</p>\n<ul class="refs">{items}</ul></div>\n'


# ----- the native cell table (``tbe_site::cells``), and what it asks of the builder

#: Whether the parts of the pages that have an item for every cell (the rows, facts and proof
#: sections of a space; a property's value on every space; the values a theorem gives) are made
#: by the native cell table, where the pages are rendered natively. The builders of this module
#: (:class:`_SpaceCells`, :func:`_column_rows`, :func:`_fact_spaces`, the ``derived`` of
#: :func:`theorem_view`) are its reference: ``tests/test_native_site.py`` compares them.
NATIVE_CELLS = hasattr(_query, "CellTable")


def _step_head(site: Site, tid: str, root: str) -> str:
    """The start of the last step of a derived value: its theorem, before the premises."""
    t = site.c.theorems[tid]
    return (f'      <p class="how">Follows from the theorem “{site.link("theorem", t.id, root)}”'
            f'{site.draft_html(t.status)}, applied to:</p>\n      <ul class="premises">\n')


def _asked(site: Site, problem: str, root: str) -> str:
    """How an open value that a recorded problem asks is known."""
    return f'      <p class="how">An open question, asked in “{site.link("problem", problem, root)}”.</p>\n'


def _conditions(site: Site, cell: Any, root: str, drafts: bool) -> Any:
    """The side conditions the last step of a derived value needs, as items among its premises:
    for each, what the item is made from and a function that makes it."""
    sid = cell.space
    for subj, cid in site.step_conditions(cell):
        how = ("proved directly" if site.condition_recorded(subj, cid)
               else "proved for the family" if site.condition_from_family(subj, cid) else "by its construction")
        status = site.condition_status(subj, cid) if drafts else "lean"

        def make(subj: str = subj, cid: str = cid, how: str = how, status: Any = status) -> str:
            who = "this space" if subj == sid else site.arg_subject_link(subj, root)
            return (f'        <li>{site.condition_html(subj, cid, who)} '
                    f'{site.draft_html(status)} <span class="muted">({how})</span></li>\n')

        yield ("condition", None if subj == sid else subj, cid, root, how, status != "lean"), make


#: what the cell table asks for the first time a page needs it, by the kind of slot
#: (``tbe_site::cells``): the arguments are the ids the slot is about, its truth value, the root
_SLOTS: tuple[Any, ...] = (
    lambda site, p, _, flag, root: site.name("property", p),  # PROP_NAME
    lambda site, p, _, flag, root: site.predicate(p, flag, subject="this space"),  # PRED_THIS
    lambda site, p, _, flag, root: site.predicate(p, flag, subject=""),  # PRED_BARE
    lambda site, p, _, flag, root: escape(site.predicate(p, flag, subject="it")),  # PRED_IT
    lambda site, s, _, flag, root: site.name("space", s),  # SPACE_NAME
    lambda site, s, _, flag, root: escape(site.filter_text("space", s)),  # SPACE_FILTER
    lambda site, p, _, flag, root: site.link("property", p, root),  # PROP_LINK
    lambda site, p, _, flag, root: site.predicate(p, True, subject="it", root=root),  # PRED_IT_LINKED
    lambda site, p, _, flag, root: site.predicate(p, flag, root=root, initial=True),  # PRED_INITIAL
    lambda site, s, _, flag, root: site.link("space", s, root),  # SPACE_LINK
    lambda site, s, _, flag, root: escape(root + site.href("space", s, "p-")),  # SPACE_PROOFS
    lambda site, s, _, flag, root: site.arg_subject_link(s, root),  # ARG_LINK
    lambda site, t, _, flag, root: _step_head(site, t, root),  # STEP_HEAD
    lambda site, s, p, flag, root: _asked(site, site.cell[(s, p)].problem, root),  # ASKED
    lambda site, s, p, flag, root: _conditions_html(site, s, p, root),  # CONDITIONS
    lambda site, s, t, flag, root: _conditions_html_thm(site, s, t, root),  # CONDITIONS_THM
)


def _render_conditions_for(site: Site, sid: str, tid: str, t_conds: Any, root: str) -> str:
    sd = site.__dict__
    held = sd.get("_view_conditions")
    if held is None:
        held = sd["_view_conditions"] = {}
    how_cache = sd.get("_view_cond_how")
    if how_cache is None:
        how_cache = sd["_view_cond_how"] = {}
    full = site.full
    sp = full.spaces[sid]
    drafts = bool(site.drafts)
    out = []
    seen_sc: set[tuple[str, str]] | None = set() if len(t_conds) > 1 else None
    for role, cid in t_conds:
        subj = sid if role in (None, "result") else sp.args[int(role[3:]) - 1]
        if seen_sc is not None:
            pair = (subj, cid)
            if pair in seen_sc:
                continue
            seen_sc.add(pair)
        info = how_cache.get((subj, cid))
        if info is None:
            how = ("proved directly" if cid in full.spaces[subj].conditions
                   else "proved for the family" if site.condition_from_family(subj, cid) else "by its construction")
            status = site.condition_status(subj, cid) if drafts else "lean"
            info = how_cache[(subj, cid)] = (how, status)
        else:
            how, status = info
        key = ("condition", None if subj == sid else subj, cid, root, how, status != "lean")
        item = held.get(key)
        if item is None:
            who = "this space" if subj == sid else site.arg_subject_link(subj, root)
            item = held[key] = (f'        <li>{site.condition_html(subj, cid, who)} '
                                f'{site.draft_html(status)} <span class="muted">({how})</span></li>\n')
        out.append(item)
    return out[0] if len(out) == 1 else "".join(out)


def _conditions_html_thm(site: Site, sid: str, tid: str, root: str) -> str:
    """Side conditions for a theorem whose conditions depend only on ``(sid, tid, root)``."""
    sd = site.__dict__
    thm_cache = sd.get("_view_cond_thm")
    if thm_cache is None:
        thm_cache = sd["_view_cond_thm"] = {}
    thm_key = (sid, tid, root)
    hit = thm_cache.get(thm_key)
    if hit is not None:
        return hit
    t_conds = site.full.theorems[tid].conditions
    if not t_conds:
        thm_cache[thm_key] = ""
        return ""
    res = _render_conditions_for(site, sid, tid, t_conds, root)
    thm_cache[thm_key] = res
    return res


def _conditions_html(site: Site, sid: str, pid: str, root: str) -> str:
    """The side conditions of the last step of a derived value, as items (:func:`_conditions`):
    an item is the same wherever what it is made from is, so each is made once."""
    cell = site.cell[(sid, pid)]
    d = cell.derivation
    if d is None or d.asserted:
        return ""
    sd = site.__dict__
    no_conds = sd.get("_view_no_cond_thms")
    if no_conds is None:
        no_conds = sd["_view_no_cond_thms"] = {
            tid for tid, th in site.full.theorems.items()
            if not th.conditions and (th.kind != "transfer" or th.forward_lean is None)
        }
    tid = d.theorem
    if tid in no_conds:
        return ""
    thm_cache = sd.get("_view_cond_thm")
    if thm_cache is None:
        thm_cache = sd["_view_cond_thm"] = {}
    full = site.full
    t = full.theorems[tid]
    thm_key = (sid, tid, root)
    if t.kind != "transfer" or t.forward_lean is None:
        hit = thm_cache.get(thm_key)
        if hit is not None:
            return hit
        t_conds = t.conditions
        if not t_conds:
            thm_cache[thm_key] = ""
            return ""
    else:
        t_conds = site._step_theorem_conditions(cell)
        if not t_conds:
            return ""
        hit = thm_cache.get(thm_key)
        if hit is not None:
            return hit
    held = sd.get("_view_conditions")
    if held is None:
        held = sd["_view_conditions"] = {}
    how_cache = sd.get("_view_cond_how")
    if how_cache is None:
        how_cache = sd["_view_cond_how"] = {}
    sp = full.spaces[sid]
    drafts = bool(site.drafts)
    out = []
    seen_sc: set[tuple[str, str]] | None = set() if len(t_conds) > 1 else None
    for role, cid in t_conds:
        subj = sid if role in (None, "result") else sp.args[int(role[3:]) - 1]
        if seen_sc is not None:
            pair = (subj, cid)
            if pair in seen_sc:
                continue
            seen_sc.add(pair)
        info = how_cache.get((subj, cid))
        if info is None:
            how = ("proved directly" if cid in full.spaces[subj].conditions
                   else "proved for the family" if site.condition_from_family(subj, cid) else "by its construction")
            status = site.condition_status(subj, cid) if drafts else "lean"
            info = how_cache[(subj, cid)] = (how, status)
        else:
            how, status = info
        key = ("condition", None if subj == sid else subj, cid, root, how, status != "lean")
        item = held.get(key)
        if item is None:
            who = "this space" if subj == sid else site.arg_subject_link(subj, root)
            item = held[key] = (f'        <li>{site.condition_html(subj, cid, who)} '
                                f'{site.draft_html(status)} <span class="muted">({how})</span></li>\n')
        out.append(item)
    res = out[0] if len(out) == 1 else "".join(out)
    if thm_cache is not None:
        thm_cache[thm_key] = res
    return res


class _CellHost:
    """What the native cell table asks of the builder (``rust/tbe-query-py/src/site_cells.rs``),
    where a view is made: the model's words, each the first time a page needs it."""

    def __init__(self, site: Site) -> None:
        from .build import _cap_html

        self.site = site
        self._cap_html = _cap_html
        self._reason_cap_cache: dict[str, tuple[str, str]] = {}

    def supply(self, kind: int, a: str, b: str, flag: bool, root: str) -> str:
        return str(_SLOTS[kind](self.site, a, b, flag, root))

    def supply_batch(self, items: list[tuple[int, str, str, bool]], root: str) -> list[str]:
        site = self.site
        slots = _SLOTS
        sd = site.__dict__
        no_conds = sd.get("_view_no_cond_thms")
        if no_conds is None:
            no_conds = sd["_view_no_cond_thms"] = {
                tid for tid, th in site.full.theorems.items()
                if not th.conditions and (th.kind != "transfer" or th.forward_lean is None)
            }
        thm_cache = sd.get("_view_cond_thm")
        if thm_cache is None:
            thm_cache = sd["_view_cond_thm"] = {}
        fwd_thms = sd.get("_view_fwd_cond_thms")
        if fwd_thms is None:
            fwd_thms = sd["_view_fwd_cond_thms"] = {
                tid for tid, th in site.full.theorems.items()
                if th.kind == "transfer" and th.forward_lean is not None
            }
        fwd_cache = sd.get("_view_cond_fwd")
        if fwd_cache is None:
            fwd_cache = sd["_view_cond_fwd"] = {}
        held_cond = sd.get("_view_conditions")
        if held_cond is None:
            held_cond = sd["_view_conditions"] = {}
        how_cache = sd.get("_view_cond_how")
        if how_cache is None:
            how_cache = sd["_view_cond_how"] = {}
        step_conds = site._step_theorem_conditions
        cells = site.cell
        full_spaces = site.full.spaces
        out: list[str] = []
        append = out.append
        for kind, a, b, flag in items:
            if kind == 14:
                cell = cells[(a, b)]
                d = cell.derivation
                if d is None or d.asserted:
                    append("")
                    continue
                tid = d.theorem
                if tid in no_conds:
                    append("")
                    continue
                if tid in fwd_thms:
                    t_conds = step_conds(cell)
                    if not t_conds:
                        append("")
                        continue
                    fkey = (a, tid, t_conds, root)
                    fhit = fwd_cache.get(fkey)
                    if fhit is None:
                        if len(t_conds) == 1:
                            role, cid = t_conds[0]
                            subj = a if role in (None, "result") else full_spaces[a].args[int(role[3:]) - 1]
                            info = how_cache.get((subj, cid))
                            if info is not None:
                                how, status = info
                                item = held_cond.get(("condition", None if subj == a else subj, cid, root, how, status != "lean"))
                                if item is not None:
                                    fhit = fwd_cache[fkey] = item
                        if fhit is None:
                            fhit = fwd_cache[fkey] = _render_conditions_for(site, a, tid, t_conds, root)
                    append(fhit)
                    continue
                hit = thm_cache.get((a, tid, root))
                if hit is not None:
                    append(hit)
                    continue
                append(_conditions_html(site, a, b, root))
            elif kind == 15:
                hit = thm_cache.get((a, b, root))
                if hit is not None:
                    append(hit)
                else:
                    append(_conditions_html_thm(site, a, b, root))
            else:
                append(str(slots[kind](site, a, b, flag, root)))
        return out

    def reason(self, sid: str, pid: str) -> tuple[str, str]:
        """Why a derived value holds: inside a sentence, and with a capital."""
        r = self.site.reason(self.site.cell[(sid, pid)])
        s = str(r)
        hit = self._reason_cap_cache.get(s)
        if hit is None:
            hit = self._reason_cap_cache[s] = (s, str(self._cap_html(r)))
        return hit

    # the words the table makes the reasons of itself (``tbe_site::reasons``, whose reference
    # is ``Site.reason``): the forms of a property or side condition, as ``Site.predicates``
    # reads them of an item without links; a space as a subject; a theorem's name

    def words(self, condition: bool, rid: str) -> tuple[str, bool, bool, str, str, str, str, bool, bool]:
        site = self.site
        item = site._item("condition" if condition else "property", rid, True)
        forms = item[0]
        html = lambda text: str(site._form_html(item, text, None))  # noqa: E731
        return ("" if forms.adjective is None else html(forms.adjective),
                forms.copular_for(False), forms.copular_for(True),
                html(forms.verb(False, False)), html(forms.verb(False, True)),
                html(forms.verb(True, False)), html(forms.verb(True, True)),
                " not " in f" {forms.verb(False, False)} ", " not " in f" {forms.verb(False, True)} ")

    def subject(self, sid: str) -> str:
        return str(self.site.arg_subject(sid))

    def theorem_name(self, tid: str) -> str:
        return str(escape(self.site.full_name("theorem", tid)))


#: Whether the native cell table words the reasons of the derived values itself
#: (``tbe_site::reasons``), of the forms, subjects and theorem names it asks the builder for;
#: ``Site.reason`` is its reference (``tests/test_native_site.py`` compares them on every cell)
#: and words the few the table leaves to it.
NATIVE_REASONS = True


def _reason_model(site: Site) -> tuple[list, dict, dict]:
    """What the reasons read of the model besides the cells (``CellTable.reason_model``): the
    side conditions with what implies each; each theorem's side conditions by role and, where
    its forward clause needs none (``Theorem.clause_conditions``), its operator and that clause;
    each space's operator and arguments."""
    c, full = site.c, site.full

    def role(r: str | None) -> int:
        return 0 if r in (None, "result") else int(r[3:])

    conditions = [(cid, list(cond.implied_by)) for cid, cond in full.conditions.items()]
    theorems = {}
    for tid, t in full.theorems.items():
        forward = None
        if (t.kind == "transfer" and t.forward_lean is not None and t.rule == "iff-all"
                and t.operator is not None and t.clauses):
            forward = (t.operator, [(role(r), q, v) for r, q, v in t.clauses[0]])
        theorems[tid] = ([(role(r), cid) for r, cid in t.conditions], forward)
    spaces = {sid: (full.spaces[sid].operator, list(full.spaces[sid].args)) for sid in c.spaces if sid in full.spaces}
    return conditions, theorems, spaces


def cell_table(site: Site) -> Any:
    """The native cell table of this process's build (``_query.CellTable``): the cells, read
    once, of which it makes the markup that has an item for every cell. None where the pages are
    not rendered natively (the builders of this module make that markup then)."""
    if not (NATIVE_CELLS and site.is_view_page("space.html")):
        return None
    table = site.__dict__.get("_cell_table")
    if table is None:
        from types import SimpleNamespace as Stand

        c, full = site.c, site.full
        theorems = {tid: (t.kind != "transfer" and all(role in (None, "result") for role, _ in t.conditions))
                    + 2 * bool(t.conditions)
                    + 4 * (t.kind == "transfer" and t.forward_lean is not None)
                    for tid, t in full.theorems.items()}
        # how a value that has no reason is known, in the order of ``tbe_site::cells::HOW_*``
        asserted, family = Stand(asserted=True, family=None), Stand(asserted=True, family="x")
        fixed = [Stand(value="independent", derivation=None, explained=False),
                 Stand(value="true", derivation=family, explained=False),
                 Stand(value="true", derivation=asserted, explained=False),
                 Stand(value="unknown", derivation=None, explained=True),
                 Stand(value="unknown", derivation=None, explained=False)]
        table = site.__dict__["_cell_table"] = _query.CellTable(
            [(sid, sp.family is not None) for sid, sp in c.spaces.items()],
            list(site.property_order) + list(c.secondary_properties),
            len(site.property_order), list(site.space_order), site.cell, site.listed_facts, site.shown_facts,
            theorems, [str(site.value_html(v)) for v in ("true", "false", "independent", "unknown")],
            str(site.draft_html(None)), str(site.witness_only_html(Stand(witness_only=True))),
            [(str(site.how_text(x)), str(site.how_text(x, True))) for x in fixed], bool(site.drafts),
            _CellHost(site))
        if NATIVE_REASONS and hasattr(table, "reason_model"):
            table.reason_model(*_reason_model(site))
    return table


class _SpaceCells:
    """The parts of a space's page that have an item for every property: the rows of the table of
    its properties, its facts and the sections of its proofs, as the numbers of strings of the
    view strings. A string is known by everything it is made from, so that the pages of the
    spaces share them (a row "compact: true, because it is finite" is one string, whichever the
    space). The reference of the native cell table (:func:`cell_table`), which makes the same
    markup of the cells themselves but for the parts of a section that :meth:`own` gives."""

    def __init__(self, site: Site, sid: str, root: str) -> None:
        self.site, self.sid, self.root = site, sid, root
        sp = site.c.spaces[sid]
        self.sp = sp
        self.member = sp.family is not None
        #: what the ids of the sections of the page start with (``Site.anchor``)
        self.a = f"m-{sid}-" if self.member else ""
        self.h = "h4" if self.member else "h3"
        self.table = site.view_strings
        self.drafts = bool(site.drafts)

    def rows(self) -> Pieces:
        """The rows of the table of the space's properties: each property (linked to its proof on
        the page), its value, and how it is known."""
        site, sid, a, drafts = self.site, self.sid, self.a, self.drafts
        cells, reason, how_word = site.cell, site.reason, site.how_word
        numbers, add = self.table.numbers, self.table.add
        get = numbers.get
        ids = []
        for p in site.property_order:
            cell = cells[(sid, p)]
            how = reason(cell)
            if how is None:
                how = how_word(cell)
            key = ("row", a, p, cell.value, how, cell.derivation is None, cell.problem is not None and cell.explained,
                   drafts and cell.status != "lean", cell.witness_only)
            n = get(key)
            if n is None:
                n = add(key, self._row(cell))
            ids.append(n)
        return Pieces(self.table, ids)

    def _row(self, cell: Any) -> str:
        site = self.site
        at = escape(f"{self.a}p-{cell.property}")
        how = site.how_text(cell, True)
        if cell.derivation is None and cell.value != "independent" and not cell.explained:
            known = how
        else:
            known = f'<a href="#{at}">{how}</a>'
            if not cell.explained:
                known += str(site.draft_html(cell.status))
        return (f'      <tr><th scope="row"><a href="#{at}">{site.name("property", cell.property)}</a></th>\n'
                f'      <td>{site.value_html(cell.value)}</td>\n'
                f'      <td>{known}\n{site.witness_only_html(cell)}</td></tr>\n')

    def facts(self, cells: list) -> Pieces:
        """The items of the list of the space's facts: what the space is, linked to the property,
        and how that is known, linked to the proof on the page."""
        site, a, root, drafts = self.site, self.a, self.root, self.drafts
        reason, how_word = site.reason, site.how_word
        get, add = self.table.numbers.get, self.table.add
        ids = []
        for cell in cells:
            how = reason(cell)
            if how is None:
                how = how_word(cell)
            key = ("fact", a, root, cell.property, cell.value, how, drafts and cell.status != "lean", cell.witness_only)
            n = get(key)
            if n is None:
                n = add(key, self._fact(cell))
            ids.append(n)
        return Pieces(self.table, ids)

    def _fact(self, cell: Any) -> str:
        site, root = self.site, self.root
        p, value = cell.property, cell.value
        what = (f'Whether {site.predicate(p, True, subject="it", root=root)}' if value == "unknown"
                else str(site.predicate(p, value != "false", root=root, initial=True)))
        return (f'    <li>{what}{" (independent of ZFC)" if value == "independent" else ""} — '
                f'<a href="#{escape(f"{self.a}p-{p}")}">{escape(site.how_text(cell))}</a>'
                f'{site.draft_html(cell.status)}{site.witness_only_html(cell)}</li>\n')

    def _open(self, cell: Any) -> int:
        """The start of a value's section among the proofs: its heading, inside the summary of a
        disclosure for a known value."""
        key = ("open", self.a, self.root, cell.property, cell.value, self.drafts and cell.status != "lean",
               cell.witness_only)
        n = self.table.numbers.get(key)
        if n is None:
            site, h = self.site, self.h
            at = escape(f"{self.a}p-{cell.property}")
            known = cell.value != "unknown"
            n = self.table.add(key, (
                f'  <section class="cell-detail" id="{at}" aria-labelledby="{at}-h">\n'
                + ('<details class="derivation"><summary>' if known else "")
                + f'    <{h} id="{at}-h">{site.link("property", cell.property, self.root)}: '
                  f'{site.value_html(cell.value)} {site.draft_html(cell.status)}{site.witness_only_html(cell)}</{h}>\n'
                + ("</summary>" if known else "")))
        return n

    def _step(self, cell: Any, ids: list) -> None:
        """The last step of a derived value: the theorem, the side conditions it needs and its
        premises, each with how it is known."""
        site, sid, a, root, drafts = self.site, self.sid, self.a, self.root, self.drafts
        get, add = self.table.numbers.get, self.table.add
        reason, how_word, cells = site.reason, site.how_word, site.cell
        d = cell.derivation
        key = ("step", d.theorem, root)
        n = get(key)
        if n is None:
            n = add(key, _step_head(site, d.theorem, root))
        ids.append(n)
        for key, make in _conditions(site, cell, root, drafts):
            n = get(key)
            if n is None:
                n = add(key, make())
            ids.append(n)
        for subj, q, val in dict.fromkeys(d.premises):
            pc = cells[(subj, q)]
            how = reason(pc)
            if how is None:
                how = how_word(pc)
            key = ("premise", a if subj == sid else None, None if subj == sid else subj, q, val, root,
                   drafts and pc.status != "lean", how)
            n = get(key)
            if n is None:
                if subj == sid:
                    literal = (f'<a href="#{escape(f"{a}p-{q}")}">'
                               f'{site.predicate(q, val, subject="this space")}</a>')
                else:
                    literal = (f'{site.arg_subject_link(subj, root)} '
                               f'<a href="{escape(root + site.href("space", subj, "p-" + q))}">'
                               f'{site.predicate(q, val, subject="")}</a>')
                n = add(key, f'        <li>{literal} {site.draft_html(pc.status)} '
                             f'<span class="muted">({site.how_text(pc)})</span></li>\n')
            ids.append(n)

    def _cases(self, cell: Any, v: Any) -> str:
        """The cases of a value that is independent of ZFC: recorded (``v``), or derived."""
        site, sid, root, p = self.site, self.sid, self.root, cell.property
        axiom, draft = site.axiom_literal_html, site.draft_html
        out = ['      <p class="how">Independent of ZFC. Its value in each case:</p>\n      <ul class="cases">']

        def case(cs: Any, kind: str, case_id: str) -> str:
            lean = f" {site.see_lean(kind, case_id, root)}" if site.lean_href(kind, case_id, root) else ""
            return (f'<li>{site.value_html("true" if cs.value else "false")} assuming '
                    f'{" and ".join([str(axiom(x, root)) for x in cs.axioms])}{draft(cs.status)}{lean}')

        if cell.value == "independent" and v:
            for k, cs in enumerate(v.cases, start=1):
                out.append(f'{case(cs, "case", f"{sid}/{p}/{k}")}</li>')
        else:
            for cs in cell.cases:
                out.append(f'        {case(cs, "derived-case", f"{sid}/{p}/{cs.axioms[0]}")}'
                           f'          <div class="conditional-proof">'
                           f'{site.conditional_proof_html(sid, p, cs.axioms, root)}</div>\n        </li>')
        out.append("</ul>\n")
        return "".join(out)

    def proofs(self) -> Pieces:
        """The sections of the space's proofs: one for each property of the table, then one for
        each fact shown."""
        site, sid, root, sp = self.site, self.sid, self.root, self.sp
        values = sp.values
        get, add = self.table.numbers.get, self.table.add
        closed, known, unknown = (
            self.table.number(("end", x), lambda x=x: x)
            for x in ("      </ul>\n</details>  </section>\n", "</details>  </section>\n", "  </section>\n"))
        ids: list = []
        for cell in site.cells_for_space(sid) + site.shown_facts[sid]:
            p = cell.property
            v = values.get(p)
            d = cell.derivation
            ids.append(self._open(cell))
            if not v and not cell.cases and d is not None and not d.asserted and cell.value != "unknown":
                # most sections of most pages: the last step of a derivation, with no recorded proof
                self._step(cell, ids)
                ids.append(closed)
                continue
            how = self._how(cell, v)
            if how is not None:
                ids.append(how)
            elif d is None:
                key = ("unknown", cell.problem if cell.explained else None, root)
                n = get(key)
                if n is None:
                    n = add(key, _asked(site, cell.problem, root) if cell.explained else
                            '      <p class="how">Currently unknown here. No verified value is recorded.</p>\n')
                ids.append(n)
            else:
                self._step(cell, ids)
                ids.append("      </ul>\n")
            if v:
                ids.append(self._recorded(v))
            ids.append(known if cell.value != "unknown" else unknown)
        return Pieces(self.table, ids)

    def _how(self, cell: Any, v: Any) -> str | None:
        """How a value with cases, or one proved directly, is known: the part of its section
        that is the page's own. None for any other value."""
        site, sid, root, p = self.site, self.sid, self.root, cell.property
        d = cell.derivation
        if (cell.value == "independent" and v) or cell.cases:
            return self._cases(cell, v)
        if d is None or not d.asserted:
            return None
        lean = site.see_lean("value", f"{sid}/{p}", root)
        if lean:
            lean = f" {lean}"
        if d.family:
            cache = site.__dict__.get("_view_family_how")
            if cache is None:
                cache = site.__dict__["_view_family_how"] = {}
            key = (d.family, root, lean)
            hit = cache.get(key)
            if hit is not None:
                return hit
            fv = site.family_of_value(d.family)
            when = f" when {site.when_html(fv.family, fv.when)}" if fv.when else ""
            target = site.href("family", fv.family, site.family_value_anchor(fv.id))
            out = (f'      <p class="how">Proved for every space of the family{when}: '
                   f'<a href="{escape(root)}{escape(target)}">the proof</a>.{lean}</p>\n')
            cache[key] = out
            return out
        return f'      <p class="how">{escape(site.how_word(cell))} for this space.{lean}</p>\n'

    def _recorded(self, v: Any) -> str:
        """The recorded proof of a value, with its references."""
        site, root = self.site, self.root
        body = site.body(v.body, v.path, root, shift=3 if self.member else 2) if v.body.strip() else ""
        refs = _proof_references(site, v, root)
        return f'      <div class="prose">{body}</div>\n      {refs}\n'

    def own(self, table: Any) -> list[tuple[int, str | None, str | None]]:
        """What the native cell table does not make of the sections of the space's proofs: for
        each section that has any, its place, how its value is known (:meth:`_how`) and its
        recorded proof, made in the order of the page (a proof records the links of its prose
        that lead nowhere)."""
        cells, values = self.site.cell, self.sp.values
        out = []
        for place, p in table.own_sections(self.sid, list(values)):
            v = values.get(p)
            how = self._how(cells[(self.sid, p)], v)
            body = self._recorded(v) if v else None
            if how is not None or body is not None:
                out.append((place, how, body))
        return out


#: Whether the rows of a space's cardinal functions are made here (:func:`_cardinal_row`) and not
#: by the macro ``value_row`` of ``_cardinal_macros.html``, its reference
#: (``tests/test_native_site.py`` compares them).
CARDINAL_ROWS = True


def _cardinal_proof(site: Site, root: str, name: str, label: Any) -> str:
    """The macro ``proof`` of ``_cardinal_macros.html``: a label linked to a Lean declaration."""
    held = site.__dict__.get("_view_cardinal_proofs")
    if held is None:
        held = site.__dict__["_view_cardinal_proofs"] = {}
    key = (root, name, label)
    out = held.get(key)
    if out is None:
        href = site.lean_resolver(root)(name, "", ()) if site.lean_modules else None
        out = held[key] = (f'<a href="{escape(href)}" title="{escape(name)}">{escape(label)}</a>' if href
                           else str(escape(label)))
    return out


def _cardinal_row(site: Site, sid: str, a: str, k: str, v: Any, raw: Any, root: str) -> str:
    """One row of the table of a space's cardinal functions (the macro ``value_row``)."""
    ct = site.cardinals
    e = escape
    cache = site.__dict__.get("_card_row_parts")
    if cache is None:
        cache = site.__dict__["_card_row_parts"] = {}
    hkey = (root, k)
    head_part = cache.get(hkey)
    if head_part is None:
        functions, symbols = ct.functions, ct.symbols
        if k in functions:
            name = str(e(functions[k].name))
            head = f'<a href="{e(root)}cardinals/{e(k)}.html" title="{name}">{name}</a>'
        else:
            head = str(e(symbols[k]))
        head_part = cache[hkey] = (str(e(k)), f'{head} <span class="item-note">{e(symbols[k])}</span>')
    ek, head_html = head_part
    ea = str(e(a)) if a and ("&" in a or "<" in a or ">" in a or '"' in a or "'" in a) else a
    witness = (sid, k) in ct.witness
    lbl = v.label(k)
    elbl = str(e(lbl)) if ("&" in lbl or "<" in lbl or ">" in lbl or '"' in lbl or "'" in lbl) else lbl
    out = [f'      <tr id="{ea}cardinal-{ek}"><th scope="row">{head_html}'
           f'</th>\n      <td>{elbl}{" <small>(example only)</small>" if witness else ""}']
    if (sid, k) in ct.ch:
        ch_html = cache.get(("ax", root, "ch"))
        if ch_html is None:
            ch_html = cache[("ax", root, "ch")] = str(site.axiom_literal_html("ch", root))
        out.append(f'<br>Under {ch_html} the value is ℵ₁'
                   f'{" for this example" if witness else ""}.')
    out.append("</td>\n")
    if raw:
        rv = raw.values[k]
        if rv is None:
            out.append(f"<td>{elbl}</td>")
        else:
            s_rv = str(rv)
            out.append(f"<td>{e(s_rv) if ('&' in s_rv or '<' in s_rv) else s_rv}</td>")
    out.append("      <td>\n")
    if v.domain and (sid, "t1") in ct.used:
        out.append(f'<a href="#{ea}p-t1">Fails T₁</a>')
    trail = v.proof
    axioms, facts, results = trail.axioms, trail.facts, trail.results
    if axioms:
        last_ax = len(axioms) - 1
        for i, x in enumerate(axioms):
            ax_s = cache.get(("ax", root, x))
            if ax_s is None:
                ax_s = cache[("ax", root, x)] = str(site.axiom_literal_html(x, root))
            out.append(ax_s)
            if facts or i < last_ax:
                out.append(", ")
    if facts:
        last_f = len(facts) - 1
        prop_names = site.__dict__.get("_card_prop_names")
        if prop_names is None:
            prop_names = site.__dict__["_card_prop_names"] = {}
        for i, lit in enumerate(facts):
            neg = lit[0] == "~"
            pid = lit[1:] if neg else lit
            pname = prop_names.get(pid)
            if pname is None:
                pname = prop_names[pid] = str(e(site.name("property", pid)))
            out.append(f'          <a href="#{ea}p-{pid}">{"¬" if neg else ""}'
                       f'{pname}</a>{", " if i < last_f else ""}')
    if results:
        if facts or axioms:
            out.append("<br>")
        explanations = ct.explanations
        if len(results) == 1:
            name = results[0]
            out.append(_cardinal_proof(site, root, name, explanations.get(name, "Direct computation")))
        else:
            out.append(" · ".join([_cardinal_proof(site, root, name, explanations.get(name, "Direct computation"))
                                   for name in results]))
    out.append("      </td></tr>\n")
    return "".join(out)


def _cardinal_tail_direct(site: Site, rid: str, member: bool, a: str, raw: Any, root: str) -> str:
    """Direct Python port of ``_cardinal_macros.html::values_tail`` (byte-for-byte identical,
    avoiding MiniJinja ``call_macro`` startup and per-space crossings)."""
    ct = site.cardinals
    e = escape
    out: list[str] = []
    rel = ct.relative[rid]
    if rel:
        ex_note = " for the example only" if member else ""
        out.append(f"  <p>Further comparisons{ex_note}</p>\n  <ul>")
        symbols = ct.symbols
        for x, op, y, name in rel:
            out.append(f"    <li>{_cardinal_proof(site, root, name, f'{symbols[x]} {op} {symbols[y]}')}</li>\n")
        out.append("</ul>\n")
    if rid in ct.finite:
        size = ct.profiles[rid].values["size"]
        out.append(f'    <p>This space is <a href="#{e(a)}p-finite">finite</a>{site.witness_only_html(site.cell[(rid, "finite")])}.\n')
        if raw:
            ex_note = " for this example" if member else ""
            out.append(f'    {_cardinal_proof(site, root, raw.theorem, "The finite calculation")} gives the values without the minimum of ℵ₀{ex_note}.\n'
                       f'    <a href="{e(root)}cardinals/index.html#finite-comparison">Compare finite spaces</a>.\n')
        elif size.exact and size.exact != "zero":
            ns = ct.namespace
            ex_note = " for this example" if member else ""
            out.append(f'    Without the minimum of ℵ₀,\n'
                       f'    {_cardinal_proof(site, root, ns + "Unfloored.character_eq_one", "χ")} =\n'
                       f'    {_cardinal_proof(site, root, ns + "Unfloored.piCharacter_eq_one", "πχ")} =\n'
                       f'    {_cardinal_proof(site, root, ns + "Unfloored.tightness_eq_one", "t")} = 1{ex_note}.\n')
        out.append("</p>\n")
    if rid == "tight-novak":
        out.append(f'  <p>Here {_cardinal_proof(site, root, ct.namespace + "Standard.tightNovak_weight_eq", "w = max(2^𝔠, χ)")}.</p>\n')
    elif rid == "double-tight-novak":
        ns = ct.namespace
        out.append(f'  <p>Doubling preserves the\n'
                   f'    {_cardinal_proof(site, root, ns + "Standard.doubleTightNovak_character_eq", "character")},\n'
                   f'    {_cardinal_proof(site, root, ns + "Standard.doubleTightNovak_pseudocharacter_eq", "pseudocharacter")}\n'
                   f'    and {_cardinal_proof(site, root, ns + "Standard.doubleTightNovak_weight_eq", "weight")}\n'
                   f'    of {site.link("space", "tight-novak", root)}.</p>\n')
    if site.catalogue:
        by_id = site.catalogue.by_id
        for pid, message in ct.questions.get(rid, ()):
            entry = by_id.get(pid)
            if entry is not None:
                out.append('    <p class="cardinal-question">\n')
                if rid == "stone-cech-remainder":
                    out.append(f'      For regular 𝔠, {_cardinal_proof(site, root, ct.namespace + "Standard.remainder_piCharacter_of_regular", "πχ = 𝔠")}.\n')
                elif rid == "countable-power-real-cofinite-fan":
                    out.append(f'      Its tightness {_cardinal_proof(site, root, ct.namespace + "Standard.FanProduct.tightness_power_eq", "equals that of the countable power of the sequential fan with 𝔠 spokes")}.\n')
                out.append(f'      <a href="{e(root)}{e(entry.page_path)}">{e(message)}</a>\n    </p>\n')
    return "".join(out)


def _cardinals_view(site: Site, sid: str, root: str, member: bool, a: str) -> dict[str, Any]:
    """A space's cardinal functions (``_cardinal_values.html``)."""
    ct = site.cardinals
    table = site.view_strings
    get, add = table.numbers.get, table.add
    raw = ct.unfloored.get(sid)
    t1 = (sid, "t1") in ct.used
    ids = []
    for k, value in ct.profiles[sid].values.items():
        key = ("cardinal", a, root, k, value, raw is not None, raw.values[k] if raw else None, (sid, k) in ct.ch,
               (sid, k) in ct.witness, bool(value.domain) and t1)
        n = get(key)
        if n is None:
            if CARDINAL_ROWS:
                n = add(key, _cardinal_row(site, sid, a, k, value, raw, root))
            else:
                n = add(key, macros(site, "_cardinal_macros.html", root).value_row(sid, a, k, value, raw))
        ids.append(n)
    if CARDINAL_ROWS and not (ct.relative[sid] or sid in ct.finite or sid in _CARDINAL_TAILS
                              or ct.questions.get(sid)):
        # (nothing follows the table of most spaces: what the macro gives then is made once)
        tail = _held(site, ("cardinal-tail", root),
                     lambda: macros(site, "_cardinal_macros.html", root).values_tail(sid, member, a, raw))
    else:
        tail = Markup(macros(site, "_cardinal_macros.html", root).values_tail(sid, member, a, raw))
    return {"raw": bool(raw), "rows": Pieces(table, ids), "tail": tail}


#: the spaces whose cardinal functions the macro ``values_tail`` has a note of its own for
_CARDINAL_TAILS = frozenset({"tight-novak", "double-tight-novak"})


def space_view(site: Site, sid: str, root: str) -> dict[str, Any]:
    """The view of a space's page (``space.html``) and, for a member of a family, of its section
    of the family's page (``_space_body.html``, which both include). What rendering the page
    records (the links of its prose that lead nowhere) is recorded here, in the page's order."""
    sp = site.c.spaces[sid]
    cells = _SpaceCells(site, sid, root)
    member, a = cells.member, cells.a
    link, inline, axiom, draft = site.link, site.renderer.inline, site.axiom_literal_html, site.draft_html
    general = macros(site, "_macros.html", root)

    def see_lean(kind: str, rid: str) -> Markup | None:
        return site.see_lean(kind, rid, root) if site.lean_href(kind, rid, root) else None

    view: dict[str, Any] = {
        "title_text": site.plain("space", sid),
        "name": site.name("space", sid),
        "member": member,
        "a": a,
        "aliases": [inline(x, sid) for x in site.shown_aliases(sp.name, sp.aliases)],
    }
    requirements = site.space_requirements(sid)
    view["facts_dl"] = bool(sp.operator or requirements or member)
    view["hypothesis"] = site.hypothesis_html(sid, root) if member else None
    view["witness_only"] = bool(member and site.witness_only_count(sid))
    view["example"] = inline(sp.example, sid) if member and sp.example else None
    view["construction"] = (site.construction_html(sp.operator, sp.args, root, initial=True) if sp.operator
                            else None)
    view["requirements"] = [axiom(x, root) for x in requirements]
    view["see_lean"] = see_lean("space", sid)
    view["contrast"] = ([[site.space_subject_link(o, root), pred] for o, pred in site.member_contrast(sid, root)]
                        if member else [])
    view["legend"] = _legend(site, general, member, len(site.members(sp.family)) if member else 2, root)
    table = cell_table(site)
    view["rows"] = cells.rows() if table is None else table.rows(sid, root)
    view["body"] = site.body(sp.body, sp.path, root, shift=(1 if member else 0))
    view["cardinals"] = _cardinals_view(site, sid, root, member, a) if site.cardinals else None
    facts = site.listed_facts[sid]
    view["facts"] = (cells.facts(facts) if table is None else table.facts(sid, root)) if facts else None
    view["chars"] = [
        Markup(f'{sentence} ({link("theorem", tid, root, text="theorem")}'
               + (f'; {site.see_lean("theorem", tid, root)}' if site.lean_href("theorem", tid, root) else "") + ")")
        for tid, sentence in site.characterisations_of(sid, root)]
    results = []
    for r in sp.results.values():
        results.append({
            "a": a + site.result_anchor(r.id),
            "name": site.result_name(r),
            "status": draft(r.status),
            "axioms": [axiom(x, root) for x in r.axioms],
            "see_lean": see_lean("result", r.key),
            "body": site.body(r.body, r.path, root, shift=3 if member else 2),
            "used_in": Markup(general.used_in(site.citations("result", r.key), sid)),
            "references": Markup(_proof_references(site, r, root)),
        })
    view["results"] = results
    view["proofs"] = cells.proofs() if table is None else table.proofs(sid, root, cells.own(table))
    uses = site.space_uses(sid)
    view["uses"] = None
    if uses["slices"] or uses["built"] or uses["examples"]:
        view["uses"] = {
            "slices": [link("slice", s, root) for s in uses["slices"]],
            "built": [link("space", b, root) for b in uses["built"]],
            "examples": [{"part": site.combine_words(x)["part"], "count": len(os), "slice": link("slice", x, root),
                          "examples": _examples(site, x, root, os)} for x, os in uses["examples"]],
        }
    view["similar"] = [Markup(f'{link("space", o, root)}: {site.difference_html(diff, root)}')
                       for o, diff in site.similar_spaces(sid)]
    view["siblings"] = bool(member and site.siblings(sid))
    view["references"] = [site.reference_html(r, root) for r in site.references(sp)]
    return view


def _legend(site: Site, general: Any, family: bool, members: int, root: str) -> Markup:
    """The legend of a table of values (the macro ``legend``), which is the same on every page of
    a kind."""
    held = site.__dict__.setdefault("_view_legends", {})
    key = (family, members == 1, root)
    out = held.get(key)
    if out is None:
        out = held[key] = Markup(general.legend(family=family, members=members))
    return out


# ----- the pages of the other records: a property, a construction, an axiom, a family

def _held(site: Site, key: Any, make: Any) -> Markup:
    """A fragment that is the same on every page that shows it (a filter box), made once."""
    held = site.__dict__.setdefault("_view_held", {})
    out = held.get(key)
    if out is None:
        out = held[key] = Markup(make())
    return out


def _references(general: Any, rec: Any) -> Markup:
    """The References section at the bottom of a page (the macro ``references``)."""
    return Markup(general.references(rec))


def _see_lean(site: Site, kind: str, rid: str, root: str, text: str = "See it in Lean") -> Markup | None:
    return site.see_lean(kind, rid, root, text) if site.lean_href(kind, rid, root) else None


def _theorem_items(site: Site, ts: Any, root: str) -> list[int]:
    """The items of a list of theorems (the macro ``theorem_item``): each theorem linked, with
    the axioms it assumes. One string for a theorem, on whichever page lists it."""
    get, add = site.view_strings.numbers.get, site.view_strings.add
    ids = []
    for t in ts:
        key = ("theorem-item", t.id, root)
        n = get(key)
        if n is None:
            axioms = ""
            if t.axioms:
                literals = ", ".join([str(site.axiom_literal_html(a, root)) for a in t.axioms])
                axioms = f' <span class="req">(assumes {literals})</span>'
            n = add(key, f'<li data-filter="{escape(site.filter_text("theorem", t.id))}">'
                         f'{site.link("theorem", t.id, root)} {site.draft_html(t.status)}{axioms}</li>\n')
        ids.append(n)
    return ids


def _theorem_groups(site: Site, ts: list, root: str, h: int) -> Pieces:
    """Theorems in groups (the macro ``theorem_groups``, without its introductions):
    implications, then those about each construction, then characterisations and general
    results, under headings of level ``h``; a long group in sections by property."""
    from .build import LIST_SECTIONS_MIN

    hx, hy = f"h{h}", f"h{h + 1}"
    ids: list = []

    def items(xs: list) -> None:
        ids.append('<ul class="theorems">')
        ids.extend(_theorem_items(site, xs, root))
        ids.append("</ul>\n")

    def section(at: str, level: str, heading: Any, count: int) -> None:
        ids.append(f'<section data-filter-group aria-labelledby="{at}">\n'
                   f'<{level} id="{at}">{heading} <span class="group-count">{count}</span></{level}>\n')

    def by_property(xs: list, prefix: str) -> None:
        if len(xs) > LIST_SECTIONS_MIN:
            for key, label, group in site.theorems_by_property_group(xs, root):
                section(f"{escape(prefix)}-{escape(key)}-{h}", hy, escape(label), len(group))
                items(group)
                ids.append("</section>\n")
        else:
            items(xs)
        ids.append("\n")

    imps = [t for t in ts if t.kind == "implication"]
    if imps:
        section(f"tg-imp-{h}", hx, "Implications", len(imps))
        if len(imps) > LIST_SECTIONS_MIN:
            for p, group in site.implications_by_conclusion(imps):
                section(f"tg-imp-{escape(p or 'none')}-{h}", hy,
                        site.link("property", p, root) if p else "Combinations that never occur", len(group))
                items(group)
                ids.append("</section>\n")
        else:
            items(imps)
        ids.append("</section>\n")
    for oid, ots in site.theorems_by_operator(ts):
        if ots:
            section(f"tg-op-{escape(oid)}-{h}", hx, f'Constructions: {site.link("operator", oid, root)}', len(ots))
            by_property(ots, f"tg-op-{oid}")
            ids.append("</section>\n")
    cts = [t for t in ts if t.kind == "characterisation"]
    if cts:
        section(f"tg-char-{h}", hx, "Characterisations", len(cts))
        items(cts)
        ids.append("</section>\n")
    gts = [t for t in ts if t.kind == "general"]
    if gts:
        section(f"tg-gen-{h}", hx, "General results", len(gts))
        by_property(gts, "tg-gen")
        ids.append("</section>\n")
    return Pieces(site.view_strings, ids)


def _column_rows(site: Site, pid: str, root: str) -> Pieces:
    """The rows of the table of a property's value on every space: each space (linked to the
    proof on its page), the value, and how it is known. What a row says of its space is the same
    in every property's table, and how a value is known is the same for many spaces."""
    table = site.view_strings
    get, add = table.numbers.get, table.add
    cells, reason, how_word = site.cell, site.reason, site.how_word
    drafts = bool(site.drafts)
    prop = table.number(("id", pid), lambda: escape(pid))
    col_space_cache = site.__dict__.get("_col_space_ids")
    if col_space_cache is None:
        col_space_cache = site._col_space_ids = {}
    space_ids = col_space_cache.get(root)
    if space_ids is None:
        space_ids = []
        for sid in site.space_order:
            key: tuple = ("column-space", sid, root)
            a = get(key)
            if a is None:
                # the start of the row; where the space's proofs are; its name, and the cell begun
                a = add(key, f'      <tr data-filter="{escape(site.filter_text("space", sid))}"><th scope="row"><a href="')
                add((key, 1), escape(root + site.href("space", sid, "p-")))
                add((key, 2), f'">{site.name("space", sid)}</a></th>\n      <td>')
            space_ids.append((sid, a, a + 1, a + 2))
        col_space_cache[root] = space_ids
    ids: list = []
    extend = ids.extend
    own_cond = site.__dict__.get("_own_conditions")
    if own_cond is None:
        own_cond = site._own_conditions = site._memo_table("own_conditions")
    reasons_1 = site.__dict__.get("_reasons_1")
    if reasons_1 is None:
        reasons_1 = site._reasons_1 = site._memo_table("reasons_1")
    own_get = own_cond.get
    r1_get = reasons_1.get
    for sid, a, a1, a2 in space_ids:
        cell = cells[(sid, pid)]
        d = cell.derivation
        val = cell.value
        how = None
        if d is not None and not d.asserted and val != "independent":
            prems = d.premises
            if len(prems) == 1:
                p0 = prems[0]
                if p0[0] == sid and own_get(d.theorem):
                    how = r1_get((d.theorem, p0[1], p0[2]))
            if how is None:
                how = reason(cell)
        if how is None:
            how = how_word(cell)
        if d is None and val != "independent" and not cell.explained:
            key = ("column-known", val, how)
            b = get(key)
            if b is None:
                b = add(key, f'{site.value_html(val)}</td>\n      <td>{site.how_text(cell, True)}\n</td>\n'
                             f'      </tr>\n')
            extend((a, a1, prop, a2, b))
        else:
            key = ("column-linked", val, how, drafts and cell.status != "lean" and not cell.explained)
            b = get(key)
            if b is None:
                b = add(key, f'{site.value_html(val)}</td>\n      <td><a href="')
                add((key, 1), f'">{site.how_text(cell, True)}</a>'
                              f'{"" if cell.explained else site.draft_html(cell.status)}\n</td>\n      </tr>\n')
            extend((a, a1, prop, a2, b, a1, prop, b + 1))
    return Pieces(table, ids)


def _fact_spaces(site: Site, pid: str, root: str, value: bool) -> Pieces | None:
    """The items of the list of the spaces whose facts give a secondary property the value: each
    linked to the proof on its page, with how a true value is known."""
    cells = site.spaces_with_fact(pid, value)
    if not cells:
        return None
    table = site.view_strings
    get, add = table.numbers.get, table.add
    reason, how_word = site.reason, site.how_word
    drafts = bool(site.drafts)
    prop = table.number(("id", pid), lambda: escape(pid))
    ids: list = []
    for cell in cells:
        sid = cell.space
        key: tuple = ("fact-space", sid, root)
        a = get(key)
        if a is None:
            a = add(key, f'<li><a href="{escape(root + site.href("space", sid, "p-"))}')
            add((key, 1), f'">{site.name("space", sid)}</a>')
        if value:
            how = reason(cell)
            if how is None:
                how = how_word(cell)
            key = ("fact-how", how, drafts and cell.status != "lean")
            b = get(key)
            if b is None:
                b = add(key, f' <span class="muted">({escape(site.how_text(cell))})</span>'
                             f'{site.draft_html(cell.status)}</li>')
        else:
            key = ("fact-end", drafts and cell.status != "lean")
            b = get(key)
            if b is None:
                b = add(key, f"{site.draft_html(cell.status)}</li>")
        ids += (a, prop, a + 1, b)
    return Pieces(table, ids)


def property_view(site: Site, rid: str, root: str) -> dict[str, Any]:
    """The view of a property's page (``property.html``)."""
    p = site.c.properties[rid]
    general = macros(site, "_macros.html", root)
    link, inline = site.link, site.renderer.inline
    view: dict[str, Any] = {
        "title_text": site.plain("property", rid),
        "name": site.name("property", rid),
        "diagrams": [{"key": d.key, "node": d.representative[rid], "label": d.label}
                     for d in site.implications.diagrams if rid in d.properties],
        "aliases": [inline(a, rid) for a in site.shown_aliases(p.name, p.aliases)],
        "see_lean": _see_lean(site, "property", rid, root),
        "body": site.body(p.body, p.path, root),
        "main": bool(p.main),
    }
    if p.main:
        from .build import EXAMPLES_MAX

        table = cell_table(site)
        examples = []
        for value in (True, False):
            if table is not None:
                sids, total = table.property_examples(rid, value, EXAMPLES_MAX)
                spaces_html = [link("space", sid, root) for sid in sids]
            else:
                xs, total = site.property_examples(rid, value)
                spaces_html = [link("space", x.space, root) for x in xs]
            examples.append({"predicate": site.predicate(rid, value, form="plural"), "total": total,
                             "spaces": spaces_html, "more": total - len(spaces_html)})
        view["examples"] = examples
    ts = site.theorems_for_property(rid)
    view["theorems"] = None
    if ts:
        view["theorems"] = {
            "count": len(ts),
            "filter": (_held(site, ("filter", "prop-theorems", root),
                             lambda: general.filter_box("prop-theorems", "theorems")) if len(ts) > 8 else None),
            "groups": _theorem_groups(site, ts, root, 3),
        }
    if p.main:
        view["filter"] = _held(site, ("filter", "col-table", root), lambda: general.filter_box("col-table", "spaces"))
        table = cell_table(site)
        view["rows"] = _column_rows(site, rid, root) if table is None else table.column(rid, root)
        view["slices"] = [link("slice", s.id, root) for s in site.slices_with_property(rid)]
    else:
        table = cell_table(site)
        if table is None:
            has, lacks = _fact_spaces(site, rid, root, True), _fact_spaces(site, rid, root, False)
        else:
            has, lacks = table.fact_spaces(rid, True, root), table.fact_spaces(rid, False, root)
        view["has"], view["lacks"] = has, lacks
        view["has_predicate"] = site.predicate(rid, True, form="plural") if has is not None else None
        view["lacks_predicate"] = site.predicate(rid, False, form="plural") if lacks is not None else None
    view["references"] = _references(general, p)
    return view


def operator_view(site: Site, rid: str, root: str) -> dict[str, Any]:
    """The view of a construction's page (``operator.html``)."""
    o = site.c.operators[rid]
    general = macros(site, "_macros.html", root)
    table = site.view_strings
    view: dict[str, Any] = {
        "title_text": site.plain("operator", rid),
        "name": site.name("operator", rid),
        "formula": site.operator_formula(rid, ["X", "Y", "Z", "W"][:o.arity] if o.arity <= 4 else []),
        "see_lean": _see_lean(site, "operator", rid, root),
        "body": site.body(o.body, o.path, root),
    }
    ts = site.theorems_of_operator(rid)
    view["sections"] = [{"key": key, "label": label, "count": len(group),
                         "theorems": Pieces(table, _theorem_items(site, group, root))}
                        for key, label, group in (site.theorems_by_property_group(ts, root) if ts else ())]
    built = []
    for b in site.spaces_built_with(rid):
        item = str(site.link("space", b, root))
        if not site.construction_restates_name(b):
            item += f": {site.construction_html(rid, site.c.spaces[b].args, root)}"
        built.append(Markup(item))
    view["built"] = built
    cited = site.citations("operator", rid)
    view["cited"] = Markup(general.citations(cited)) if cited else None
    view["references"] = _references(general, o)
    return view


def axiom_view(site: Site, rid: str, root: str) -> dict[str, Any]:
    """The view of an axiom's page (``axiom.html``)."""
    a = site.c.axioms[rid]
    general = macros(site, "_macros.html", root)
    link, name, inline, axiom = site.link, site.name, site.renderer.inline, site.axiom_literal_html
    where = f"axiom {rid}"
    view: dict[str, Any] = {
        "title_text": site.plain("axiom", rid),
        "name": name("axiom", rid),
        "abbreviation": inline(a.abbreviation, where) if a.abbreviation else None,
        "see_lean": _see_lean(site, "axiom", rid, root, "See its statement in Lean"),
        "negation": inline(a.negation, where) if a.negation else None,
        "consistency": inline(a.consistency, where),
        "body": site.body(a.body, a.path, root),
    }
    uses = site.axiom_uses(rid)
    items = [link("slice", x, root, fragment=f"conditional-{x}",
                  text=name("slice", x) + Markup(": which combinations occur assuming it")) for x in uses["slices"]]
    items += [Markup(f'Problem {link("problem", x, root)}') for x in uses["problems"]]
    items += [Markup(f'Theorem {link("theorem", x, root)}') for x in uses["theorems"]]
    items += [Markup(f'Space {link("space", x, root)}') for x in uses["spaces"]]
    items += [link("space", s, root, fragment=f"p-{p}", text=name("space", s) + Markup(": ") + name("property", p))
              for s, p in uses["values"]]
    items += [link("space", r.space, root, fragment=site.result_anchor(r.id),
                   text=name("space", r.space) + Markup(": ") + site.result_name(r)) for r in uses["results"]]
    view["uses"] = items
    view["cited"] = Markup(general.citations(uses["cited"]))
    view["show_uses"] = bool(items or uses["cited"])
    relations = [link("theorem", t, root) for t in uses["relations"]]
    for r in uses["consistency"]:
        note = f' ({inline(r.note, "consistency note")})' if r.note else ""
        relations.append(Markup(f'Jointly consistent with ZFC: {", ".join([str(axiom(x, root)) for x in r.axioms])}'
                                f'{note}'))
    view["relations"] = relations
    view["references"] = _references(general, a)
    view["consistency_references"] = ([site.reference_html(ref, root) for r in uses["consistency"]
                                       for ref in site.references(r)] if uses["consistency"] else None)
    return view


def family_view(site: Site, rid: str, root: str) -> dict[str, Any]:
    """The view of a family's page (``family.html``): the family, then a section for each of its
    members (``_space_body.html``, from :func:`space_view`)."""
    f = site.c.families[rid]
    general = macros(site, "_macros.html", root)
    link, name, inline, draft, axiom = site.link, site.name, site.renderer.inline, site.draft_html, site.axiom_literal_html
    ms = site.members(rid)
    view: dict[str, Any] = {
        "title_text": site.plain("family", rid),
        "name": name("family", rid),
        "one": len(ms) == 1,
        "aliases": [inline(a, rid) for a in site.shown_aliases(f.name, f.aliases)],
        "parameters": inline(f.parameters, f"family {rid}"),
        "see_lean": _see_lean(site, "family", rid, root),
        "body": site.body(f.body, f.path, root),
        "result_count": len(f.results),
        "value_count": len(site.family_values(rid)) if f.values else None,
    }
    results = []
    for r in f.results.values():
        results.append({
            "a": site.result_anchor(r.id),
            "name": site.result_name(r),
            "status": draft(r.status),
            "when": site.when_html(rid, r.when) if r.when else None,
            "axioms": [axiom(x, root) for x in r.axioms],
            "see_lean": _see_lean(site, "result", r.key, root),
            "body": site.body(r.body, r.path, root, shift=2),
            "used_in": Markup(general.used_in(site.family_page_citations("result", r.key, rid), rid)),
            "references": Markup(_proof_references(site, r, root)),
        })
    view["results"] = results
    view["witness_only"] = bool(site.family_witness_only(rid))
    view["legend"] = _legend(site, general, True, len(ms), root)
    view["columns"] = [{"title": site.member_title(sid), "anchor": site.anchor(sid), "label": site.member_label(sid)}
                       for sid in ms]
    rows = []
    for p, cells, differs in site.family_members_table(rid):
        css, mark = (' class="differs"', ' <span class="differs-mark">(differs)</span>') if differs else ("", "")
        rows.append(f'      <tr{css}><th scope="row">{link("property", p, root)}{mark}</th>\n')
        rows += [f'<td><a href="#{escape(site.anchor(cell.space, "p-" + p))}">{site.value_html(cell.value)}</a>'
                 f'{site.witness_only_html(cell)}</td>' for cell in cells]
        rows.append("</tr>\n")
    view["rows"] = Markup("".join(rows))
    groups = []
    if f.values:
        for heading, vs in site.family_values_grouped(rid):
            values = []
            for v in vs:
                values.append({
                    "a": site.family_value_anchor(v.id),
                    "heading": site.family_value_heading(v, root),
                    "status": draft(v.status),
                    "restated": site.restated_html(v) if site.restated_condition(v) else None,
                    "see_lean": _see_lean(site, "family-value", v.key, root),
                    "body": site.body(v.body, v.path, root, shift=3),
                    "references": Markup(_proof_references(site, v, root)),
                })
            groups.append({"heading": heading, "list": values})
    view["value_groups"] = groups
    view["members"] = [{"anchor": site.anchor(sid), "name": name("space", sid), "v": space_view(site, sid, root)}
                       for sid in ms]
    view["references"] = _references(general, f)
    return view


#: the views of the pages of records, by kind (``Site.page_specs``)
RECORD_VIEWS = {"property": property_view, "operator": operator_view, "axiom": axiom_view, "family": family_view}


# ----- the pages of the cardinal functions, the bibliography, a domain of the problem catalogue

def _cardinal_cells(site: Site, root: str) -> dict[str, tuple[int, int, dict[str, int]]]:
    """For each space, the numbers of the strings its row of a table of cardinal functions is
    made of (pages at depth ``root``): the cell that names it; the start of a link to a
    function's value on its page, which the function's key ends; and, for each function, the
    rest of the link, with the value. The tables of the functions' own pages and the table of
    them all are made of these."""
    table = site.view_strings
    held = table.held.get(("cardinal-cells", root))
    if held is None:
        held = table.held["cardinal-cells", root] = {}
        ct = site.cardinals
        cf = macros(site, "_cardinal_macros.html", root)
        get, add = table.numbers.get, table.add
        witness = ct.witness
        for sid in site.space_order:
            name = add(("cardinal-space", sid, root), f'<th scope="row">{cf.space_name(sid)}</th>\n')
            href = add(("cardinal-href", sid, root),
                       f'<td><a href="{escape(root + site.href("space", sid, "cardinal-"))}')
            results = {}
            for k, value in ct.profiles[sid].values.items():
                key = ("cardinal-result", value.label(k), (sid, k) in witness)
                n = get(key)
                if n is None:
                    n = add(key, f'">{escape(key[1])}{" <small>(example only)</small>" if key[2] else ""}</a></td>')
                results[k] = n
            held[sid] = (name, href, results)
    return held


def _cardinal_key(site: Site, k: str) -> int:
    return site.view_strings.number(("id", k), lambda: escape(k))


def cardinal_rows(site: Site, root: str) -> Pieces:
    """The rows of the table of every cardinal function on every space (``cardinals.html``): each
    space with what settles the comparisons of its functions, and each value linked to its
    justification on the space's page."""
    table = site.view_strings
    ct = site.cardinals
    cells = _cardinal_cells(site, root)
    keys = {k: _cardinal_key(site, k) for k in ct.functions}
    end = table.number(("cardinal-end",), lambda: "</tr>\n")
    ids: list = []
    for sid in site.space_order:
        name, href, results = cells[sid]
        ids.append(f'<tr data-order="{escape(ct.comparisons(sid))}">')
        ids.append(name)
        for k, n in results.items():
            ids += (href, keys.get(k) or _cardinal_key(site, k), n)
        ids.append(end)
    return Pieces(table, ids)


def cardinal_view(site: Site, key: str, root: str) -> dict[str, Any]:
    """The view of a cardinal function's page (``cardinal.html``)."""
    ct = site.cardinals
    function = ct.functions[key]
    cf = macros(site, "_cardinal_macros.html", root)
    link = site.link
    table = site.view_strings

    def proof(name: str, label: str) -> Markup:
        return Markup(cf.proof(name, label))

    def short(k: str) -> Markup:
        return Markup(cf.function_link(k, True))

    view: dict[str, Any] = {
        "key": key,
        "name": function.name,
        "symbol": function.symbol,
        "domain": link("property", function.domain, root) if function.domain else None,
        "definition": function.definition,
        "definition_lean": proof(f"{ct.namespace}{key}", "Definition in Lean") if key != "size" else None,
        "property": link("property", function.property, root),
        "orders": [],
        "conditional": [],
        "count": ct.counts[key],
    }
    if key != "size":
        view["orders"] = [
            {"left": short(edge[0]), "right": short(edge[1]),
             "guard": link("property", edge[2], root) if len(edge) == 3 else None,
             "proof": proof(f"{ct.namespace}{edge[0]}_le_{edge[1]}", "proof")}
            for edge in ct.orders if key in edge[:2]]
        view["conditional"] = [
            {"left": short(rule.left), "right": short(rule.right),
             "guards": [link("property", g, root) for g in rule.guards],
             "proof": proof(f"{ct.namespace}{rule.theorem}", "proof")}
            for rule in ct.conditional if rule.left == key]
    cells = _cardinal_cells(site, root)
    start, end = (table.number(("cardinal-row", x), lambda x=x: x) for x in ("<tr>", "</tr>\n"))
    k = _cardinal_key(site, key)
    ids: list = []
    for sid in site.space_order:
        name, href, results = cells[sid]
        ids += (start, name, href, k, results[key], end)
    view["rows"] = Pieces(table, ids)
    return view


def bibliography_view(site: Site, root: str) -> dict[str, Any]:
    """The view of the bibliography (``bibliography.html``): each entry with the places that cite
    or use it, a few on a line and more in groups."""
    usage = site.bib_usage_counts()
    entries = []
    for e in site.bibliography_entries:
        groups = site.bib_backlinks_grouped(e["id"])
        places = [{"href": x.href, "label": x.label, "locator": x.locator or None} for _, _, xs in groups for x in xs]
        few = len(places) <= 5
        k = 0
        listed = []
        for _, label, xs in groups:
            listed.append({"label": label, "count": len(xs), "list": places[k:k + len(xs)]})
            k += len(xs)
        entries.append({
            "id": e["id"],
            "filter": site.bib_filter_text(e),
            "citation": site.bib_citation(e),
            "used": bool(groups),
            "few": few,
            "places": places if few else [],
            "summary": site.bib_backlink_summary(e["id"]),
            "groups": [] if few else listed,
        })
    return {
        "total": usage["total"],
        "links_text": f"{usage['links']:,}",
        "filter": Markup(macros(site, "_macros.html", root).filter_box("bib-list", "bibliography")) if entries else None,
        "entries": entries,
    }


def problems_domain_view(site: Site, domain: str, root: str) -> dict[str, Any]:
    """The view of the page of a domain of the problem catalogue (``problems_domain.html``): its
    problems, in catalogue order, as the rows of a table."""
    from .render import notation_html

    cat = site.catalogue
    assert cat is not None
    items = cat.by_domain[domain]
    label = cat.domain_labels[domain]
    open_n = sum(1 for p in items if not p.is_solved)
    r = escape(root)
    # (most of what a row shows is one of a few words: each is escaped once)
    escaped: dict[Any, str] = {}

    def e(x: Any) -> str:
        out = escaped.get(x)
        if out is None:
            out = escaped[x] = str(escape(x))
        return out

    rows = []
    for p in items:
        pid, tier, href = escape(p.id), e(p.tier), escape(p.page_path)
        authors = p.origin_authors
        title, difficulty, logical_type, provenance, status = p.title, p.difficulty, p.logical_type, \
            p.provenance_label, p.status
        merged = ""
        if p.is_merged:
            merged = (f' <a href="{r}{escape(cat.by_id[p.survivor].page_path)}">'
                      f'<code>{escape(p.survivor)}</code></a>')
        half = f' <span class="muted">(of {escape(p.rating)})</span>' if p.is_half_solved else ""
        by = (f'<span class="op-authors"> — {escape(", ".join([str(a) for a in authors]))}</span>' if authors
              else "")
        rows.append(
            f'      <tr data-filter="{pid} | {escape(title)} | {escape(notation_text(title))} | Tier {tier} | '
            f'{e(difficulty)} | {e(logical_type)} | {e(provenance)} | '
            f'{escape(" ".join([str(a) for a in authors]))} | {escape(p.short_lean_name)}">\n'
            f'        <td class="op-cell-id"><a href="{r}{href}"><code>{pid}</code></a></td>\n'
            f'        <td><span class="op-pill op-pill-tier op-tier-{e(str(p.tier).lower())}">{tier}</span></td>\n'
            f'        <td>{e(difficulty if difficulty != "unknown" else "Unrated")}</td>\n'
            f'        <td>{"waived" if p.points_waived else escape(p.points)}{half}</td>\n'
            f'        <td><a href="{r}{href}">{notation_html(title)}</a>{by}</td>\n'
            f'        <td><span class="op-pill op-pill-type">{e(logical_type)}</span></td>\n'
            f'        <td>{e(provenance)}</td>\n'
            f'        <td><span class="op-pill op-pill-status op-status-{e(status)}">{e(p.status_label)}</span>'
            f'{merged}</td>\n'
            f'      </tr>\n')
    return {
        "slug": domain,
        "title_text": notation_text(label),
        "label": notation_html(label),
        "open_text": f"{open_n:,}",
        "open_one": open_n == 1,
        "solved": len(items) - open_n,
        "rows": Markup("".join(rows)),
    }
