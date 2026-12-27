"""Unified glossary view: standalone concepts alongside properties, spaces, families, constructions,
cardinal functions and axioms, with topic facets and crisp one-sentence summaries."""

from __future__ import annotations

import re
import unicodedata
from dataclasses import dataclass
from typing import Any

from markupsafe import Markup

from ..content import GLOSSARY_TOPICS, GLOSSARY_TOPIC_IDS
from .implication_topics import TOPICS as IMPLICATION_TOPICS
from .render import SiteError, extract_math, plain_text, tex_to_text

#: Display order and labels for glossary entry kinds.
GLOSSARY_KINDS: tuple[tuple[str, str], ...] = (
    ("concept", "Concept"),
    ("property", "Property"),
    ("space", "Space"),
    ("family", "Family"),
    ("construction", "Construction"),
    ("cardinal", "Cardinal function"),
    ("axiom", "Axiom"),
)
GLOSSARY_KIND_LABELS: dict[str, str] = dict(GLOSSARY_KINDS)
GLOSSARY_TOPIC_LABELS: dict[str, str] = dict(GLOSSARY_TOPICS)

#: Map each implication-diagram topic key to a glossary topic slug.
_IMPLICATION_TO_GLOSSARY: dict[str, str] = {
    "separation": "separation",
    "normality": "separation",
    "collectionwise": "separation",
    "hausdorff": "separation",
    "diagonal": "separation",
    "compactness": "compactness",
    "local-compactness": "compactness",
    "compact-classes": "compactness",
    "covers": "compactness",
    "selection": "compactness",
    "selection-variants": "compactness",
    "lindelof": "countability",
    "networks": "countability",
    "sequences": "countability",
    "alpha": "countability",
    "k-spaces": "countability",
    "connectedness": "connectedness",
    "local-connectedness": "connectedness",
    "extremes": "connectedness",
    "disconnection": "connectedness",
    "clopen": "connectedness",
    "metrics": "metric-and-polish",
    "completeness": "metric-and-polish",
    "dimension": "metric-and-polish",
    "embeddings": "metric-and-polish",
    "games": "metric-and-polish",
    "order": "order-and-domain",
    "sobriety": "order-and-domain",
    "finite": "order-and-domain",
    "complexes": "algebraic-and-finite",
    "manifolds": "algebraic-and-finite",
    "homotopy": "algebraic-and-finite",
    "local-homotopy": "algebraic-and-finite",
    "homology": "algebraic-and-finite",
    "homogeneity": "symmetry-and-groups",
    "maps": "symmetry-and-groups",
    "groups": "symmetry-and-groups",
    "cardinality": "set-theory-and-cardinals",
    "special": "basics",
    "points": "basics",
}

#: Precomputed mapping: property id -> tuple of glossary topic slugs (in display order).
def _build_property_topic_map() -> dict[str, tuple[str, ...]]:
    raw: dict[str, set[str]] = {}
    for imp_key, _, pids_str in IMPLICATION_TOPICS:
        gtopic = _IMPLICATION_TO_GLOSSARY.get(imp_key, "basics")
        for pid in pids_str.split():
            raw.setdefault(pid, set()).add(gtopic)
    order = {slug: i for i, (slug, _) in enumerate(GLOSSARY_TOPICS)}
    return {pid: tuple(sorted(ts, key=order.__getitem__)) for pid, ts in raw.items()}


_PROPERTY_TOPICS: dict[str, tuple[str, ...]] = _build_property_topic_map()

