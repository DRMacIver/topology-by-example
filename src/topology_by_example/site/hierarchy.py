"""A study's properties by strength: the implications between single properties, drawn as a
diagram (:mod:`.dag`), and the rest of its minimal impossible combinations, presented as the
results they are.

A minimal impossible combination "A but not B" (one property it has, one it lacks) is the
implication A ⇒ B: an arrow of the diagram. Every other one (two or more hypotheses, or some
other shape) is a result in its own right and stays in the list on the study's page.
"""

from __future__ import annotations

from dataclasses import dataclass, field
from typing import TYPE_CHECKING

from markupsafe import Markup

from .dag import EdgeInfo, Layout, NodeInfo, layout, render_svg, transitive_reduction

if TYPE_CHECKING:
    from .build import ImpossibleView, Site

_NUMBER_WORDS = {2: "two", 3: "three", 4: "four", 5: "five", 6: "six", 7: "seven", 8: "eight", 9: "nine"}


def implication_of(literals) -> tuple[str, str] | None:
    """The implication (A, B) a minimal impossible combination "A but not B" is, else None."""
    pos = [p for p, v in literals if v]
    neg = [p for p, v in literals if not v]
    if len(literals) == 2 and len(pos) == 1 and len(neg) == 1:
        return pos[0], neg[0]
    return None


@dataclass
class Implication:
    view: ImpossibleView
    source: str
    target: str
    redundant: bool  # follows from the other implications drawn (it is listed beneath, not drawn)

    @property
    def key(self) -> str:
        return self.view.key

    @property
    def chain(self) -> bool:
        return len(self.view.theorems) > 1


@dataclass
class Hierarchy:
    sid: str
    properties: list[str]
    implications: list[Implication]  # in the decision procedure's order
    results: list[ImpossibleView]  # the other minimal impossible combinations
    isolated: list[str] = field(default_factory=list)  # properties in no implication
    svg: Markup = Markup("")
    layout: Layout | None = None

    @property
    def drawn(self) -> list[Implication]:
        return [x for x in self.implications if not x.redundant]

    @property
    def redundant(self) -> list[Implication]:
        return [x for x in self.implications if x.redundant]


def statement(site: Site, literals, root: str | None = None) -> Markup:
    """A minimal impossible combination as the statement that rules it out: "Every space that is
    A and B is C" (one property lacking), else "No space is ..."."""
    pos = [(p, v) for p, v in literals if v]
    neg = [(p, v) for p, v in literals if not v]
    item = lambda p, v: site._item("property", p, v)
    if len(neg) == 1:
        concl = site.predicates([item(neg[0][0], True)], root=root)
        if not pos:
            return Markup("Every space {}").format(concl)
        return Markup("Every space that {} {}").format(site.predicates([item(p, v) for p, v in pos], root=root), concl)
    return Markup("No space {}").format(site.predicates([item(p, v) for p, v in literals], root=root))


def consequence(site: Site, literals) -> Markup:
    """"no space is Lindelöf and metrizable but not separable"."""
    return Markup("no space {}").format(site.predicates([site._item("property", p, v) for p, v in literals]))


def study_hierarchy(site: Site, sid: str, root: str) -> Hierarchy:
    s = site.c.slices[sid]
    st = site.studies[sid]
    props = list(s.properties)
    imps: list[tuple[ImpossibleView, tuple[str, str]]] = []
    results = []
    for x in st.impossible:
        e = implication_of(x.literals)
        if e is None:
            results.append(x)
        else:
            imps.append((x, e))
    # a single theorem is preferred over a chain for the same pair: put chains last for the reduction
    ordered = sorted(imps, key=lambda t: len(t[0].theorems) > 1)
    kept, _ = transitive_reduction(props, [e for _, e in ordered])
    kept_keys = set()
    remaining = list(kept)
    for x, e in ordered:
        if e in remaining:
            remaining.remove(e)
            kept_keys.add(x.key)
    implications = [Implication(x, e[0], e[1], x.key not in kept_keys) for x, e in imps]
    h = Hierarchy(sid, props, implications, results)
    used = {p for x in h.drawn for p in (x.source, x.target)}
    h.isolated = [p for p in props if p not in used]
    if not h.drawn:
        return h

    edges = []
    for x in h.drawn:
        v = x.view
        if x.chain:
            n = len(v.theorems)
            title = (f"{site.plain('property', x.source)} implies {site.plain('property', x.target)} "
                     f"(by {_NUMBER_WORDS.get(n, n)} theorems together)")
            href = f"#x-{sid}-{x.key}"
        else:
            t = v.theorems[0]
            listed = t in site.c.theorems and (v.verified or site.drafts)
            title = (site.plain("theorem", t) if t in site.c.theorems
                     else f"{site.plain('property', x.source)} implies {site.plain('property', x.target)}")
            href = root + site.href("theorem", t) if listed else f"#x-{sid}-{x.key}"
        edges.append(EdgeInfo(x.source, x.target, href, title, chain=x.chain, pending=not v.verified))
    h.layout, h.svg = draw(site, props, edges, root, f"dag-{sid}",
                           f"{site.plain('slice', sid)}: the implications between single properties")
    return h


