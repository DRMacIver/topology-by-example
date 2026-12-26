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

from .dag import EdgeInfo, Layout, NodeInfo, Style, layout, render_svg, transitive_reduction
from .implication_topics import TOPICS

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
    equivalent: bool = False  # one direction of an equivalence within a single box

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
        return [x for x in self.implications if not x.redundant and not x.equivalent]

    @property
    def equivalences(self) -> list[Implication]:
        return [x for x in self.implications if x.equivalent]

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
    outgoing = {p: set() for p in props}
    for _, (a, b) in ordered:
        outgoing[a].add(b)
    rep = _representatives(outgoing)
    classes = list(dict.fromkeys(rep.values()))
    pairs = [(rep[a], rep[b]) for _, (a, b) in ordered if rep[a] != rep[b]]
    kept, _ = transitive_reduction(classes, pairs)
    remaining = set(kept)
    by_key = {}
    for x, (a, b) in ordered:
        pair = rep[a], rep[b]
        equivalent = rep[a] == rep[b]
        by_key[x.key] = Implication(x, a, b, not equivalent and pair not in remaining, equivalent)
        remaining.discard(pair)
    implications = [by_key[x.key] for x, _ in imps]
    h = Hierarchy(sid, props, implications, results)
    used = {p for x in implications for p in (x.source, x.target)}
    h.isolated = [p for p in props if p not in used]
    if not implications:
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
        edges.append(EdgeInfo(rep[x.source], rep[x.target], href, title, chain=x.chain, pending=not v.verified))
    h.layout, h.svg = draw(site, rep, edges, root, f"dag-{sid}",
                           f"{site.plain('slice', sid)}: the implications between single properties")
    return h


def draw(site: Site, rep: dict[str, str], edges: list[EdgeInfo], root: str, svg_id: str,
         title: str) -> tuple[Layout, Markup]:
    """Draw one box per equivalence class, with a link for each property."""
    groups = {r: [] for r in rep.values()}
    for p, r in rep.items():
        name = site.plain("property", p)
        href = root + site.href("property", p) if site.listed("property", p) else None
        groups[r].append(NodeInfo(name, href, name))
    nodes = {}
    for r, group in groups.items():
        if len(group) == 1:
            nodes[r] = group[0]
        else:
            label = "\n⇔ ".join(x.label for x in group)
            nodes[r] = NodeInfo(label, None, label.replace("\n", " "), tuple(group))
    lay = layout(list(nodes), [(e.source, e.target) for e in edges], {n: v.label for n, v in nodes.items()})
    k = len(edges)
    where = "top" if lay.direction == "down" else "left"
    desc = (f"{len(rep)} properties and {k} arrow{'s' if k != 1 else ''}, the strongest properties at the "
            f"{where}. An arrow from one property to another means that every space with the first has the "
            "second; the same implications are listed beneath the diagram.")
    return lay, Markup(render_svg(lay, nodes, edges, svg_id, title, desc))


@dataclass
class OverviewDiagram:
    """A topic in the order on equivalence classes of properties."""

    key: str
    label: str
    properties: list[str]
    representative: dict[str, str]
    theorems: list[str]
    other: list[str]
    outside: list[str]
    svg: Markup


@dataclass
class Overview:
    diagrams: list[OverviewDiagram]
    isolated: list[str]


def _reachable(start: str, neighbours: dict[str, set[str]]) -> set[str]:
    seen = {start}
    stack = [start]
    while stack:
        new = neighbours[stack.pop()] - seen
        seen.update(new)
        stack.extend(new)
    return seen


def _representatives(outgoing: dict[str, set[str]]) -> dict[str, str]:
    """Mutual implication gives one class, including cycles of length greater than two."""
    reach = {p: _reachable(p, outgoing) for p in outgoing}
    return {p: min(q for q in reach[p] if p in reach[q]) for p in outgoing}


def property_overview(site: Site, root: str) -> Overview:
    """Contract mutually implying properties before reducing the order, including
    supporting properties and implications across study boundaries."""
    names = {p: site.plain("property", p) for p in site.c.properties}
    props = sorted(names, key=lambda p: (names[p].casefold(), p))
    arrows = {}
    outgoing = {p: set() for p in props}
    neighbours = {p: set() for p in props}
    for tid, t in sorted(site.c.theorems.items()):
        if t.kind != "implication" or not t.unconditional or not t.zfc or t.status != "lean":
            continue
        pair = implication_of(t.forbidden())
        if pair is None:
            continue
        a, b = pair
        arrows[tid] = pair
        outgoing[a].add(b)
        neighbours[a].add(b)
        neighbours[b].add(a)

    rep = _representatives(outgoing)
    # Reduce once, before selecting topics. An arrow omitted because its proof
    # goes through another topic must not reappear as a cover in this one.
    classes = list(dict.fromkeys(rep.values()))
    pairs = {tid: (rep[a], rep[b]) for tid, (a, b) in arrows.items()}
    reduced, _ = transitive_reduction(classes, [e for e in pairs.values() if e[0] != e[1]])
    remaining = set(reduced)
    covers = {}
    for tid, pair in pairs.items():
        if pair in remaining:
            covers[tid] = pair
            remaining.remove(pair)

    diagrams = []
    shown = set()

    def add_topic(key: str, label: str, selection: set[str]) -> None:
        drawn = [tid for tid, (a, b) in covers.items() if a in selection and b in selection]
        used = {p for tid in drawn for p in covers[tid]}
        used.update(a for a, b in pairs.values() if a == b and a in selection)
        if not used:
            return
        ps = [p for p in props if rep[p] in used]
        members = {p: rep[p] for p in ps}
        nodes = list(dict.fromkeys(members.values()))
        labels = {n: " ⇔ ".join(names[p] for p in ps if rep[p] == n) for n in nodes}
        other = [tid for tid, (a, b) in pairs.items() if a in used and b in used and tid not in covers]
        outside = [tid for tid, (a, b) in pairs.items() if (a in used) != (b in used)]
        edges = [EdgeInfo(*covers[t], root + site.href("theorem", t), site.plain("theorem", t)) for t in drawn]
        info = {n: NodeInfo(labels[n], root + site.href("property", n), labels[n]) for n in nodes}
        lay = layout(nodes, [covers[t] for t in drawn], labels, Style(budget_down=560), direction="down")
        svg = render_svg(lay, info, edges, f"dag-properties-{key}", label,
                         "Arrows point down from stronger to weaker properties. The proofs are linked below.")
        diagrams.append(OverviewDiagram(key, label, ps, members, drawn, other, outside, Markup(svg)))
        shown.update(ps)

    for key, label, selection in TOPICS:
        add_topic(key, label, {rep[p] for p in selection.split() if p in rep})

    # New properties and synthetic catalogues need no editorial configuration.
    for p in props:
        if p not in shown and neighbours[p]:
            adjacent = {b if a == rep[p] else a for a, b in covers.values() if rep[p] in (a, b)}
            add_topic("around-" + p, names[p], adjacent | {rep[p]})
    return Overview(diagrams, [p for p in props if not neighbours[p]])