#: Map each space-groups.yaml group id to glossary topic slugs.
_SPACE_GROUP_TOPICS: dict[str, tuple[str, ...]] = {
    "finite": ("algebraic-and-finite", "basics"),
    "euclidean": ("metric-and-polish", "algebraic-and-finite"),
    "metric": ("metric-and-polish",),
    "continuum-products": ("compactness", "basics"),
    "set-topologies": ("basics",),
    "point-topologies": ("basics", "separation"),
    "ordered": ("order-and-domain",),
    "planks": ("order-and-domain", "separation"),
    "long-lines": ("order-and-domain", "algebraic-and-finite"),
    "doubled-points": ("separation", "algebraic-and-finite"),
    "real-line-refinements": ("separation", "countability"),
    "plane-topologies": ("separation", "countability"),
    "coarse-real-topologies": ("separation", "basics"),
    "integers": ("basics", "order-and-domain"),
    "non-regular-hausdorff": ("separation",),
    "ultrafilters": ("countability", "set-theory-and-cardinals"),
    "compactifications": ("compactness",),
    "compact-squares": ("compactness",),
    "fans": ("countability",),
    "hedgehogs": ("metric-and-polish", "algebraic-and-finite"),
    "continua": ("connectedness",),
    "counterexamples": ("separation", "compactness"),
    "franklin-rajagopalan": ("compactness", "set-theory-and-cardinals"),
    "dispersion-and-clopens": ("connectedness",),
    "compact-hausdorff-banach": ("compactness", "symmetry-and-groups"),
    "efimov-and-fedorchuk": ("compactness", "set-theory-and-cardinals"),
    "domains-and-non-hausdorff": ("order-and-domain",),
    "polish-and-rigid": ("metric-and-polish", "symmetry-and-groups"),
    "scattered-and-dowker": ("separation", "compactness"),
    "hewitt-and-bernstein": ("connectedness", "set-theory-and-cardinals"),
    "miller-and-swingle": ("connectedness",),
    "dispersion-and-bouquets": ("connectedness",),
    "ultrafilter-trees-and-bridges": ("countability", "set-theory-and-cardinals"),
    "tail-and-order-extensions": ("order-and-domain",),
    "rigid-trees": ("symmetry-and-groups", "set-theory-and-cardinals"),
    "list-spaces-and-wedges": ("algebraic-and-finite", "order-and-domain"),
    "finite-support-and-forks": ("order-and-domain", "symmetry-and-groups"),
}

#: Map operators to glossary topic slugs.
_OPERATOR_TOPICS: dict[str, tuple[str, ...]] = {
    "one-point-compactification": ("compactness", "basics"),
    "smyth-powerdomain": ("order-and-domain",),
    "wedge": ("algebraic-and-finite", "basics"),
    "uniform-cone": ("algebraic-and-finite", "basics"),
    "pathless-cone": ("algebraic-and-finite", "basics"),
    "pointwise-function-space": ("symmetry-and-groups", "basics"),
}

_COUNTABILITY_CARDINALS = frozenset({
    "weight", "density", "cellularity", "lindelofDegree", "character",
    "piWeight", "networkWeight", "piCharacter", "pseudocharacter", "closedPseudocharacter",
    "iWeight", "diagonalDegree", "regularDiagonalDegree", "gdeltaLindelofDegree",
    "almostHereditaryLindelof", "starLindelofDegree", "weakExtent",
    "tightness", "hereditaryDensity", "hereditaryLindelof",
    "kNetworkWeight", "kLindelofDegree", "omegaLindelofDegree",
    "openSetCount", "regularOpenCount", "clopenCount",
    "compactCofinality", "compactCoveringNumber", "weakLindelofDegree", "almostLindelofDegree",
})

_MD_LINK_RE = re.compile(r"\[((?:[^\[\]]|\[[^\[\]]*\])*)\]\([^)]+\)")
_MD_EMPH_RE = re.compile(r"\*\*([^*]+)\*\*|\*([^*]+)\*")
_DISPLAY_MATH_RE = re.compile(r"\$\$.*?\$\$", re.S)
_HEADING_RE = re.compile(r"^#+\s+.*$", re.M)
_WS_RE = re.compile(r"\s+")