def draw(site: Site, props: list[str], edges: list[EdgeInfo], root: str, svg_id: str,
         title: str) -> tuple[Layout, Markup]:
    """Lay out and draw the implications ``edges`` between ``props``, each node linking to its
    property's page."""
    labels = {p: site.plain("property", p) for p in props}
    nodes = {p: NodeInfo(labels[p], root + site.href("property", p) if site.listed("property", p) else None,
                         labels[p]) for p in props}
    lay = layout(props, [(e.source, e.target) for e in edges], labels)
    k = len(edges)
    where = "top" if lay.direction == "down" else "left"
    desc = (f"{len(props)} properties and {k} arrow{'s' if k != 1 else ''}, the strongest properties at the "
            f"{where}. An arrow from one property to another means that every space with the first has the "
            "second; the same implications are listed beneath the diagram.")
    return lay, Markup(render_svg(lay, nodes, edges, svg_id, title, desc))


@dataclass
class OverviewDiagram:
    """One diagram of the properties index: the implications among the properties of a group of
    columns, together with the groups that join it (``content/property-groups.yaml``, ``diagram``)."""

    key: str
    groups: list  # the column groups drawn together (ColumnGroup)
    properties: list[str]
    theorems: list[str]  # drawn, one per arrow
    isolated: list[str]
    svg: Markup = Markup("")
    layout: Layout | None = None


@dataclass
class Overview:
    """The implications between single main properties that the build lists (theorems with one
    hypothesis, no side conditions and no axioms), for the properties index: one diagram per group
    of columns (groups may join another's diagram), the implications between properties of
    different diagrams as a list, and the implications that follow from those shown."""

    properties: list[str]
    diagrams: list[OverviewDiagram]
    between: list[str]  # implications from a property of one diagram to one of another
    redundant: list[str]  # theorems that follow from those shown (or repeat a pair)

    @property
    def theorems(self) -> list[str]:
        """Every implication shown: the arrows of each diagram, then those between diagrams."""
        return [t for d in self.diagrams for t in d.theorems] + self.between

    @property
    def isolated(self) -> list[str]:
        """Properties no implication shown involves."""
        used = {p for t in self.theorems for p in self._ends[t]}
        return [p for p in self.properties if p not in used]

    _ends: dict = field(default_factory=dict)


def property_overview(site: Site, themes: list[tuple[str, list, list[str]]], root: str) -> Overview:
    """``themes``: ``(key, column groups, properties)`` for each diagram, in order."""
    props = [p for _, _, ps in themes for p in ps]
    pset = set(props)
    theme_of = {p: key for key, _, ps in themes for p in ps}
    found: list[tuple[str, tuple[str, str]]] = []
    for t in sorted(site.c.theorems.values(), key=lambda t: t.id):
        if (t.kind == "implication" and len(t.hypotheses) == 1 and t.hypotheses[0][1] and t.conclusion
                and t.conclusion[1] and not t.conditions and not t.axioms
                and t.hypotheses[0][0] in pset and t.conclusion[0] in pset and (t.status == "lean" or site.drafts)):
            found.append((t.id, (t.hypotheses[0][0], t.conclusion[0])))
    ends = dict(found)
    shown: set[str] = set()
    diagrams = []
    for key, groups, ps in themes:
        inner = [(tid, e) for tid, e in found if theme_of[e[0]] == key and theme_of[e[1]] == key]
        kept, _ = transitive_reduction(ps, [e for _, e in inner])
        remaining = list(kept)
        drawn = []
        for tid, e in inner:
            if e in remaining:
                remaining.remove(e)
                drawn.append((tid, e))
        used = {p for _, e in drawn for p in e}
        d = OverviewDiagram(key, groups, ps, [t for t, _ in drawn], [p for p in ps if p not in used])
        if drawn:
            edges = [EdgeInfo(a, b, root + site.href("theorem", t), site.plain("theorem", t)) for t, (a, b) in drawn]
            label = " and ".join(site.group_plain(g) for g in groups)
            d.layout, d.svg = draw(site, ps, edges, root, f"dag-properties-{key}",
                                   f"{label}: the implications between single properties")
        shown.update(d.theorems)
        diagrams.append(d)
    kept_all, _ = transitive_reduction(props, [e for _, e in found])
    remaining = [e for e in kept_all if theme_of[e[0]] != theme_of[e[1]]]
    between = []
    for tid, e in found:
        if e in remaining:
            remaining.remove(e)
            between.append(tid)
    shown.update(between)
    redundant = [tid for tid, _ in found if tid not in shown]
    return Overview(props, diagrams, between, redundant, ends)