_TEX_CMD_RE = re.compile(r"\\([A-Za-z]+|[^A-Za-z\s])")
_EXTRA_TEX_PLAIN = {
    "dim": "dim", "iff": "iff", "implies": "⇒", "ll": "≪", "top": "⊤", "bot": "⊥",
    "uparrow": "↑", "downarrow": "↓", "Downarrow": "⇓", "Uparrow": "⇑",
    "partial": "∂", "triangle": "△", "subsetneq": "⊊", "supsetneq": "⊋",
    "sim": "~", "approx": "≈", "equiv": "≡", "perp": "⊥", "circ": "∘",
    "hookrightarrow": "↪", "xrightarrow": "→", "varprojlim": "lim", "sup": "sup",
    "inf": "inf", "max": "max", "min": "min", "ker": "ker", "lim": "lim",
    "det": "det", "deg": "deg", "exp": "exp", "log": "log", "sin": "sin", "cos": "cos",
    "gcd": "gcd", "mod": "mod", "quad": " ", "qquad": " ", "enskip": " ",
    "setminus": "∖", "land": "∧", "lor": "∨", "exists": "∃", "forall": "∀",
    "models": "⊨", "Vdash": "⊩", "vdash": "⊢", "not": "¬",
}


def _summary_plain_text(tex: str, where: str) -> str:
    """Convert a summary string (possibly containing arbitrary prose LaTeX) into clean plain text
    for glossary search indexing, without failing on prose-only LaTeX commands."""
    if "$" not in tex and "*" not in tex and "_" not in tex and "`" not in tex and "\\" not in tex:
        return " ".join(tex.split())
    try:
        return plain_text(tex, where)
    except SiteError:
        pass
    stripped, spans = extract_math(tex, where)
    if "*" in stripped or "_" in stripped:
        stripped = re.sub(r"(?<!\w)[*_]{1,2}(?=\S)(.+?)(?<=\S)[*_]{1,2}(?!\w)", r"\1", stripped)

    def _span_plain(m: re.Match[str]) -> str:
        raw = spans[int(m.group(1))][0]
        try:
            return tex_to_text(raw, where)
        except SiteError:
            s = _TEX_CMD_RE.sub(lambda cm: _EXTRA_TEX_PLAIN.get(cm.group(1), cm.group(1) if cm.group(1).isalpha() else ""), raw)
            s = s.replace("{", "").replace("}", "")
            return " ".join(s.split())

    out = re.sub(r"\x00MATH(\d+)\x00", _span_plain, stripped)
    return " ".join(out.split())


def _strip_markdown(text: str) -> str:
    """Turn a short Markdown+TeX paragraph into inline Markdown-free TeX text."""
    s = _DISPLAY_MATH_RE.sub(" ", text) if "$$" in text else text
    if "](" in s:
        while True:
            nxt = _MD_LINK_RE.sub(r"\1", s)
            if nxt == s:
                break
            s = nxt
    if "$" not in s:
        if "*" in s:
            s = _MD_EMPH_RE.sub(lambda m: m.group(1) or m.group(2), s)
        if "`" in s:
            s = s.replace("`", "")
        return " ".join(s.split())
    # Strip bold/italic outside math spans so asterisks inside TeX (like C*-algebra or X^*) survive
    parts = re.split(r"(\$[^$]+\$)", s)
    cleaned = []
    for i, part in enumerate(parts):
        if i % 2 == 1:
            cleaned.append(part)
        else:
            p = _MD_EMPH_RE.sub(lambda m: m.group(1) or m.group(2), part) if "*" in part else part
            if "`" in p:
                p = p.replace("`", "")
            cleaned.append(p)
    return " ".join("".join(cleaned).split())


_DEF_SEC_RE = re.compile(r"^##\s+(?:Definition|Statement)\s*\n+(.*?)(?:\n##\s+|\Z)", re.M | re.S)
_PARA_SPLIT_RE = re.compile(r"\n\s*\n")
_ABBREV_RE = re.compile(r"(?:\b(?:e\.g|i\.e|cf|vs|etc|Dr|Mr|Jr|No|St)|\b[A-Z])$")


def _first_sentence_tex(body: str, max_len: int = 210) -> str:
    """Extract the first prose sentence from a Markdown body (keeping inline TeX intact)."""
    if not body:
        return ""
    # Prefer the ## Definition or ## Statement section if present
    sec = body
    if "## " in body:
        m = _DEF_SEC_RE.search(body)
        if m:
            sec = m.group(1)
    # Take the first non-heading, non-list paragraph
    para = ""
    for raw in _PARA_SPLIT_RE.split(sec):
        p = raw.strip()
        if not p or p.startswith("#") or p.startswith("$$"):
            continue
        if "#" in p:
            p = _HEADING_RE.sub("", p).strip()
        if p:
            para = p
            break
    if not para:
        return ""
    flat = _strip_markdown(para)
    if not flat:
        return ""
    # Find sentence boundary outside $...$ math spans
    end = len(flat)
    if "$" not in flat:
        pos = flat.find(".")
        while pos != -1:
            if pos + 1 == end or flat[pos + 1] == " ":
                if not _ABBREV_RE.search(flat, 0, pos):
                    end = pos + 1
                    break
            pos = flat.find(".", pos + 1)
    else:
        in_math = False
        for i, ch in enumerate(flat):
            if ch == "$" and (i == 0 or flat[i - 1] != "\\"):
                in_math = not in_math
            elif not in_math and ch == "." and (i + 1 == end or flat[i + 1] == " "):
                # Avoid breaking on common abbreviations like "e.g." or "i.e." or single initials
                if _ABBREV_RE.search(flat, 0, i):
                    continue
                end = i + 1
                break
    sent = flat[:end].strip()
    if len(sent) <= max_len:
        return sent
    # Truncate cleanly outside math mode at a word boundary
    if "$" not in sent:
        last_safe = sent.rfind(" ", 0, max_len - 1)
    else:
        in_math = False
        last_safe = 0
        for i, ch in enumerate(sent):
            if i >= max_len - 1:
                break
            if ch == "$" and (i == 0 or sent[i - 1] != "\\"):
                in_math = not in_math
            elif not in_math and ch == " ":
                last_safe = i
    if last_safe > 40:
        return sent[:last_safe].rstrip(",;:") + "…"
    return sent


def alpha_bucket(plain_name: str) -> str:
    """Normalised initial letter ('A'..'Z' or '#') for alphabetical glossary indexing."""
    for ch in plain_name:
        if ch.isalpha():
            base = unicodedata.normalize("NFKD", ch)[0].upper()
            if "A" <= base <= "Z":
                return base
    return "#"


@dataclass(frozen=True)
class GlossaryItem:
    """One row of the unified glossary listing."""

    key: str  # e.g. "concept:scott-topology", "property:sober", "space:nat-top-scott"
    kind: str  # one of GLOSSARY_KINDS keys
    kind_label: str  # e.g. "Concept", "Main property", "Supporting property", "Space", ...
    name_plain: str
    name_html: Markup
    aliases: tuple[str, ...]
    topics: tuple[str, ...]
    letter: str
    href: str  # relative to site root
    summary_plain: str
    summary_html: Markup
    sub_note: str = ""  # optional short qualifier (e.g. family name, symbol, role)


def property_topics(pid: str, prop_group_map: dict[str, str]) -> tuple[str, ...]:
    if pid in _PROPERTY_TOPICS:
        return _PROPERTY_TOPICS[pid]
    # Fallback by property-group id if present
    g = prop_group_map.get(pid, "")
    if "separation" in g:
        return ("separation",)
    if "countability" in g:
        return ("countability",)
    if "compact" in g:
        return ("compactness",)
    if "category" in g or "complete" in g:
        return ("metric-and-polish",)
    if "connect" in g:
        return ("connectedness",)
    if "cardinal" in g:
        return ("set-theory-and-cardinals",)
    return ("basics",)


def build_glossary_items(site: Any) -> list[GlossaryItem]:
    """Assemble the complete unified glossary across concepts, properties, spaces, families,
    constructions, cardinal functions and axioms, sorted alphabetically by plain name."""
    c = site.c
    items: list[GlossaryItem] = []

    # Precompute space/family -> space group id
    space_group_of: dict[str, str] = {}
    family_group_of: dict[str, str] = {}
    for g in c.space_groups:
        for entry in g.entries:
            if entry in c.families:
                family_group_of[entry] = g.id
                for mid in c.members(entry):
                    space_group_of[mid] = g.id
            elif entry in c.spaces:
                space_group_of[entry] = g.id

    prop_group_of: dict[str, str] = {}
    for g in c.property_groups:
        for pid in g.properties:
            prop_group_of[pid] = g.id

    def render_summary(tex: str, where: str) -> tuple[str, Markup]:
        if not tex:
            return "", Markup("")
        return _summary_plain_text(tex, where), site.renderer.inline(tex, where)

    # 1. Standalone concepts (content/glossary/)
    for gid, rec in c.glossary.items():
        n_plain = site.plain("glossary", gid)
        n_html = site.name("glossary", gid)
        s_plain, s_html = render_summary(rec.summary, f"glossary {gid} summary")
        items.append(GlossaryItem(
            key=f"concept:{gid}",
            kind="concept",
            kind_label="Concept",
            name_plain=n_plain,
            name_html=n_html,
            aliases=tuple(plain_text(a, f"glossary {gid}") for a in rec.aliases),
            topics=rec.topics,
            letter=alpha_bucket(n_plain),
            href=site.href("glossary", gid),
            summary_plain=s_plain,
            summary_html=s_html,
        ))

    # 2. Properties (main and supporting)
    for pid, rec in c.properties.items():
        n_plain = site.plain("property", pid)
        n_html = site.name("property", pid)
        sent = _first_sentence_tex(rec.body)
        s_plain, s_html = render_summary(sent, f"property {pid} summary")
        role_label = "Main property" if rec.main else "Supporting property"
        items.append(GlossaryItem(
            key=f"property:{pid}",
            kind="property",
            kind_label=role_label,
            name_plain=n_plain,
            name_html=n_html,
            aliases=tuple(plain_text(a, f"property {pid}") for a in rec.aliases),
            topics=property_topics(pid, prop_group_of),
            letter=alpha_bucket(n_plain),
            href=site.href("property", pid),
            summary_plain=s_plain,
            summary_html=s_html,
            sub_note="main" if rec.main else "supporting",
        ))

    # 3. Families of spaces
    for fid, rec in c.families.items():
        n_plain = site.plain("family", fid)
        n_html = site.name("family", fid)
        sent = _first_sentence_tex(rec.body)
        s_plain, s_html = render_summary(sent, f"family {fid} summary")
        topics = _SPACE_GROUP_TOPICS.get(family_group_of.get(fid, ""), ("basics",))
        items.append(GlossaryItem(
            key=f"family:{fid}",
            kind="family",
            kind_label="Family of spaces",
            name_plain=n_plain,
            name_html=n_html,
            aliases=tuple(plain_text(a, f"family {fid}") for a in rec.aliases),
            topics=topics,
            letter=alpha_bucket(n_plain),
            href=site.href("family", fid),
            summary_plain=s_plain,
            summary_html=s_html,
        ))

    # 4. Spaces (both standalone and family members)
    for sid in site.space_order:
        rec = c.spaces[sid]
        n_plain = site.plain("space", sid)
        n_html = site.name("space", sid)
        sent = _first_sentence_tex(rec.body)
        s_plain, s_html = render_summary(sent, f"space {sid} summary")
        topics = _SPACE_GROUP_TOPICS.get(space_group_of.get(sid, ""), ("basics",))
        sub_note = f"in {site.plain('family', rec.family)}" if rec.family else ""
        items.append(GlossaryItem(
            key=f"space:{sid}",
            kind="space",
            kind_label="Space",
            name_plain=n_plain,
            name_html=n_html,
            aliases=tuple(plain_text(a, f"space {sid}") for a in rec.aliases),
            topics=topics,
            letter=alpha_bucket(n_plain),
            href=site.href("space", sid),
            summary_plain=s_plain,
            summary_html=s_html,
            sub_note=sub_note,
        ))

    # 5. Constructions (operators)
    for oid, rec in c.operators.items():
        n_plain = site.plain("operator", oid)
        n_html = site.name("operator", oid)
        sent = _first_sentence_tex(rec.body)
        s_plain, s_html = render_summary(sent, f"operator {oid} summary")
        topics = _OPERATOR_TOPICS.get(oid, ("basics",))
        items.append(GlossaryItem(
            key=f"construction:{oid}",
            kind="construction",
            kind_label="Construction",
            name_plain=n_plain,
            name_html=n_html,
            aliases=(),
            topics=topics,
            letter=alpha_bucket(n_plain),
            href=site.href("operator", oid),
            summary_plain=s_plain,
            summary_html=s_html,
        ))

    # 6. Cardinal functions (when loaded)
    if site.cardinals is not None:
        for key, fn in site.cardinals.functions.items():
            topics = ("set-theory-and-cardinals", "countability") if key in _COUNTABILITY_CARDINALS else ("set-theory-and-cardinals",)
            items.append(GlossaryItem(
                key=f"cardinal:{key}",
                kind="cardinal",
                kind_label="Cardinal function",
                name_plain=fn.name,
                name_html=Markup(fn.name),
                aliases=(fn.symbol,),
                topics=topics,
                letter=alpha_bucket(fn.name),
                href=f"cardinals/{key}.html",
                summary_plain=fn.definition,
                summary_html=Markup(fn.definition),
                sub_note=fn.symbol,
            ))

    # 7. Axioms beyond ZFC
    for aid, rec in c.axioms.items():
        n_plain = site.plain("axiom", aid)
        n_html = site.name("axiom", aid)
        sent = _first_sentence_tex(rec.body)
        s_plain, s_html = render_summary(sent, f"axiom {aid} summary")
        aliases = (plain_text(rec.abbreviation, f"axiom {aid}"),) if rec.abbreviation else ()
        items.append(GlossaryItem(
            key=f"axiom:{aid}",
            kind="axiom",
            kind_label="Axiom",
            name_plain=n_plain,
            name_html=n_html,
            aliases=aliases,
            topics=("set-theory-and-cardinals",),
            letter=alpha_bucket(n_plain),
            href=site.href("axiom", aid),
            summary_plain=s_plain,
            summary_html=s_html,
            sub_note=plain_text(rec.abbreviation, f"axiom {aid}") if rec.abbreviation else "",
        ))

    # Validate every topic slug is in GLOSSARY_TOPIC_IDS and sort alphabetically
    for item in items:
        for t in item.topics:
            assert t in GLOSSARY_TOPIC_IDS, (item.key, t)

    items.sort(key=lambda x: (x.letter == "#", x.name_plain.casefold(), x.kind, x.key))
    return items


def glossary_client_data(items: list[GlossaryItem]) -> dict[str, Any]:
    """Compact payload for ``static/glossary-index.js`` (``window.TBX_GLOSSARY``)."""
    entries = []
    for x in items:
        row: dict[str, Any] = {
            "k": x.kind,
            "kl": x.kind_label,
            "n": x.name_plain,
            "l": x.letter,
            "h": x.href,
            "t": list(x.topics),
        }
        nh = str(x.name_html)
        if nh != x.name_plain:
            row["nh"] = nh
        if x.aliases:
            row["a"] = list(x.aliases)
        if x.summary_plain:
            row["s"] = x.summary_plain
            sh = str(x.summary_html)
            if sh != x.summary_plain:
                row["sh"] = sh
        if x.sub_note:
            row["sub"] = x.sub_note
        entries.append(row)
    return {
        "kinds": [[k, label] for k, label in GLOSSARY_KINDS],
        "topics": [[slug, label] for slug, label in GLOSSARY_TOPICS],
        "entries": entries,
    }
