"""Build the static site from the canonical layer.

Every page is generated from ``content/`` and the package's computed views of it (derived rows
with derivations, the grid with what the sources say, the slice algorithm's answer for every
row, the status roll-up); templates hold only presentation and the project's description of its
own method. The build fails on any content validation problem, any link in a body that does not
resolve, any reference to an unknown record, any math that does not render, any undefined
template variable, and (after writing) any internal link or anchor that does not resolve.
"""

from __future__ import annotations

import collections
import contextlib
from concurrent.futures import Future, ThreadPoolExecutor
import dataclasses
import functools
import itertools
import json
import math
import os
import posixpath
import re
import select
import shutil
import signal
import sys
import threading
import time
import unicodedata
import warnings
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Callable, Iterable, Iterator
from urllib.parse import urlsplit

from jinja2 import BytecodeCache, Environment, PackageLoader, StrictUndefined, TemplateError, select_autoescape
from jinja2.compiler import CodeGenerator
from jinja2.runtime import Context
from markupsafe import Markup, escape

from .. import REPO_ROOT, SOURCES_DIR, _query
from ..journal import JournalPaper, discover_journal_papers
from ..content import space_requirements
from ..content import (
    BOOKS,
    CONTENT_DIR,
    Cell,
    Content,
    Expr,
    Forms,
    GLOSSARY_TOPICS,
    HOME_FILE,
    RESULTS_DIR,
    Theorem,
    all_facts,
    established_conditions,
    evaluate,
    grid,
    grid_totals,
    hypothesis_text,
    induced_clauses,
    inherited_values,
    load_content,
    member_order_key,
    space_row,
    theorem_bits,
    validate_content,
)
from ..slices import (ImpossibleCombination, Independent, Open, Refuted, SolutionExpression, Unresolved, Witness, check_slice,
                      clause_theorems, conditional_results, except_rows, impossible_combinations, row_str,
                      study_clause)
from ..content_references import ReferenceContext, RenderedReference, record_references
from ..open_problems import (
    ACCESSIBLE_WEIGHTS,
    DIFFICULTY_DESCRIPTIONS,
    TIER_DESCRIPTIONS,
    TIER_POINTS,
    problem_points,
    OpenProblemEntry,
    OpenProblemsCatalogue,
    SolutionRecord,
    describe_history_and_significance,
    extract_lean_declaration_source,
    format_agent_prompt,
    load_open_problems_catalogue,
    SIDE_LABELS,
)
from ..problem_links import consequences, link_proofs, negate, read_links
from . import check as _check
from .check import PageScan, check_output, native_page, scan_text
from .glossary import (
    GLOSSARY_KINDS,
    GLOSSARY_TOPIC_LABELS,
    GlossaryItem,
    build_glossary_items,
    glossary_client_data,
)
from .hierarchy import consequence as hierarchy_consequence
from .hierarchy import statement as hierarchy_statement
from .hierarchy import property_overview, study_hierarchy
from . import native, views
from .lean_pages import _FAST_ERR_KWS, _FAST_WORD_KWS, FAST_OPS, _decl_from_native
from .lean_pages import (COMPACT_PREFIX, LIBRARY, ROLES, Decl, Module, compact_module,
                         fragment, highlight, is_content_check_module, load_library, write_certificate_sources)
from .publish import (Exclusions, RowClass, classify_row, expr_leaves, lean_only, listed_spaces, publishable,
                      witness_awaiting, witness_verified)
from .render import (EXCLUDED, Renderer, SiteError, accept_formulas, math_html, notation_html, notation_text,
                     plain_text, valid_formulas)
from ..yaml_load import safe_load_yaml

class _LazyDeclMap(collections.abc.Mapping):
    """Mapping from full Lean declaration name to ``(Module, Decl)`` backed by ``_query.LeanLibrary``.

    Avoids materializing ~200,000 Python ``Decl`` objects during site builds: containment and
    ``(page, anchor)`` lookups stay in Rust, and individual ``Decl`` instances are constructed
    and cached only when requested.
    """

    __slots__ = ("_lib", "_modules", "_released", "_cache")

    def __init__(self, lib, modules: list[Module], *, release_nondef_proofs: bool) -> None:
        self._lib = lib
        self._modules = modules
        self._released = release_nondef_proofs
        self._cache: dict[str, tuple[Module, Decl]] = {}

    def __contains__(self, key: object) -> bool:
        if not isinstance(key, str):
            return False
        return key in self._cache or self._lib.contains_decl(key)

    def __getitem__(self, key: str) -> tuple[Module, Decl]:
        hit = self._cache.get(key)
        if hit is not None:
            return hit
        loc = self._lib.lookup_decl(key)
        if loc is None:
            raise KeyError(key)
        mod_idx, item_idx = loc
        mod = self._modules[mod_idx]
        released = self._released and not mod.certificate_mode
        raw = self._lib.decl_at(mod_idx, item_idx, released)
        res = (mod, _decl_from_native(raw, released))
        self._cache[key] = res
        return res

    def get(self, key: str, default=None):
        hit = self._cache.get(key)
        if hit is not None:
            return hit
        loc = self._lib.lookup_decl(key)
        if loc is None:
            return default
        mod_idx, item_idx = loc
        mod = self._modules[mod_idx]
        released = self._released and not mod.certificate_mode
        raw = self._lib.decl_at(mod_idx, item_idx, released)
        res = (mod, _decl_from_native(raw, released))
        self._cache[key] = res
        return res

    def lookup_page_anchor(self, key: str) -> tuple[str, str] | None:
        hit = self._cache.get(key)
        if hit is not None:
            return hit[0].page, hit[1].anchor
        loc = self._lib.lookup_anchor(key)
        if loc is None:
            return None
        mod_idx, anchor = loc
        return self._modules[mod_idx].page, anchor

    def lookup_page_anchors_batch(self, keys: Iterable[str]) -> dict[str, tuple[str, str]]:
        if hasattr(self._lib, "lookup_anchors_dict"):
            return self._lib.lookup_anchors_dict(list(keys), [m.page for m in self._modules])
        out: dict[str, tuple[str, str]] = {}
        for k in keys:
            hit = self.lookup_page_anchor(k)
            if hit is not None:
                out[k] = hit
        return out

    def decl_hrefs(self) -> dict[str, str]:
        return self._lib.decl_hrefs([m.page for m in self._modules])

    def decl_tails(self) -> frozenset[str] | None:
        if hasattr(self._lib, "decl_tails"):
            return self._lib.decl_tails()
        return None

    def __len__(self) -> int:
        return self._lib.decl_count()

    def __iter__(self) -> Iterator[str]:
        return iter(self._lib.decl_names())

    def non_tbe_names(self) -> list[str]:
        return self._lib.non_tbe_decl_names()

    def __reduce__(self):
        out: dict[str, tuple[Module, Decl]] = {}
        for m in self._modules:
            for d in m.decls:
                if d.name:
                    out.setdefault(d.name, (m, d))
        return (dict, (out,))


#: Highlight Lean code with the Rust port of :func:`.lean_pages.highlight`'s fast path (the Python
#: one is kept as its reference: ``tests/test_native_site.py`` compares the two).
NATIVE_HIGHLIGHT = True

#: Whether the Rust renderer renders the Lean module pages (:mod:`.native`), which
#: ``tests/test_site_data.py`` compares with the pages Jinja renders. Read when the site is made.
NATIVE_LEAN_PAGES = True
#: whether the pages whose templates read only a view (``native.VIEW_TEMPLATES``) are rendered by
#: the Rust renderer
NATIVE_VIEW_PAGES = hasattr(_query, "PageRenderer")
#: render open-problem catalogue pages natively in Rust (`tbe_site::catalogue`)
NATIVE_CATALOGUE_PAGES = NATIVE_VIEW_PAGES and hasattr(_query, "CataloguePages")
#: render theorem pages natively in Rust (`tbe_site::theorem`)
NATIVE_THEOREM_PAGES = NATIVE_VIEW_PAGES and hasattr(_query, "TheoremPages")
#: render standalone space pages natively in Rust (`tbe_site::space`)
NATIVE_SPACE_PAGES = NATIVE_VIEW_PAGES and hasattr(_query, "SpacePages")
#: render property pages natively in Rust (`tbe_site::property`)
NATIVE_PROPERTY_PAGES = NATIVE_VIEW_PAGES and hasattr(_query, "PropertyPages")
#: render family pages natively in Rust (`tbe_site::family`)
NATIVE_FAMILY_PAGES = NATIVE_VIEW_PAGES and hasattr(_query, "FamilyPages")
#: whether the Rust renderer also renders the templates that read the builder itself, asking it
#: what Jinja would ask (``native.live_html``): then Jinja renders no page of a build (but those
#: of ``native.JINJA_TEMPLATES``, where the Lean module pages are not the native renderer's)
NATIVE_LIVE_PAGES = NATIVE_VIEW_PAGES and hasattr(_query.PageRenderer, "render_live")

#: whether a build in one process hands each page it renders to a thread of the extension that
#: writes and scans it (``_query.PageSink``) while the next is rendered
PAGE_SINK = hasattr(_query, "PageSink")

#: how many pages rendered from views a build in one process hands to the native renderer at once
VIEW_BATCH = 256

MARKER = ".tbx-site"  # marks an output directory as ours, so a rebuild may clear it
PIBASE_SITE = "https://topology.pi-base.org"
MATHLIB_REPO = "https://github.com/leanprover-community/mathlib4"

#: MathJax 4.1.3 and its default font (mathjax-newcm 4.1.3), vendored in ``static/vendor/`` (see
#: LICENSING.md) and copied into the site, so that a page loads nothing from another host and works
#: offline and from ``file://``. A relative ``src`` is relative to the site root and must be this
#: vendored layout: MathJax finds its own components (TeX extensions, the speech worker and its
#: English maps, assistive MathML) next to the script, and is told that the font lives in the
#: sibling ``mathjax-newcm-font/`` directory.
MATHJAX_VENDORED = "static/vendor/mathjax/tex-chtml.js"
MATHJAX_VENDORED_FONT_PATH = "[mathjax]/../mathjax-newcm-font"

#: The same release on jsDelivr, with its Subresource Integrity hash (sha256 of the file as published
#: on npm, which the vendored copy matches); MathJax then fetches its font from the CDN too.
MATHJAX_CDN_SRC = "https://cdn.jsdelivr.net/npm/mathjax@4.1.3/tex-chtml.js"
MATHJAX_CDN_INTEGRITY = "sha256-bs0Ulwpz/Ki7EV+NaWeu+BgTXe4AkTOQYcQa2iMAcrY="
MATHJAX_CDN = (MATHJAX_CDN_SRC, MATHJAX_CDN_INTEGRITY)

#: MathJax configuration: only elements of class "math" are typeset (the body carries the
#: ignore class), with \(...\) and \[...\] as the only delimiters.
_MATHJAX_TEX = ("tex: {inlineMath: [['\\\\(', '\\\\)']], displayMath: [['\\\\[', '\\\\]']], "
                "processEscapes: false, processEnvironments: false}")
_MATHJAX_OPTIONS = "ignoreHtmlClass: 'tex-ignore', processHtmlClass: 'math'"
#: For the vendored copy: the font path, and, for a page opened from ``file://`` (where the browser
#: refuses MathJax's speech web worker), hidden MathML for screen readers instead of speech.
_MATHJAX_VENDORED_EXTRA = ("menuOptions: {settings: {enrich: location.protocol !== 'file:', "
                           "assistiveMml: location.protocol === 'file:'}}")


def mathjax_config(vendored: bool) -> str:
    """The inline script that configures MathJax before it loads."""
    if not vendored:
        return f"window.MathJax = {{{_MATHJAX_TEX}, options: {{{_MATHJAX_OPTIONS}}}}};"
    return (f"window.MathJax = {{{_MATHJAX_TEX}, options: {{{_MATHJAX_OPTIONS}, {_MATHJAX_VENDORED_EXTRA}}}, "
            f"output: {{fontPath: '{MATHJAX_VENDORED_FONT_PATH}'}}}};")


def _is_url(src: str) -> bool:
    return bool(urlsplit(src).scheme) or src.startswith("/")


_HAS_MATH = re.compile(r'class=\\?"math[ \\"]')


def _has_math(html: str) -> bool:
    """Whether :data:`_HAS_MATH` matches (by plain searches, which are much faster on a large page)."""
    for prefix in ('class="math', 'class=\\"math'):
        i = html.find(prefix)
        while i >= 0:
            i += len(prefix)
            if html[i:i + 1] in (" ", "\\", '"'):
                return True
            i = html.find(prefix, i)
    return False


#: Display notation for operators in witness expressions: an infix symbol by operator id (as the
#: prose writes them: $X \sqcup Y$, $X \times Y$). An operator without one is written as
#: ``Name(arg, ...)``.
INFIX = {"sum": "⊔", "product": "×"}
TEX_INFIX = {"sum": r"\sqcup", "product": r"\times"}
#: Operators whose nested applications are written without brackets ($X \sqcup Y \sqcup Z$).
ASSOCIATIVE = frozenset({"sum", "product"})
#: What one argument of an operator that combines a study's basic examples is called ("a summand
#: of the example for ..."), by operator id.
PART_NOUN = {"sum": "summand", "product": "factor"}

#: The two non-verified states a reader can meet (rare; work in progress only).
OPEN_MARK, EXPECTED_MARK = "?", "◌"

#: The "decide a combination" control embeds the package's answer for every combination (looked up
#: in the browser) for studies of at most this many properties; for larger ones it embeds the
#: study's minimal impossible combinations and basic examples, and the browser runs the same
#: decision procedure (``static/site.js``, ``decideCombination``; tested against ``decide`` on every
#: combination of every real study). 2^8 = 256 compact answers are a few kilobytes; 2^11 = 2048
#: would be tens of kilobytes on every page that shows the study.
DECIDE_LOOKUP_MAX = 8

KIND_DIRS = {"property": "properties", "space": "spaces", "theorem": "theorems",
             "operator": "operators", "axiom": "axioms", "slice": "slices", "problem": "problems",
             "family": "families", "glossary": "glossary"}
#: where each kind's pages are in the built site (named as the reader meets them: a slice is a
#: "monograph", an operator a "construction"); ``KIND_DIRS`` are the directories of content/
OUT_DIRS = {**KIND_DIRS, "operator": "constructions", "slice": "monographs"}

#: the table of the listed content that holds each kind of record
_RECORD_TABLES = {"property": "properties", "space": "spaces", "theorem": "theorems", "operator": "operators",
                  "axiom": "axioms", "slice": "slices", "problem": "open_problems", "family": "families",
                  "glossary": "glossary"}


def _memo(method):
    """Remember a :class:`Site` method's results by its arguments, for one that depends on nothing
    but them and the finished model (the pages ask the same names, links and phrases hundreds of
    thousands of times). An error is raised again by each call; unhashable arguments are not
    remembered. Each rendering process has its own memory (it is not pickled)."""
    name = method.__name__

    @functools.wraps(method)
    def remembered(self, *args, **kwargs):
        key = (args, tuple(kwargs.items())) if kwargs else args
        try:
            cache = self.__dict__["_memos"][name]
        except KeyError:
            cache = self.__dict__.setdefault("_memos", {}).setdefault(name, {})
        try:
            return cache[key]
        except KeyError:
            out = cache[key] = method(self, *args, **kwargs)
            return out
        except TypeError:  # an unhashable argument
            return method(self, *args, **kwargs)

    return remembered


#: The sidebar: groups of destinations, in order. Each destination is (page, label, kind whose
#: count is shown or None); the pages of a kind's directory count as that destination's section.
NAV_GROUPS = (
    ("Catalogue", (("glossary/index.html", "Glossary", "glossary"),
                   ("spaces/index.html", "Spaces", "space"), ("properties/index.html", "Properties", "property"),
                   ("cardinals/index.html", "Cardinal functions", None),
                   ("theorems/index.html", "Theorems", "theorem"),
                   ("constructions/index.html", "Constructions", "operator"))),
    ("Explore", (("grid.html", "The grid", None), ("implications/index.html", "Implications", None),
                 ("find.html", "Find & query", None),
                 ("query-guide/index.html", "Query handbook", None))),
    ("Progress", (("problems/bounds.html", "Bounds", "bounds"),
                  ("problems/leaderboard.html", "Leaderboard", "leaderboard"),
                  ("problems/index.html", "Open problems", "problem"),
                  ("problems/resolved/index.html", "Resolved log", "resolved"),
                  ("problems/faq.html", "Agent FAQ", "faq"))),
    ("Research", (("journal/index.html", "Journal", "journal"),
                  ("monographs/index.html", "Monographs", "slice"),
                  ("axioms/index.html", "Axioms beyond ZFC", "axiom"), ("lean/index.html", "The Lean library", None))),
    ("About", (("about.html", "About this site", None), ("bibliography.html", "Bibliography", "bibliography"),
               ("errata.html", "Errata", None))),
)
#: the generated index page of each kind that has one, the target of a body link to
#: ``<kind directory>/index.md`` (e.g. ``problems/index.md``, the open-problems index)
KIND_INDEX_PAGES = {k: page for _, items in NAV_GROUPS for page, _, k in items
                    if k in OUT_DIRS and page == f"{OUT_DIRS[k]}/index.html"}

@dataclass(frozen=True)
class ColumnGroup:
    """A group of the grid's columns (and of the properties index): the properties of a study
    (``kind`` "study", ``id`` its slice id), a named group of ``content/property-groups.yaml`` for
    main properties no study lists ("group"), or the rest ("other")."""

    kind: str
    id: str | None = None
    name: str | None = None

    def __bool__(self) -> bool:  # the "other" group is falsy, as ``None`` was
        return self.kind != "other"

    @property
    def anchor(self) -> str:
        return {"study": f"pg-{self.id}", "group": f"pg-group-{self.id}"}.get(self.kind, "pg-other")


@dataclass(frozen=True)
class RowGroup:
    """A group of the grid's rows and of the spaces index: a named group of
    ``content/space-groups.yaml``, or the spaces in none of them (``id`` "other")."""

    id: str
    name: str


#: The cell classes of the grid page (one letter each) and the words screen readers get for them.
GRID_CLASS = {"true": "t", "false": "f", "independent": "i", "unknown": "u"}
GRID_WORD = {"true": "true", "false": "false", "independent": "independent of ZFC", "unknown": "currently unknown"}
#: Default columns checked on the dynamic grid page (when present in the content's main properties),
#: and additional core properties pre-populated in the starter selector list.
GRID_DEFAULT_CHECKED = ("t2", "regular", "normal", "compact", "connected", "metrizable")
GRID_STARTER_EXTRA = ("first-countable", "second-countable", "separable", "lindelof", "path-connected", "paracompact")
#: Degenerate spaces penalized in the "coolest representative" ranking when a richer space realizes
#: the exact same combination of properties.
GRID_TRIVIAL_SPACES = {"empty-space": -45.0, "one-point-space": -38.0}
#: Space groups that contain iconic/curated examples vs decent standard groups (used by the
#: coolness ranking when content/space-groups.yaml is present).
GRID_ICONIC_GROUPS = frozenset({
    "euclidean", "continua", "real-line-refinements", "plane-topologies", "long-lines",
    "planks", "ultrafilters", "ordered", "non-regular-hausdorff", "compact-squares",
    "fans", "hedgehogs", "counterexamples", "franklin-rajagopalan", "dispersion-and-clopens",
})
GRID_DECENT_GROUPS = frozenset({
    "metric", "continuum-products", "point-topologies", "doubled-points",
    "coarse-real-topologies", "integers", "compactifications", "set-topologies", "finite",
})
_GRID_VAL_RANK = {"true": 0, "independent": 1, "false": 2, "unknown": 3}
_SPACE_LINK_RE = re.compile(r"spaces/([a-z0-9-]+)/")

#: how many "spaces most like this one" a space page lists, and the most properties they may differ in
SIMILAR_MAX, SIMILAR_MAX_DIFF = 6, 3
#: Binary operators applied to one space twice, in words: the product of X with itself is "the square
#: of X" (its noun, "square", links to the operator's page as the operator's own noun would).
SQUARE_OPERATORS = {"product": "the square of {arg1}"}
#: a listing group longer than this is shown in sections: the spaces alphabetically, the
#: implications by the property of their conclusion
LIST_SECTIONS_MIN = 40
#: how many example spaces a property page names for each value before "and N more"
EXAMPLES_MAX = 6
#: how many entries each page of the verified resolutions log displays
RESOLVED_LOG_PAGE_SIZE = 50


@dataclass
class SiteConfig:
    """Build options.

    ``source_base_url``: where links to repository files (Lean sources) point. ``None`` (the
    default) gives relative links from the output directory to the files in this checkout;
    otherwise a URL prefix such as ``https://github.com/<owner>/<repo>/blob/<rev>``, to which
    the repository-relative path is appended (and ``#L<line>`` for a declaration).
    ``featured_slice``: show only this slice on the front page (default: every published one, in
    :meth:`Site.study_order`).
    ``mathjax``: where MathJax comes from, as ``(src, integrity)``: by default the vendored copy
    (a path relative to the site root, no integrity); ``MATHJAX_CDN`` loads it from jsDelivr with
    SRI. Pages with mathematics load it; others do not.
    ``drafts``: include material not yet verified in Lean, labelled as such, with a banner on
    every page (local review only; never for publishing). The default publishing build lists only
    Lean-verified results (see :mod:`.publish`).
    ``strict``: fail if any row or grid cell is not verified (expected or open).
    ``lean_dir``: the Lean project whose library ``TopologyByExample`` is presented as reading
    pages, linked from every result by "See it in Lean"; ``"auto"`` (the default) means the
    repository's ``lean/`` when building the repository's own ``content/``, and none otherwise
    (e.g. for a synthetic fixture). With a library, every Lean declaration the content names must
    be found in it (or, for Mathlib's, be stated in the generated content check).
    """

    source_base_url: str | None = None
    featured_slice: str | None = None
    title: str = "Topology by Example"
    mathjax: tuple[str, str | None] = (MATHJAX_VENDORED, None)
    drafts: bool = False
    strict: bool = False
    lean_dir: Path | str | None = "auto"
    #: present every Lean module in full; by default a large generated module (the content and
    #: study checks) gets a compact page: the statements the site links to, an index of its
    #: declarations and its exact source (:meth:`Site._compact_lean_modules`)
    full_lean_pages: bool = False
    #: studies with at most this many properties embed every answer of the decide control; larger
    #: ones compute it in the browser (set to -1 to compute it everywhere, e.g. to test that mode)
    decide_lookup_max: int = DECIDE_LOOKUP_MAX
    #: optional directory of compiled monograph PDFs (<id>.pdf) to publish under ``monographs/``
    monographs_dir: Path | str | None = None
    #: directory holding monograph source metadata (``monographs/*/monograph.yaml`` and ``wip/*/``);
    #: ``"auto"`` uses ``repo_root / "monographs"`` when ``monographs_dir`` is set
    monographs_source_dir: Path | str | None = "auto"
    #: directory holding journal articles (``journal/<NNNNN>-<slug>/paper.yaml``);
    #: ``"auto"`` uses ``repo_root / "journal"`` for the repository's own ``content/``
    journal_dir: Path | str | None = "auto"
    #: path to the formalized open-problems catalogue JSON (``"auto"`` loads
    #: ``notes/open-problems-survey/catalogue.json`` for the repository's own ``content/``)
    open_problems_catalogue: Path | str | None = "auto"
    #: path to the verified open-problems credit ledger YAML (``"auto"`` loads
    #: ``data/open-problems/solutions`` when the catalogue is enabled)
    open_problems_solutions: Path | str | None = "auto"
    #: entries per page on the paginated verified resolutions log
    resolved_log_page_size: int = RESOLVED_LOG_PAGE_SIZE


@dataclass(frozen=True)
class MonographEntry:
    """Metadata and output paths for a published or work-in-progress monograph."""

    id: str
    series: str
    status: str  # "series", "companion", or "wip"
    volume: int | None
    title: str
    subtitle: str
    version: str
    date: str
    slice: str | None
    summary: str
    pdf_src: Path | None
    pdf_href: str | None
    page_href: str | None
    source_dir: Path | None = None

    @property
    def href(self) -> str | None:
        return self.page_href or self.pdf_href

    @property
    def short_title(self) -> str:
        if self.status == "series" and self.volume is not None:
            return f"Volume {self.volume}: {self.title}"
        if self.status == "companion":
            return self.title
        return f"WIP: {self.title}"

    @property
    def full_title(self) -> str:
        if self.status == "series" and self.volume is not None:
            return f"{self.series} {self.volume}: {self.title}"
        if self.status == "companion":
            return self.title
        return f"{self.series} WIP: {self.title}"


@dataclass
class Sources:
    """What the sources say, for the cells and the cross-references (all optional)."""

    refs: Any = None  # content.References
    books: dict | None = None  # content.book_claims()
    book_sources: dict = field(default_factory=dict)  # book layer id -> sources.Source
    bibliography: list[dict] = field(default_factory=list)
    pinned_notes: dict[str, str] = field(default_factory=dict)  # "space/property" -> note
    pinned_differences: list[dict] = field(default_factory=list)  # content--sources/differences.yaml
    pibase_disagreements: list[dict] = field(default_factory=list)  # steen-seebach--pi-base/disagreements.yaml
    pibase_snapshot: dict = field(default_factory=dict)
    mathlib_snapshot: dict = field(default_factory=dict)
    ref_ctx: ReferenceContext = field(default_factory=ReferenceContext)


def load_sources() -> Sources:
    from ..content import book_claims, load_references
    from ..content_references import load_reference_context
    from ..slices import load_pinned
    from ..sources import load_source

    from ..compare_pibase import DISAGREEMENTS_FILE
    from ..compare_pibase import load_pinned as load_pibase_disagreements
    from ..crosswalk import STEEN_SEEBACH_PIBASE

    bib = safe_load_yaml((SOURCES_DIR / "index.yaml").read_text(encoding="utf-8")) or []
    book_sources = {b: load_source(SOURCES_DIR / b) for b in BOOKS}
    refs = load_references(book_sources=book_sources, index=bib)
    pinned = load_pinned()
    notes = {d["subject"]: d.get("note", "") for d in pinned if d.get("source") == "grid"}
    pbs = SOURCES_DIR / "pi-base" / "snapshot.yaml"
    mls = REPO_ROOT / "data" / "crosswalks" / "steen-seebach--mathlib" / "snapshot.yaml"
    return Sources(
        refs=refs,
        books=book_claims(book_sources=book_sources),
        book_sources=book_sources,
        bibliography=bib,
        pinned_notes=notes,
        pinned_differences=pinned,
        pibase_disagreements=load_pibase_disagreements(STEEN_SEEBACH_PIBASE / DISAGREEMENTS_FILE),
        pibase_snapshot=safe_load_yaml(pbs.read_text(encoding="utf-8")) if pbs.is_file() else {},
        mathlib_snapshot=safe_load_yaml(mls.read_text(encoding="utf-8")) if mls.is_file() else {},
        ref_ctx=load_reference_context(),
    )


# ---------------------------------------------------------------------------
# The site model


#: The groups of a "where it is cited" list, in page order: proofs and results on space pages,
#: proofs of theorems, then any other page (studies, problems, constructions, axioms, properties).
CITATION_GROUPS = ("space", "theorem", "other")


@dataclass(frozen=True, slots=True)
class Citation:
    """A place on the site whose prose links to a record: ``href`` (from the site root, with the
    anchor of the proof or result where there is one) and the reader-facing ``label``."""

    group: str  # one of CITATION_GROUPS
    href: str
    label: Markup
    #: for a place on a space's page: the space, and the label used on that same page
    space: str | None = None
    local: Markup | None = None


#: Categories for bibliography backlinks, in display order, with (singular, plural) labels.
BIB_GROUPS: tuple[tuple[str, str, str], ...] = (
    ("space", "space", "Spaces & families"),
    ("property", "property", "Properties"),
    ("theorem", "theorem", "Theorems"),
    ("operator", "construction", "Constructions"),
    ("axiom", "axiom", "Axioms beyond ZFC"),
    ("slice", "monograph", "Monographs"),
    ("problem", "open problem", "Open problems"),
    ("site", "site page", "Site pages"),
)


@dataclass(frozen=True)
class BibBacklink:
    """One place on the site that cites or uses a bibliography entry."""

    group: str
    href: str
    label: Markup
    locator: str = ""


#: how many derived rows of expressions (examples of studies) a site keeps at a time
EXPRESSION_ROWS_KEPT = 256


@dataclass
class RowView:
    row: str
    values: list[bool]
    kind: str  # witness / refuted / independent / expected / open
    direction: str | None = None  # for expected: witness / refuted / independent
    theorem: str | None = None
    expression: Expr | None = None
    requires: tuple[str, ...] = ()
    refutation_axioms: tuple[str, ...] = ()
    forbidden: frozenset[int] = frozenset()  # for a refuted row: the columns the theorem forbids
    awaiting: list[tuple[str, str]] = field(default_factory=list)  # expected: (kind, id) not yet in Lean

    entry: int | None = None  # for a refuted (or expected impossible) row: its impossible combination

    @property
    def verified(self) -> bool:
        return self.kind in ("witness", "refuted", "independent")


@dataclass
class ImpossibleView:
    """A minimal impossible combination of a study, as the pages show it."""

    entry: ImpossibleCombination
    verified: bool  # every theorem of its justification is Lean-verified
    awaiting: list[tuple[str, str]]  # ("theorem", id) not yet in Lean
    rows: list[RowView] = field(default_factory=list)  # the combinations it is the first to rule out

    @property
    def key(self) -> str:
        return self.entry.key

    @property
    def literals(self) -> tuple[tuple[str, bool], ...]:
        return self.entry.literals

    @property
    def theorems(self) -> tuple[str, ...]:
        return self.entry.theorems


@dataclass
class OccurringView:
    """A combination that occurs, with the example shown for it: a basic example's own space for
    its combination, otherwise the decision procedure's combination of basic examples (their
    disjoint sum, or their product in a study whose ``combine`` is ``product``)."""

    rv: RowView
    expression: Expr
    basic: bool
    kind: str  # witness / expected
    awaiting: list[tuple[str, str]] = field(default_factory=list)
    #: the theorems used at the example's operator nodes (one tuple shared by the examples that use
    #: the same theorems)
    used_theorems: tuple[str, ...] = ()

    @property
    def summands(self) -> int:
        return len(_expr_leaves_list(self.expression))


@dataclass
class OpenView:
    """Combinations whose status is open: those an open problem asks about (its combination, which
    may be partial, and the open combinations of the study that contain it), or a single one."""

    key: str
    literals: tuple[tuple[str, bool], ...]
    problem: str | None
    rows: list[RowView] = field(default_factory=list)


@dataclass
class Conditional:
    """What is known about an open combination beyond ZFC."""

    witness: Expr | None = None
    witness_requires: tuple[str, ...] = ()
    witness_kind: str | None = None  # witness / expected
    refutation: str | None = None  # clause key: a theorem id, or a chain's ids joined by "--"
    refutation_axioms: tuple[str, ...] = ()
    refutation_kind: str | None = None  # refuted / expected
    #: the witness comes from the study's conditional spaces under an axiom of an open problem
    #: (not from the basic examples' own requirements), so its axioms are ``witness_requires``
    extended: bool = False
    proof_key: str | None = None  # sparse study/id of its generated conjunction check

    def __bool__(self) -> bool:
        return self.witness is not None or self.refutation is not None


@dataclass
class StudyView:
    """Everything a page shows about a study, computed once."""

    sid: str
    n: int
    total: int
    impossible: list[ImpossibleView]
    conditional: list[ImpossibleView]  # implications needing axioms (for independent and open combinations)
    basic: list[OccurringView]
    sums: list[OccurringView]
    independent: list[RowView]
    open: list[OpenView]
    conditionals: dict[str, Conditional]  # row -> what is known beyond ZFC (open rows only)
    sparse_conditionals: dict[str, list[Conditional]] = field(default_factory=dict)

    @property
    def occurring(self) -> list[OccurringView]:
        return self.basic + self.sums

    def sum_groups(self) -> list[tuple[int, list[OccurringView]]]:
        out: dict[int, list[OccurringView]] = {}
        for o in self.sums:
            out.setdefault(o.summands, []).append(o)
        return sorted(out.items())


@contextlib.contextmanager
def _no_collection() -> Iterator[None]:
    """Without the cyclic garbage collector, for a computation that makes millions of objects it
    keeps (the model's rows): every collection in between walks them all again, which was a
    quarter of the time of computing the model. What becomes garbage meanwhile is freed by
    reference counting, or by the collector afterwards."""
    import gc

    was = gc.isenabled()
    gc.disable()
    try:
        yield
    finally:
        if was:
            gc.enable()


class _CompiledTemplates(BytecodeCache):
    """The compiled templates, kept for the life of the process: every :class:`Site` has its own
    environment (its globals name the site), and without this each one would parse and compile
    every template it uses again, which is most of the time of a small build. A template whose
    source has changed is compiled again (the bucket's checksum is of the source)."""

    def __init__(self) -> None:
        self.codes: dict[str, tuple[str, object]] = {}

    def load_bytecode(self, bucket) -> None:
        known = self.codes.get(bucket.key)
        if known is not None and known[0] == bucket.checksum:
            bucket.code = known[1]

    def dump_bytecode(self, bucket) -> None:
        self.codes[bucket.key] = (bucket.checksum, bucket.code)


_COMPILED = _CompiledTemplates()


class _Templates(CodeGenerator):
    """Jinja's code generator, writing a value under autoescaping through the environment's
    ``escape_out`` (:func:`_query.escape_out`: the same text as ``markupsafe.escape`` gives, not
    wrapped in a new ``Markup``) where it has one. A page writes a few thousand values."""

    def _output_child_pre(self, node, frame, finalize) -> None:
        if frame.eval_ctx.autoescape and not frame.eval_ctx.volatile and _ESCAPE_OUT is not None:
            self.write("environment.escape_out(")
            if finalize.src is not None:
                self.write(finalize.src)
        else:
            super()._output_child_pre(node, frame, finalize)


_ESCAPE_OUT = getattr(_query, "escape_out", None)

#: the functions of the bound methods a template has called that take no context, evaluation
#: context or environment from Jinja (:class:`_Calls`)
_PLAIN_METHODS: set = set()


class _Calls(Context):
    """Jinja's template context, calling a plain bound method (every ``site.…(…)`` of a template)
    directly: ``Context.call`` asks of each call anew whether the callable wants the context,
    which is a good part of a page with thousands of calls."""

    def call(__self, __obj, *args, **kwargs):  # noqa: N805 (Jinja's signature)
        if type(__obj) is _MethodType:
            function = __obj.__func__
            if function in _PLAIN_METHODS:
                if kwargs:
                    kwargs.pop("_block_vars", None)
                    kwargs.pop("_loop_vars", None)
                try:
                    return __obj(*args, **kwargs)
                except StopIteration:
                    return __self.environment.undefined(
                        "value was undefined because a callable raised a StopIteration exception")
            if not hasattr(function, "jinja_pass_arg"):
                _PLAIN_METHODS.add(function)
        return Context.call(__self, __obj, *args, **kwargs)


_MethodType = type(_COMPILED.load_bytecode)


#: the Rust kernel's closure of the facts under the premises of derivations
#: (:meth:`Site._compute_facts`, whose loop is the reference), if the extension has it
_FACT_CLOSURE = getattr(_query, "fact_closure", None)
_COMPUTE_FACTS = getattr(_query, "compute_facts", None)
#: ``Renderer.content_links`` of many bodies at once (``tbe_kernels::mdlinks``), which leaves to
#: it the bodies it does not read as that does; None: each body is read by it (the reference)
_CONTENT_LINKS = getattr(_query, "content_links", None)
_CONTENT_CITATION_KEYS = getattr(_query, "content_citation_keys", None)
#: the threads that read the links of the bodies (:meth:`Site._body_links`)
LINK_THREADS = 4


class Site:
    """The site model. ``full`` is the whole content; ``c`` is what the site lists: in a
    publishing build, the Lean-verified part (:func:`.publish.lean_only`, restricted to listed
    spaces); with ``drafts``, everything."""

    def __init__(self, c: Content, out_dir: Path, config: SiteConfig, sources: Sources,
                 repo_root: Path = REPO_ROOT, *, aside: bool = False, validated: bool = False):
        #: compute independent parts of the model in forked processes (:func:`_aside`)
        self._aside = aside
        #: the caller validates ``c`` as it is (``validate_content``, before or meanwhile) and
        #: fails if it has problems: what that checks is not checked again here
        self._validated = validated
        #: everything in content/ (for resolving links to items a build leaves out)
        self.all = c
        self.drafts = config.drafts
        #: what this build starts from: everything with drafts; otherwise without the slices in
        #: progress (``publish.publishable``)
        self.full = c if config.drafts else publishable(c)
        if self.full is not c:
            self.full.share_derived_caches(c)
        self.out = out_dir.resolve()
        self.config = config
        self.monographs: list[MonographEntry] = []
        self.series_monographs: list[MonographEntry] = []
        self.companion_monographs: list[MonographEntry] = []
        self.wip_monographs: list[MonographEntry] = []
        self.monograph_by_slice: dict[str, MonographEntry] = {}
        self.monograph_by_id: dict[str, MonographEntry] = {}
        self.standalone_monographs: list[MonographEntry] = []
        self.journal_papers: list[JournalPaper] = []
        j_dir_cfg = config.journal_dir
        if j_dir_cfg == "auto":
            candidate_j = repo_root.resolve() / "journal"
            j_dir = candidate_j if (c.root.resolve() == CONTENT_DIR.resolve() and candidate_j.is_dir()) else None
        else:
            j_dir = Path(j_dir_cfg).resolve() if j_dir_cfg is not None else None
            if j_dir is not None and not j_dir.is_dir():
                raise SiteError(f"journal directory not found: {j_dir_cfg}")
        if j_dir is not None:
            self.journal_papers = discover_journal_papers(j_dir, require_pdfs=False)
        pdf_dir: Path | None = None
        if config.monographs_dir is not None:
            pdf_dir = Path(config.monographs_dir).resolve()
            if not pdf_dir.is_dir():
                raise SiteError(f"monographs PDF directory not found: {config.monographs_dir}")
        src_dir_cfg = config.monographs_source_dir
        if src_dir_cfg == "auto":
            candidate_src = repo_root.resolve() / "monographs"
            use_auto = (pdf_dir is not None) or (c.root.resolve() == CONTENT_DIR.resolve())
            src_dir = candidate_src if (use_auto and candidate_src.is_dir()) else None
        else:
            src_dir = Path(src_dir_cfg).resolve() if src_dir_cfg is not None else None
            if src_dir is not None and not src_dir.is_dir():
                raise SiteError(f"monographs source directory not found: {src_dir_cfg}")
        if pdf_dir is not None and src_dir is None:
            raise SiteError(f"monographs source directory not found: {src_dir_cfg}")
        if src_dir is not None:
            manifests = (
                sorted(src_dir.glob("*/monograph.yaml"))
                + sorted((src_dir / "companions").glob("*/monograph.yaml"))
                + sorted((src_dir / "wip").glob("*/monograph.yaml"))
            )
            entries: list[MonographEntry] = []
            for yml in manifests:
                meta = safe_load_yaml(yml.read_text(encoding="utf-8"))
                mid = str(meta["id"])
                pdf_src: Path | None = None
                pdf_href: str | None = None
                if pdf_dir is not None:
                    pdf_src = pdf_dir / f"{mid}.pdf"
                    if not pdf_src.is_file():
                        raise SiteError(f"compiled monograph PDF not found for {mid}: {pdf_src}")
                    pdf_href = f"monographs/{mid}.pdf"
                sl_id = str(meta["slice"]) if meta.get("slice") else None
                page_href = f"monographs/{mid}.html"
                entries.append(MonographEntry(
                    id=mid,
                    series=str(meta.get("series", "Topology by Example")),
                    status=str(meta.get("status", "series")),
                    volume=int(meta["volume"]) if meta.get("volume") is not None else None,
                    title=str(meta["title"]),
                    subtitle=str(meta.get("subtitle", "")),
                    version=str(meta["version"]),
                    date=str(meta["date"]),
                    slice=sl_id,
                    summary=str(meta.get("summary", "")).strip(),
                    pdf_src=pdf_src,
                    pdf_href=pdf_href,
                    page_href=page_href,
                    source_dir=yml.parent,
                ))
            entries.sort(key=lambda e: (0 if e.status == "series" else 1 if e.status == "companion" else 2,
                                        e.volume or 9999, e.id))
            self.monographs = entries
            self.series_monographs = [e for e in entries if e.status == "series"]
            self.companion_monographs = [e for e in entries if e.status == "companion"]
            self.wip_monographs = [e for e in entries if e.status not in ("series", "companion")]
            for e in entries:
                self.monograph_by_id[e.id] = e
                if e.slice and e.slice in self.full.slices:
                    self.monograph_by_slice[e.slice] = e
                else:
                    self.standalone_monographs.append(e)
            if self.monograph_by_slice:
                # Archived non-monograph slices stay in content/slices/ and Lean, but only
                # monograph-backed slices are published on the site.
                unrestricted = self.full
                self.full = dataclasses.replace(
                    self.full,
                    slices={sid: sl for sid, sl in self.full.slices.items() if sid in self.monograph_by_slice},
                )
                self.full.share_derived_caches(unrestricted)
        self.src = sources
        self.repo_root = repo_root.resolve()
        lean_dir = config.lean_dir
        if lean_dir == "auto":
            lean_dir = self.repo_root / "lean" if c.root.resolve() == CONTENT_DIR.resolve() else None
        self.lean_dir = Path(lean_dir).resolve() if lean_dir is not None else None
        cat_cfg = config.open_problems_catalogue
        if cat_cfg == "auto":
            cat_path = (self.repo_root / "notes" / "open-problems-survey" / "catalogue.json"
                        if c.root.resolve() == CONTENT_DIR.resolve() else None)
            if cat_path is not None and not cat_path.is_file():
                cat_path = None
        else:
            cat_path = Path(cat_cfg).resolve() if cat_cfg is not None else None
        sol_cfg = config.open_problems_solutions
        if sol_cfg == "auto":
            if cat_path is None:
                sol_path = None
            else:
                sol_path = self.repo_root / "data" / "open-problems" / "solutions"
        else:
            sol_path = Path(sol_cfg).resolve() if sol_cfg is not None else None
        self.catalogue: OpenProblemsCatalogue | None = None

        def catalogue() -> None:
            self.catalogue = (
                load_open_problems_catalogue(cat_path, sol_path, self.repo_root)
                if cat_path is not None else None
            )
            from ..scoring import (
                DEFAULT_BOUNTIES_REL,
                DEFAULT_CATALOGUE_BOUNTIES_REL,
                DEFAULT_ROW_AWARDS_REL,
                DEFAULT_SNAPSHOTS_REL,
                load_bounties,
                load_bounds_history,
                load_catalogue_bounties,
                load_row_awards,
                resolve_all_bounties,
                row_credits,
            )
            if self.catalogue is not None:
                self.bounds_history = load_bounds_history(self.repo_root / DEFAULT_SNAPSHOTS_REL)
                standalone_b = load_bounties(self.repo_root / DEFAULT_BOUNTIES_REL)
                b_since, cat_b = load_catalogue_bounties(self.repo_root / DEFAULT_CATALOGUE_BOUNTIES_REL)
                self.bounties = resolve_all_bounties(
                    self.catalogue, standalone_b, cat_b, bounty_since=b_since
                )
                self.row_awards = list(row_credits(load_row_awards(self.repo_root / DEFAULT_ROW_AWARDS_REL)))
            else:
                self.bounds_history = []
                self.bounties = []
                self.row_awards = []

        self.mathlib_decls = {}
        if sources.refs is not None and sources.refs.mathlib_crosswalk is not None:
            from ..content import mathlib_declarations

            self.mathlib_decls = mathlib_declarations(sources.refs.mathlib_crosswalk)
        self._init_rendering()
        #: the pages rendered so far, by path, each with its scan for the site check. A page's HTML
        #: is written as it is rendered (to ``_staging``) and not kept: the real site's pages are
        #: gigabytes as Python strings.
        self.scans: dict[str, PageScan] = {}
        self._staging: Path | None = None
        self._scan_resources = False
        self._data_written = False
        self.exclusions = Exclusions()

        def lean() -> None:
            # (the catalogue of open problems and its bounties too: the model's other processes
            # read neither, nor does what this one does before they are started).
            # Run _load_lean (whose parse_lean_files releases the GIL in Rust) concurrently with
            # catalogue() + scoring on the main thread, joining before lean() returns so no thread
            # survives past _compute().
            if self.lean_dir is not None and cat_path is not None:
                lean_err: list[BaseException] = []

                def _run_lean() -> None:
                    try:
                        self._load_lean()
                    except BaseException as exc:  # noqa: BLE001
                        lean_err.append(exc)

                t = threading.Thread(target=_run_lean, name="load-lean")
                t.start()
                try:
                    catalogue()
                finally:
                    t.join()
                if lean_err:
                    raise lean_err[0]
            else:
                catalogue()
                self._load_lean()
            self.answer_paths = {}
            self.answer_proofs = {}
            if self.catalogue and cat_cfg == 'auto' and self.lean_dir:
                from ..problem_links import MODULE as _LINKS_MODULE
                names = {p.id: p.lean_name for p in self.catalogue.problems}
                link_decls = (
                    d
                    for m in self.lean_modules
                    if m.name == _LINKS_MODULE or m.name.startswith(_LINKS_MODULE + ".")
                    for d in m.decls
                )
                report = read_links(names, link_decls)
                records = {p.id: p.solution.resolution for p in self.catalogue.problems
                           if p.solution is not None}
                self.answer_proofs = link_proofs(report)
                for hub in consequences(report, records)['hubs']:
                    self.answer_paths[hub['id']] = hub['if_proved']
                    self.answer_paths[negate(hub['id'])] = hub['if_disproved']

        # (the model's other processes do not read the library: it is loaded while they work)
        with _no_collection():  # (for a caller that builds a Site itself)
            self._compute(lean)
        self._compute_citations()
        self._resolve_lean_links()
        if not config.full_lean_pages:
            self._compact_lean_modules()
        self._adopt_conditional_proofs()
        # Only a module's own page shows its proofs: each is read again when that page renders
        # (the native renderer keeps them, for it renders the module pages here).
        if NATIVE_LEAN_PAGES and self.lean_modules:
            if all("_native_lib" in m.__dict__ and not m.compact and not m.certificate_mode for m in self.lean_modules):
                self._native_lean_proofs = True
            else:
                self._native_lean_proofs = native.lean_proofs(self)
        for m in self.lean_modules:
            m.release_proofs()

    def _init_rendering(self) -> None:
        """The body renderer (not pickled: :meth:`__getstate__`); :attr:`env` is built lazily."""
        self.renderer = Renderer(
            self.all.root, self.repo_root, self.content_url, self.source_url,
            symlink_free_root=getattr(self.all, "_symlink_free_root", None),
        )
        self.__dict__.pop("env", None)

    @functools.cached_property
    def env(self) -> Environment:
        env = Environment(
            loader=PackageLoader("topology_by_example.site", "templates"),
            autoescape=select_autoescape(["html"]),
            undefined=StrictUndefined,
            trim_blocks=True,
            lstrip_blocks=True,
            auto_reload=False,  # (a build reads each template once: no check of its file per page)
            bytecode_cache=_COMPILED,
        )
        env.context_class = _Calls
        if _ESCAPE_OUT is not None:
            env.code_generator_class = _Templates
            env.escape_out = _ESCAPE_OUT
        env.globals.update(site=self, Markup=Markup, OPEN_MARK=OPEN_MARK, EXPECTED_MARK=EXPECTED_MARK,
                           LIST_SECTIONS_MIN=LIST_SECTIONS_MIN)
        env.filters["json_script"] = json_script
        env.filters["words"] = lambda k: _NUMBER_WORDS.get(k, str(k))
        # the open-problems catalogue's informal notation (``X_i``, ``2^{aleph_0}``): render.notation_html
        env.filters["notation"] = notation_html
        # what an open-problem award establishes ("consistent_not" → "Negation consistent with ZFC")
        env.filters["side_label"] = lambda side: SIDE_LABELS.get(side, side)
        env.filters["notation_text"] = notation_text
        return env

    def _memo_table(self, name: str) -> dict:
        """The table ``name`` of what this process remembers of the finished model (as
        :func:`_memo`'s: not pickled)."""
        try:
            return self.__dict__["_memos"][name]
        except KeyError:
            return self.__dict__.setdefault("_memos", {}).setdefault(name, {})

    @property
    def _cell_reasons(self) -> dict:
        return self._memo_table("cell_reason")

    @property
    def _reasons(self) -> dict:
        return self._memo_table("reason")

    def __getstate__(self) -> dict:
        """For a page-rendering worker started without ``fork``: everything but the renderer and the
        template environment, which :meth:`__setstate__` makes afresh."""
        state = dict(self.__dict__)
        for k in ("renderer", "env", "_theorem_uses_index", "_theorem_witnessed_index",
                  "_theorem_uses_subset", "_theorem_witnessed_subset",
                  "_theorem_impossible_index", "_example_table", "_space_examples_index", "_axiom_derived_values",
                  "_expr_text_cache", "_lean_lookup_cache", "_lean_lookup_pa_cache", "_lean_lookup_ml_cache", "_lean_prefix_cache", "_lean_all_tails", "_lean_tail_info", "_lean_resolvers", "_witnessed_li_cache",
                  "_native_lean_proofs", "_native_highlighter", "_cleanup", "_view_renderer", "_live", "_memos", "_lean_decl_hrefs",
                  "_view_strings", "_view_strings_sent", "_view_macros", "_view_legends", "_view_held", "_cell_table",
                  "_proofs_aside", "_conditional_proofs", "_links_aside", "_links_thread",
                  "_cell_reason_dict", "_own_conditions", "_reasons_1", "_no_conditions", "_col_space_ids"):
            state.pop(k, None)
        return state

    def __setstate__(self, state: dict) -> None:
        self.__dict__.update(state)
        self._init_rendering()

    # ----- computed views

    #: what :meth:`_compute_studies` sets
    _STUDY_STATE = ("rows", "studies", "_theorem_sets", "_results", "_sparse_status")

    def _compute_studies(self, slice_ids: list[str] | None = None) -> None:
        """Decide every study's combinations and make their views. Needs the listed content
        (``self.c``) but not the grid, and nothing else needs the rows it derives (those of every
        example), so :meth:`_compute` may run it in another process."""
        full, c, ex = self.full, self.c, self.exclusions
        self.rows: dict[str, list[RowView]] = {}
        self.studies: dict[str, StudyView] = {}
        self._theorem_sets: dict[tuple[str, ...], tuple[str, ...]] = {}
        self._results: dict[str, dict[int, Any]] = {}
        self._sparse_status: dict[str, dict] = {}
        all_digest = all_laws = None  # input_digest(self.all) and its laws, for every sparse study
        pub_recon_cat = full_recon_cat = None
        target_ids = sorted(full.slices) if slice_ids is None else slice_ids
        sparse_slices = [full.slices[sid] for sid in target_ids if full.slices[sid].sparse is not None]
        shared_sparse_checked: dict | None = None
        if len(sparse_slices) >= 2:
            from ..sparse_studies import (input_digest, laws_of, prefetch_projections,
                                          prefetch_recipes, solution_ids)
            if not self._validated:
                all_digest = input_digest(self.all)
                try:
                    all_laws = laws_of(self.all, all_digest)
                except (ValueError, IndexError, KeyError, TypeError):
                    all_laws = None
                if all_laws is not None:
                    prefetch_projections(self.all, sparse_slices, all_laws)
            batch_recipes = []
            for s in sparse_slices:
                for w in s.sparse.witnesses.values():
                    if not solution_ids(w["recipe"]):
                        batch_recipes.append((w["recipe"], ()))
                for entry in s.sparse.conditional_recipes:
                    batch_recipes.append((entry.recipe, entry.axioms))
            shared_sparse_checked = prefetch_recipes(full, batch_recipes)
        for sid in target_ids:
            s = full.slices[sid]
            sparse_refutations = None
            solutions = None
            if s.sparse is not None:
                from ..reconstruction import catalogue_rows
                from ..sparse_studies import (check_sparse, conditional_refutations, input_digest,
                                              laws_of, proof_problems, solution_catalogue, sparse_status)
                if self._validated:
                    # (validate_content makes this check of each sparse study of the content)
                    bad = []
                else:
                    if all_digest is None:
                        all_digest = input_digest(self.all)
                        try:
                            all_laws = laws_of(self.all, all_digest)
                        except (ValueError, IndexError, KeyError, TypeError):
                            all_laws = None  # each study then says what is wrong with them
                    bad = proof_problems(self.all, s, self.lean_dir, all_digest, all_laws)
                if bad:
                    raise SiteError(f"sparse study {sid}: " + "; ".join(bad))
                if pub_recon_cat is None:
                    pub_recon_cat = catalogue_rows(self.pub)
                solutions = solution_catalogue(self.pub, s.sparse.witnesses.values(), base_catalogue=pub_recon_cat)
                if self.pub is full or self._pub_matches_full:
                    full_solutions = solutions
                else:
                    if full_recon_cat is None:
                        full_recon_cat = catalogue_rows(full)
                    full_solutions = solution_catalogue(full, s.sparse.witnesses.values(), base_catalogue=full_recon_cat)
                report = check_sparse(
                    full,
                    s,
                    lean_dir=self.lean_dir,
                    prechecked_problems=bad,
                    catalogue=full_solutions,
                    prefetched=shared_sparse_checked,
                )
                if s.lean is None and not s.sparse.manifest.get("external_sat"):
                    ex.rows_expected.append((sid, "coverage", "refuted", "sparse coverage and classification"))
                for problem in report.problems:
                    ex.rows_expected.append((sid, "certificate", "verification", problem))
                sparse_refutations = conditional_refutations(full, s)
                self._sparse_status[sid] = sparse_status(full, s, report, refutations=sparse_refutations)
            else:
                report = check_slice(full, s)
            self._results[sid] = report.results
            imp = [self._impossible_view(e) for e in self.impossible_entries(full, s)]
            bits = self._impossible_bits(s, imp)
            # When pub matches full with all spaces listed and check_sparse reported no problems,
            # every unconditional sparse witness of s was already revalidated against the exact same
            # verified material in check_sparse above.
            verified_sparse = (
                s.sparse is not None
                and self._pub_matches_full
                and not report.problems
                and (s.lean is not None or bool(s.sparse.manifest.get("external_sat")))
            )
            views = [
                self._row_view(s, r, res, imp, bits, solutions=solutions,
                               verified_sparse_witness=verified_sparse and isinstance(res, Witness) and not res.requires)
                for r, res in report.results.items()
            ]
            views.sort(key=lambda v: v.row, reverse=True)
            self.rows[sid] = views
            if self.c._rows is not full._rows:
                # Prefetch operator-node expression rows on self.c in batch so _study_view's
                # _used_theorems does not re-evaluate thousands of witness trees serially.
                from ..content import prefetch_rows
                to_prefetch = []
                for v in views:
                    if (v.kind == "witness" or (self.drafts and v.kind == "expected" and v.direction == "witness")):
                        e = v.expression
                        if e is not None and not isinstance(e, (str, SolutionExpression)):
                            ax = sorted({a for x in expr_leaves(e) for a in space_requirements(full, x)})
                            to_prefetch.append((e, ax))
                if to_prefetch:
                    prefetch_rows(self.c, to_prefetch, threads=2 if slice_ids is not None else None)
            self.studies[sid] = self._study_view(s, views, imp, sparse_refutations=sparse_refutations)
            for v in views:
                if v.kind == "expected":
                    ex.rows_expected.append((sid, v.row, v.direction, ", ".join(f"{k} {i}" for k, i in v.awaiting)))
                elif v.kind == "open":
                    res = report.results[int(v.row[::-1], 2)]
                    if isinstance(res, Unresolved) and s.sparse is not None and s.sparse.allow_unresolved:
                        ex.rows_unresolved.append((sid, v.row))
                    else:
                        ex.rows_open.append((sid, v.row))
                    if isinstance(res, Open):
                        ex.rows_explained.append((sid, v.row, res.problem))
            # If recipes were not prefetched in one shared batch across studies, trim after each study.
            if shared_sparse_checked is None:
                for content in (full, self.pub, c):
                    content._rows.trim_expressions(EXPRESSION_ROWS_KEPT)
        if shared_sparse_checked is not None:
            for content in (full, self.pub, c):
                content._rows.trim_expressions(EXPRESSION_ROWS_KEPT)

    def _studies_aside(self) -> Callable[[], None]:
        """Start :meth:`_compute_studies` (in forked processes, if the build allows); the function
        returned finishes it: this model then holds what it sets."""
        if not self._aside:
            return self._compute_studies
        ex = self.exclusions
        names = [f.name for f in dataclasses.fields(ex) if isinstance(getattr(ex, f.name), list)]
        all_sids = sorted(self.full.slices)
        from .parallel import default_jobs
        cpus = os.process_cpu_count() or 1
        # Pre-warm catalogue_rows once before forking so study workers share it via copy-on-write
        # instead of each re-computing reconstruction targets.
        if any(self.full.slices[sid].sparse is not None for sid in all_sids):
            try:
                from ..reconstruction import catalogue_rows
                catalogue_rows(self.pub)
                if self.pub is not self.full and not self._pub_matches_full:
                    catalogue_rows(self.full)
            except Exception:  # noqa: BLE001
                pass
        # On 4-vCPU CI runners, cap study workers at 2 so 2 study workers + 1 case worker + parent
        # fill all 4 cores cleanly without 8-way oversubscription.
        max_study_workers = 2 if cpus <= 4 else 4
        n_workers = min(max_study_workers, max(2, default_jobs()), max(1, len(all_sids)))
        if n_workers <= 1 or len(all_sids) <= 4:
            buckets = [all_sids]
        else:
            # Balance studies heaviest-first (LPT) across workers by witness/property weight
            # so large sparse studies like homeomorphism-groups don't cluster in one bucket.
            def _study_weight(sid: str) -> int:
                sl = self.full.slices[sid]
                if sl.sparse is not None:
                    return 200 + len(sl.sparse.manifest.get("witnesses", ())) + len(sl.sparse.conditional_recipes) * 10
                return 20 + len(sl.properties) * 5

            buckets = [[] for _ in range(n_workers)]
            loads = [0] * n_workers
            for sid in sorted(all_sids, key=lambda s: (-_study_weight(s), s)):
                k = min(range(n_workers), key=loads.__getitem__)
                buckets[k].append(sid)
                loads[k] += _study_weight(sid)
            buckets = [sorted(b) for b in buckets if b]

        worker_threads = max(1, (os.process_cpu_count() or 1) // max(1, len(buckets)))

        def make_task(chunk: list[str]):
            def task():
                from .. import content as _cmod
                _cmod.ROW_THREADS = worker_threads
                before = {n: len(getattr(ex, n)) for n in names}
                self._compute_studies(chunk)
                return ({k: getattr(self, k) for k in self._STUDY_STATE},
                        {n: getattr(ex, n)[k:] for n, k in before.items() if len(getattr(ex, n)) > k})
            return task

        waits = [(chunk, _aside(make_task(chunk))) for chunk in buckets]

        def finish() -> None:
            results = []
            for chunk, wait in waits:
                done = wait()
                if done is None:  # a process failed: fall back to running all studies here
                    self._compute_studies()
                    return
                results.append((chunk, done[0]))
            self.rows = {}
            self.studies = {}
            self._theorem_sets = {}
            self._results = {}
            self._sparse_status = {}
            # Merge per-study dicts in deterministic sorted(full.slices) order.
            by_sid_state: dict[str, tuple[dict[str, Any], dict[str, list]]] = {}
            for _, (state, excluded) in results:
                self._theorem_sets.update(state["_theorem_sets"])
                for sid in state["rows"]:
                    by_sid_state[sid] = (state, excluded)
            for sid in all_sids:
                state, _ = by_sid_state[sid]
                self.rows[sid] = state["rows"][sid]
                self.studies[sid] = state["studies"][sid]
                self._results[sid] = state["_results"][sid]
                if sid in state["_sparse_status"]:
                    self._sparse_status[sid] = state["_sparse_status"][sid]
            # Merge exclusions ordered by study id (each item's first element is sid).
            for n in names:
                merged: list = []
                for _, (_, excluded) in results:
                    merged.extend(excluded.get(n, ()))
                if merged:
                    sid_rank = {sid: i for i, sid in enumerate(all_sids)}
                    merged.sort(key=lambda item: sid_rank.get(item[0], len(all_sids)) if isinstance(item, tuple) and item else len(all_sids))
                    getattr(ex, n).extend(merged)

        return finish

    def _compute(self, meanwhile: Callable[[], None]) -> None:
        """The model. ``meanwhile`` is work of this process that the other processes of the model
        do not need: it is done while they run (first, if there are none)."""
        full = self.full
        if not self._aside:
            meanwhile()
        ex = self.exclusions
        order = self._space_order(full)
        # Verified values and formal carriers, including partial space profiles.
        pub = lean_only(full)
        listed, excluded = listed_spaces(pub, order)
        self.lean_listed = set(listed)
        self.pub = pub
        ex.theorems = [(t.id, f"status {t.status}") for t in full.theorems.values() if t.status != "lean"]
        ex.values = [(f"{v.space}/{v.property}", f"status {v.status or v.value}")
                     for sp in full.spaces.values() for v in sp.values.values()
                     if v.status != "lean" and v.value != "unknown"]
        ex.values += [(v.key, f"status {v.status}") for f in full.families.values() for v in f.values.values()
                      if v.status != "lean"]
        ex.results = [(r.key, f"status {r.status}") for sp in full.spaces.values() for r in sp.results.values()
                      if r.status != "lean"]
        ex.results += [(r.key, f"status {r.status}") for f in full.families.values() for r in f.results.values()
                       if r.status != "lean"]
        ex.spaces = excluded
        ex.in_progress = sorted(sid for sid, sl in self.all.slices.items() if sl.in_progress and not self.drafts)
        pub_matches_full = (
            not ex.theorems and not ex.values and not ex.results
            and not any(sc.status != "lean" for sp in full.spaces.values() for sc in sp.conditions.values())
        )
        self._pub_matches_full = pub_matches_full and not ex.spaces
        if pub_matches_full:
            pub.share_derived_caches(full)
        if self.drafts:
            self.c = full
        else:
            # a family is listed when one of its members is
            self.c = dataclasses.replace(pub, spaces={sid: pub.spaces[sid] for sid in listed},
                                         families={fid: f for fid, f in pub.families.items()
                                                   if any(pub.spaces[s].family == fid for s in listed)})
            if not ex.spaces:
                self.c.share_derived_caches(pub)
            else:
                self.c._rows.update(pub._rows)  # rows already derived from the Lean-verified material
        c = self.c
        # the rows in ZFC, which the grid and (where there are several) every process of the
        # model read: derived together, on the kernel's threads, before any process is started
        from ..content import _theory_table, prefetch_space_rows

        prefetch_space_rows(c, c.spaces)
        if self._aside:
            for sid in c.spaces:
                space_row(c, sid)
            # Warm the Rust TheoryTable + induced clauses for both c and full before forking
            # _studies_aside and derived_case_table workers so they share them via copy-on-write.
            if getattr(c, "theorems", None):
                _theory_table(c, True)
                if full._combine_cache is not c._combine_cache:
                    _theory_table(full, True)
        studies_done = self._studies_aside()

        def cardinal_tables():
            from .cardinals import CardinalTables
            return CardinalTables(self.all, c) if (c.root / "cardinals.yaml").exists() else None

        # (in this process even where others work: handing the tables over, tens of megabytes,
        # takes as long as making them)
        cardinals_done = cardinal_tables
        if self._aside and self._native_links_root() is None:
            # the links of every body, which the citations are made from when the rest of the
            # model is there (most of their time, and none of it needs the model)
            self._links_aside = _aside(lambda: [self.renderer.content_links(text, path)
                                                for text, path in self._bodies(c)])
        if self._aside:
            # the rows under each axiom, which decide the values that are independent, are most
            # of the work of the grid and the facts: other processes derive them, this one the
            # rows in ZFC meanwhile
            from ..content import adopt_derived_cases, derived_case_table

            cpus = os.process_cpu_count() or 1
            case_procs = 1 if cpus <= 4 else CASE_PROCESSES
            case_threads = max(1, cpus // max(1, case_procs * 2))
            parts = [list(c.spaces)[k::case_procs] for k in range(case_procs)]

            def _run_cases(part):
                from .. import content as _cmod
                _cmod.ROW_THREADS = case_threads
                return derived_case_table(c, part)

            waits = [_aside(lambda part=part: _run_cases(part)) for part in parts]
            # Start the native Rust markdown link extractor on a background thread ONLY AFTER
            # all _aside processes have forked, so it overlaps with meanwhile()/grid()/cardinals.
            _links_root = self._native_links_root()
            if _links_root is not None:
                _sf = getattr(c, "_symlink_free_root", None) or getattr(self.all, "_symlink_free_root", None)
                _symlink_free = _sf is not None and str(_sf) == _links_root
                _links_box: list[Any] = []
                _links_err: list[BaseException] = []

                def _run_native_links() -> None:
                    try:
                        _bodies = list(self._bodies(c))
                        _texts = [text for text, _ in _bodies]
                        _paths = [str(path) for _, path in _bodies]
                        n_thr = min(LINK_THREADS, os.process_cpu_count() or 1)
                        if _CONTENT_CITATION_KEYS is not None:
                            _links_box.append((
                                "keys",
                                _bodies,
                                _CONTENT_CITATION_KEYS(_texts, _paths, _links_root, n_thr, _symlink_free),
                            ))
                        else:
                            _links_box.append((
                                "rels",
                                _bodies,
                                _CONTENT_LINKS(_texts, _paths, _links_root, n_thr, _symlink_free),
                            ))
                    except BaseException as exc:  # noqa: BLE001
                        _links_err.append(exc)

                _links_thread = threading.Thread(target=_run_native_links, name="content-links")
                _links_thread.start()
                self._links_thread = (_links_thread, _links_box, _links_err)
            meanwhile()
            # Overlap CardinalTables + read-only caches while waiting for derived_case_table
            # and study processes on the other cores (none of these read axiom cases).
            self.cardinals = cardinals_done()
            cardinals_done = None
            _ = self.implications
            if not isinstance(self.lean_decl, _LazyDeclMap):
                _ = self.lean_decl_hrefs
            for part, cases_done in zip(parts, waits):
                done = cases_done()
                adopt_derived_cases(c, part, derived_case_table(c, part) if done is None else done[0])
        self.cells: list[Cell] = grid(c, self.src.refs, self.src.books)
        self.cell = {(x.space, x.property): x for x in self.cells}
        # facts (values of secondary properties): all of them can be premises of a derivation
        self.fact_cells = all_facts(c)
        self.cell.update({(x.space, x.property): x for x in self.fact_cells})
        if cardinals_done is not None:
            self.cardinals = cardinals_done()
        self._compute_facts()
        self._proofs_aside = self._conditional_proofs_aside()
        # --strict checks each published study's coordinates, not unrelated profile gaps.
        required_cells = {(sid, p) for sl in full.slices.values() if sl.sparse is None
                          for sid in self._slice_closure(full, sl) for p in sl.properties}
        ex.cells_unknown = [(x.space, x.property) for x in self.cells
                            if x.value == "unknown" and not x.explained]
        full_cells = self.cells if (self.drafts or (pub_matches_full and not ex.spaces)) else grid(full)
        for x in full_cells:
            if x.explained:
                ex.cells_explained.append((x.space, x.property, x.problem))
            elif (x.space, x.property) in required_cells and x.status != "lean":
                state = ("currently unknown" if x.value == "unknown" else
                         f"expected {x.value}, not yet formalised (status {x.status})")
                ex.unverified_cells.append((x.space, x.property, state))
        self.property_groups = self._property_groups()
        self.property_order = self._property_order()
        self.space_order = [s for s in self._display_order(c, order) if s in c.spaces]
        self.space_groups = self._space_groups()
        self.family_order = list(dict.fromkeys(c.spaces[s].family for s in self.space_order if c.spaces[s].family))
        studies_done()
        for content in (full, self.pub, c):
            content._rows.max_expressions = EXPRESSION_ROWS_KEPT
        published = [x for x in c.slices if not c.slices[x].in_progress]
        #: the studies the front page presents, in order (``study_order``); ``featured_slice`` limits it to one
        self.front_studies = self.study_order(published or list(c.slices))
        if self.config.featured_slice is not None:
            if self.config.featured_slice not in c.slices:
                raise SiteError(f"featured slice {self.config.featured_slice!r} is not in content/slices/")
            self.front_studies = [self.config.featured_slice]
        featured = self.front_studies[0] if self.front_studies else None
        self.featured = featured

    def study_order(self, sids) -> list[str]:
        """Monographs/studies in display order: series monographs by volume, WIP monographs by id,
        then any unattached slices by their ``order`` / Lean name / id."""
        monographs = getattr(self, "monograph_by_slice", {})
        def key(sid: str):
            mono = monographs.get(sid)
            if mono is not None:
                return (0, 0 if mono.status == "series" else 1, mono.volume or 9999, mono.id, sid)
            sl = self.all.slices[sid]
            if sl.order is not None:
                return (1, 0, sl.order, "", sid)
            name = sl.lean_name or sid.upper()
            m = re.fullmatch(r"([A-Za-z]*)(\d+)", name)
            return (2, 0, int(m.group(2)), m.group(1), sid) if m else (3, 0, 0, name, sid)
        return sorted(sids, key=key)

    @staticmethod
    def _slice_closure(c: Content, sl) -> list[str]:
        """A slice's base spaces and the spaces they are built from."""
        out: list[str] = []

        def add(x: str) -> None:
            if x in c.spaces and x not in out:
                out.append(x)
                for a in c.spaces[x].args:
                    add(a)

        if sl.sparse is not None:
            from ..sparse_studies import sparse_spaces
            seeds = sparse_spaces(c, sl)
        else:
            seeds = list(sl.base_spaces) + list(sl.conditional_spaces)
        for b in seeds:
            add(b)
        return out

    def _property_groups(self) -> list[tuple[ColumnGroup, list[str]]]:
        """The main properties in groups, for the grid's columns and the properties index. A study
        whose properties are all properties of another study (one that a merged study contains) has
        no group of its own, so a merged study's properties are not split among the studies it
        merges; each property joins the first of the other studies (in :meth:`study_order`) that
        lists it. Each group is in its study's order, the groups in the order of their studies; then
        the main properties no study lists, by the named groups of ``content/property-groups.yaml``
        (in its order, each group's properties in its order), then the rest ("other"), by id."""
        main = self.c.main_properties
        order = self.study_order(list(self.c.slices))
        props = {sid: set(self.c.slices[sid].properties) for sid in order}
        heads = [sid for sid in order
                 if not any(o != sid and props[sid] <= props[o] and (props[sid] != props[o] or order.index(o) < order.index(sid))
                            for o in order)]
        owner: dict[str, str] = {}
        for sid in heads:
            for p in self.c.slices[sid].properties:
                if p in main:
                    owner.setdefault(p, sid)
        groups: list[tuple[ColumnGroup, list[str]]] = []
        for sid in order:
            ps = [p for p in self.c.slices[sid].properties if owner.get(p) == sid]
            if ps:
                groups.append((ColumnGroup("study", sid), ps))
        placed = set(owner)
        for g in self.c.property_groups:
            ps = [p for p in g.properties if p in main and p not in placed]
            if ps:
                groups.append((ColumnGroup("group", g.id, g.name), ps))
                placed.update(ps)
        rest = sorted(p for p in main if p not in placed)
        if rest:
            groups.append((ColumnGroup("other", name="Other properties"), rest))
        return groups

    def group_label(self, g: ColumnGroup, root: str) -> Markup:
        """A column group's heading: its study, linked; or the group's name."""
        if g.kind == "study":
            return self.link("slice", g.id, root)
        return self.renderer.inline(g.name or "Other properties", f"property group {g.id or 'other'}")

    def group_plain(self, g: ColumnGroup) -> str:
        """A column group's heading as plain text."""
        if g.kind == "study":
            return self.plain("slice", g.id)
        return plain_text(g.name or "Other properties", f"property group {g.id or 'other'}")

    @functools.cached_property
    def grid_marks(self) -> dict[str, bool]:
        """Which non-verified states the grid shows: open cells, values not yet formalised."""
        cells = [self.cell[(s, p)] for s in self.space_order for p in self.property_order]
        return {"open": any(x.value == "unknown" for x in cells),
                "expected": any(x.value != "unknown" and x.status != "lean" for x in cells)}

    @functools.cached_property
    def groups_beyond_studies(self) -> bool:
        """Are some main properties in no study but in a named group (grouped by subject)?"""
        return any(g.kind == "group" for g, _ in self.property_groups)

    @functools.cached_property
    def grid_all_properties(self) -> list[str]:
        """Every property selectable in the dynamic grid: all main properties in grid order,
        followed by all secondary properties sorted by plain name."""
        main = list(self.property_order)
        main_set = set(main)
        secondary = sorted(
            (p for p in self.c.properties if p not in main_set),
            key=lambda p: (self.plain("property", p).casefold(), p),
        )
        return main + secondary

    @functools.cached_property
    def grid_default_checked(self) -> list[str]:
        """The properties checked as columns by default on the dynamic grid page."""
        main_set = set(self.property_order)
        checked = [p for p in GRID_DEFAULT_CHECKED if p in main_set]
        if not checked:
            checked = list(self.property_order[:6])
        return checked

    @functools.cached_property
    def grid_starter_properties(self) -> list[str]:
        """The initial list of properties shown in the dynamic grid's selector (default checked
        columns plus core unchecked properties ready to toggle or pin)."""
        checked = self.grid_default_checked
        main_set = set(self.property_order)
        extra = [p for p in GRID_STARTER_EXTRA if p in main_set and p not in checked]
        if not extra and not any(p in main_set for p in GRID_DEFAULT_CHECKED):
            extra = [p for p in self.property_order if p not in checked][:6]
        return checked + extra

    @functools.cached_property
    def space_coolness_scores(self) -> dict[str, float]:
        """Heuristic 'coolness' score for each listed space, used by the dynamic grid to pick the
        most iconic/interesting representative for each combination of properties."""
        c = self.c
        featured: set[str] = set()
        if c.home is not None:
            for item in c.home.featured:
                m = re.match(r"^spaces/([a-z0-9-]+)/", item.link)
                if m:
                    featured.add(m.group(1))
        sg_of: dict[str, str] = {}
        for g, ids in self.space_groups:
            for sid in ids:
                sg_of[sid] = g.id
        mentions: dict[str, int] = {}
        for sp in c.spaces.values():
            for m in _SPACE_LINK_RE.findall(sp.body):
                if m != sp.id:
                    mentions[m] = mentions.get(m, 0) + 1
            for r in sp.results.values():
                for m in _SPACE_LINK_RE.findall(r.body):
                    if m != sp.id:
                        mentions[m] = mentions.get(m, 0) + 1
        for t in c.theorems.values():
            for m in _SPACE_LINK_RE.findall(t.body):
                mentions[m] = mentions.get(m, 0) + 1
        for p in c.properties.values():
            for m in _SPACE_LINK_RE.findall(p.body):
                mentions[m] = mentions.get(m, 0) + 1
        has_groups = bool(self.space_groups)
        scores: dict[str, float] = {}
        for sid in self.space_order:
            sp = c.spaces[sid]
            reqs = space_requirements(c, sid)
            score = 100.0 if not reqs else -15.0 * len(reqs)
            if sid in featured:
                score += 28.0
            if sp.book_numbers:
                score += 22.0
            if sp.pibase_ids:
                score += 12.0
            if has_groups:
                grp = sg_of.get(sid, "other")
                if grp in GRID_ICONIC_GROUPS:
                    score += 16.0
                elif grp in GRID_DECENT_GROUPS:
                    score += 10.0
                else:
                    score -= 18.0
            if sp.operator is None:
                score += 10.0
            score += min(len(sp.results), 5) * 5.0
            score += min(math.log1p(mentions.get(sid, 0)) * 6.0, 20.0)
            score += min(len(sp.body) / 250.0, 12.0)
            score += min(len(sp.references), 4) * 3.0
            score += GRID_TRIVIAL_SPACES.get(sid, 0.0)
            if sp.family is not None:
                score -= 12.0
            scores[sid] = round(score, 1)
        return scores

    def grid_presets(self) -> list[dict[str, Any]]:
        """Named presets for the dynamic grid: the default core set plus each published study."""
        all_props = self.grid_all_properties
        idx = {p: i for i, p in enumerate(all_props)}
        presets: list[dict[str, Any]] = [{
            "id": "core",
            "name": "Core properties",
            "cols": [idx[p] for p in self.grid_default_checked],
            "starter": [idx[p] for p in self.grid_starter_properties],
            "pins": [],
        }]
        for sid in self.front_studies:
            sl = self.c.slices.get(sid)
            if sl is None:
                continue
            ambient = [p for p in sl.ambient if p in idx]
            amb_set = set(ambient)
            non_amb = [p for p in sl.properties if p in idx and p not in amb_set]
            if not non_amb and not ambient:
                continue
            if len(non_amb) <= 12:
                cols = non_amb
                starter = list(dict.fromkeys(ambient + non_amb))
            else:
                cols = non_amb[:8]
                starter = list(dict.fromkeys(ambient + non_amb[:14]))
            presets.append({
                "id": sid,
                "name": self.plain("slice", sid),
                "cols": [idx[p] for p in cols],
                "starter": [idx[p] for p in starter],
                "pins": [[idx[p], 1] for p in ambient],
            })
        return presets

    def grid_client_data(self) -> dict[str, Any]:
        """Compact data payload written to ``static/grid-data.js`` for the dynamic grid."""
        all_props = self.grid_all_properties
        idx = {p: i for i, p in enumerate(all_props)}
        group_of: dict[str, str] = {}
        for g, ps in self.property_groups:
            gname = self.group_plain(g)
            for p in ps:
                group_of[p] = gname
        props_out = []
        for pid in all_props:
            pr = self.c.properties[pid]
            gname = group_of.get(pid, "Properties used in proofs")
            props_out.append({
                "i": pid,
                "n": self.plain("property", pid),
                "h": str(self.name("property", pid)),
                "u": self.href("property", pid),
                "g": gname,
                "m": 1 if pr.main else 0,
                "f": f"{self.filter_text('property', pid)} | {gname}",
            })
        scores = self.space_coolness_scores
        # The loop over every cell (spaces x properties: a million) is the kernel's
        # (``_query.grid_rows``), which gives each space's letters, its independent columns and
        # its expected ones; the loop written out below is its reference.
        from ..content_lean import kb_reference

        grid_rows = None if kb_reference() else getattr(_query, "grid_rows", None)
        rows = None
        if grid_rows is not None:
            rows = grid_rows(self.cell, list(self.space_order), list(all_props),
                             [self.c.properties[pid].main for pid in all_props], self._shown_fact_keys,
                             GRID_CLASS, {v: ch.upper() for v, ch in GRID_CLASS.items()}, bool(self.drafts))
        spaces_out = []
        for row, sid in enumerate(self.space_order):
            chars: list[str] = []
            exp: list[int] = []
            # Keep cases from distinct axiom regimes separate, even when they concern one space.
            cases: dict[tuple[str, ...], list[int]] = {}
            if rows is not None:
                letters, independent, exp = rows[row]
                chars.append(letters)
            else:
                independent = []
                for ci, pid in enumerate(all_props):
                    cell = self.cell.get((sid, pid))
                    v = cell.value if cell is not None else "unknown"
                    ch = GRID_CLASS[v]
                    if not self.c.properties[pid].main and not self.has_fact_anchor(sid, pid):
                        ch = ch.upper()
                    chars.append(ch)
                    if v == "independent" and cell is not None:
                        independent.append(ci)
                    if self.drafts and cell is not None and v != "unknown" and cell.status != "lean":
                        exp.append(ci)
            for ci in independent:
                pid = all_props[ci]
                record = self.c.spaces[sid].values.get(pid)
                for case in (record.cases if record else self.cell[sid, pid].cases):
                    if case.status == "lean":
                        cases.setdefault(tuple(sorted(case.axioms)), []).append(2 * ci + int(case.value))
            reqs = [self.axiom_literal_plain(a) for a in space_requirements(self.c, sid)]
            entry: dict[str, Any] = {
                "i": sid,
                "n": self.plain("space", sid),
                "h": str(self.name("space", sid)),
                "u": self.href("space", sid),
                "f": self.filter_text("space", sid),
                "s": scores[sid],
                "c": "".join(chars),
            }
            if reqs:
                entry["r"] = reqs
            if cases and not reqs:
                entry["cases"] = [{"r": [self.axiom_literal_plain(a) for a in assumptions], "l": literals}
                                  for assumptions, literals in cases.items()]
            if exp:
                entry["e"] = exp
            spaces_out.append(entry)
        highlight_ids: set[str] = set()
        if self.c.highlights is not None:
            highlight_ids = {h.theorem for h in self.c.highlights.theorems}
        theorems_out: list[dict[str, Any]] = []
        for tid in sorted(self.c.theorems):
            t = self.c.theorems[tid]
            if t.kind != "implication" or not t.unconditional:
                continue
            cl = t.implication_clause()
            if not cl or not all(p in idx for p, _ in cl):
                continue
            tentry: dict[str, Any] = {
                "n": self.plain("theorem", tid),
                "l": [(idx[p] << 1) | (1 if v else 0) for p, v in cl],
            }
            if t.status == "lean":
                tentry["u"] = self.href("theorem", tid)
            if not t.zfc:
                tentry["z"] = 0
            if tid in highlight_ids:
                tentry["h"] = 1
            theorems_out.append(tentry)
        return {
            "drafts": bool(self.drafts),
            "expectedMark": EXPECTED_MARK,
            "defaults": {
                "cols": [idx[p] for p in self.grid_default_checked],
                "starter": [idx[p] for p in self.grid_starter_properties],
            },
            "presets": self.grid_presets(),
            "props": props_out,
            "spaces": spaces_out,
            "theorems": theorems_out,
        }

    @functools.cached_property
    def grid_has_math(self) -> bool:
        """Whether any space or property name shown in the dynamic grid carries mathematics."""
        for p in self.grid_all_properties:
            if 'class="math"' in str(self.name("property", p)):
                return True
        for s in self.space_order:
            if 'class="math"' in str(self.name("space", s)):
                return True
        return False

    def grid_default_view(self) -> tuple[list[tuple[tuple[str, ...], list[str]]], int, int]:
        """The default 'coolest space per combination' grouping for ``grid_default_checked``,
        returning ``(groups, matched_spaces, omitted_unknown)`` where each group is
        ``(values_tuple, [space_ids sorted coolest-first])``."""
        cols = self.grid_default_checked
        scores = self.space_coolness_scores
        order_pos = {sid: i for i, sid in enumerate(self.space_order)}
        buckets: dict[tuple[str, ...], list[str]] = {}
        matched = 0
        omitted = 0
        for sid in self.space_order:
            vals = tuple(
                self.cell[(sid, p)].value if (sid, p) in self.cell else "unknown"
                for p in cols
            )
            if "unknown" in vals:
                omitted += 1
                continue
            matched += 1
            buckets.setdefault(vals, []).append(sid)
        groups: list[tuple[tuple[str, ...], list[str]]] = []
        for vals, sids in buckets.items():
            sids.sort(key=lambda s: (-scores[s], order_pos[s]))
            groups.append((vals, sids))
        groups.sort(key=lambda item: (
            -sum(v == "true" for v in item[0]),
            tuple(_GRID_VAL_RANK[v] for v in item[0]),
        ))
        return groups, matched, omitted

    def grid_default_body(self, root: str) -> Markup:
        """Pre-rendered default table body for ``grid.html`` (one coolest space per combination
        across ``grid_default_checked``), providing instant display and a clean no-JS view."""
        cols = self.grid_default_checked
        groups, _, _ = self.grid_default_view()
        esc = escape
        out = ["<tbody>"]
        for _, sids in groups:
            sid = sids[0]
            others = len(sids) - 1
            href = f"{root}{self.href('space', sid, 'p-')}"
            reqs = [self.axiom_literal_plain(a) for a in space_requirements(self.c, sid)]
            req_html = (f' <span class="grid-req" title="Requires {esc(", ".join(reqs))}">({esc(", ".join(reqs))})</span>'
                        if reqs else "")
            more_html = (f' <span class="grid-more-static">+{others} more</span>' if others else "")
            cells = []
            for p in cols:
                cell = self.cell[(sid, p)]
                v = cell.value
                extra = ""
                if v != "unknown" and cell.status != "lean":
                    extra = (f'<span class="nv-mark" aria-hidden="true">{EXPECTED_MARK}</span>'
                             '<i> (expected, not yet formalised)</i>')
                cells.append(f'<td class="{GRID_CLASS[v]}"><a href="{href}{p}"><i>{GRID_WORD[v]}</i>{extra}</a></td>')
            out.append(
                f'<tr data-space="{esc(sid)}"><th scope="row">'
                f'{self.link("space", sid, root)}{req_html}{more_html}</th>{"".join(cells)}</tr>'
            )
        out.append("</tbody>")
        return Markup("\n".join(out))

    def _property_order(self) -> list[str]:
        """The main properties, group by group (:meth:`_property_groups`)."""
        return [p for _, ps in self.property_groups for p in ps]

    @staticmethod
    def fact_listed(cell: Cell) -> bool:
        """Which facts a space page lists in its Facts section: every positive one (proved directly
        or following from theorems), and the negative or independent ones proved directly (a
        negative fact that merely follows from theorems, such as "not finite", is not listed)."""
        if cell.value == "true":
            return True
        if cell.value == "unknown":
            # an open question that a recorded problem asks (its page links here)
            return cell.explained
        d = cell.derivation
        return cell.value in ("false", "independent") and (cell.value == "independent" or (d is not None and d.asserted))

    def _compute_facts(self) -> None:
        """The facts each space page lists, and the facts it shows a section for: the listed ones
        plus every fact a shown derivation uses as a premise (so that every premise link resolves)."""
        secondary = {pid for pid, p in self.c.properties.items() if not p.main}
        if _COMPUTE_FACTS is not None:
            extra_keys = (
                [key for key in sorted(self.cardinals.used) if key[1] in secondary]
                if self.cardinals else []
            )
            self.listed_facts, self.shown_facts, self._shown_fact_keys = _COMPUTE_FACTS(
                self.fact_cells, self.cells, self.cell, list(self.c.spaces), secondary, extra_keys,
            )
            return
        self.listed_facts: dict[str, list[Cell]] = {sid: [] for sid in self.c.spaces}
        listed_facts = self.listed_facts
        for x in self.fact_cells:
            # (:meth:`fact_listed`, of hundreds of thousands of cells)
            value = x.value
            if (value == "true" or value == "independent" or (value == "unknown" and x.explained)
                    or (value == "false" and (d := x.derivation) is not None and d.theorem is None)):
                listed_facts[x.space].append(x)
        shown = {(x.space, x.property) for xs in self.listed_facts.values() for x in xs}
        listed_keys = set(shown)
        todo = [x for x in self.cells] + [x for xs in self.listed_facts.values() for x in xs]
        if self.cardinals:
            for key in sorted(self.cardinals.used):
                if key not in shown and not self.c.properties[key[1]].main:
                    shown.add(key)
                    todo.append(self.cell[key])
        cell = self.cell
        secondary = {pid for pid, p in self.c.properties.items() if not p.main}
        if _FACT_CLOSURE is not None:
            # (the loop below, over every cell and the premises of its derivation, in the kernel)
            _FACT_CLOSURE(todo, shown, cell, secondary)
            todo = []
        while todo:
            x = todo.pop()
            d = x.derivation
            if d is None or d.theorem is None:  # (no derivation, or asserted)
                continue
            for premise in d.premises:
                # (most premises are main properties, which are not facts)
                if premise[1] in secondary:
                    key = premise[:2]
                    if key not in shown and key in cell:
                        shown.add(key)
                        todo.append(cell[key])
        self.shown_facts: dict[str, list[Cell]] = {sid: [] for sid in self.c.spaces}
        # A space shows its listed facts, then its other facts among ``shown``, in their order:
        # few spaces have any (the premises found above, the cardinal functions' facts), and a
        # space has one cell for a property, so those are looked for in their spaces alone.
        more: dict[str, set[str]] = {}
        for sid, pid in shown - listed_keys:
            more.setdefault(sid, set()).add(pid)
        rest: dict[str, list[Cell]] = {sid: [] for sid in more}
        if more:
            for x in self.fact_cells:
                pids = more.get(x.space)
                if pids is not None and x.property in pids:
                    rest[x.space].append(x)
        for sid in self.c.spaces:
            listed = self.listed_facts[sid]
            if sid in more:
                # (a cell by itself: comparing the cells' fields finds the same ones, at length)
                ids = {id(x) for x in listed}
                self.shown_facts[sid] = listed + [x for x in rest[sid] if id(x) not in ids]
            else:
                self.shown_facts[sid] = list(listed)
        self._shown_fact_keys = {(sid, x.property) for sid, xs in self.shown_facts.items() for x in xs}

    def has_fact_anchor(self, sid: str, pid: str) -> bool:
        return (sid, pid) in self._shown_fact_keys

    # ----- citations: which shown prose links to which record

    def _citing_places(self, only: dict[tuple[int, int], Any] | None = None) -> Iterable[tuple[Callable[[], Citation], str, Path, tuple[str, str] | None]]:
        """Every body this build shows, as (a function that makes the place, its text, its file,
        the record it belongs to when that record can be cited): space pages (the description, each
        result, each proof shown), theorem pages, then the other pages; each group in the order the
        site lists it. (Most bodies cite nothing, so their places are never made.)"""
        c = self.c
        only_body_ids = {k[0] for k in only} if only is not None else None
        prop_rank: dict[str, int] | None = None
        for sid in self.space_order:
            sp = c.spaces[sid]
            sname = None
            if (only_body_ids is not None and id(sp.body) in only_body_ids and (id(sp.body), id(sp.path)) in only) or (
                only_body_ids is None and ("](" in sp.body or "]:" in sp.body)
            ):
                sname = self.name("space", sid)
                yield ((lambda sid=sid, sname=sname: Citation(
                            "space", self.href("space", sid), sname, sid, Markup("the description of the space"))),
                       sp.body, sp.path, None)
            if sp.results:
                for r in sp.results.values():
                    if only_body_ids is not None:
                        if id(r.body) not in only_body_ids or (id(r.body), id(r.path)) not in only:
                            continue
                    elif "](" not in r.body and "]:" not in r.body:
                        continue
                    if sname is None:
                        sname = self.name("space", sid)
                    def result_place(sid=sid, sname=sname, r=r) -> Citation:
                        rname = self.result_name(r)
                        return Citation("space", self.href("space", sid, self.result_anchor(r.id)),
                                        Markup(f"{sname} — {rname}"), sid, Markup(f"“{rname}”"))

                    yield result_place, r.body, r.path, ("result", r.key)
            if sp.values:
                if only_body_ids is not None:
                    val_links = None
                    for p, v in sp.values.items():
                        if id(v.body) in only_body_ids and (id(v.body), id(v.path)) in only:
                            if val_links is None:
                                val_links = {}
                            val_links[p] = v
                else:
                    val_links = {p: v for p, v in sp.values.items() if "](" in v.body or "]:" in v.body}
                if val_links:
                    if prop_rank is None:
                        prop_rank = {p: i for i, p in enumerate(self.property_order)}
                    ordered_main = sorted((p for p in val_links if p in prop_rank), key=prop_rank.__getitem__)
                    for p in ordered_main:
                        v = val_links[p]
                        cell = self.cell[(sid, p)]
                        if sname is None:
                            sname = self.name("space", sid)

                        def value_place(sid=sid, sname=sname, cell=cell) -> Citation:
                            p = cell.property
                            if cell.value in ("true", "false"):
                                what = self.predicate(p, cell.value == "true")
                                local = Markup(f"the proof that {self.predicate(p, cell.value == 'true', subject='it')}")
                            elif cell.value == "independent":
                                what = Markup(f"{self.name('property', p)}: independent of ZFC")
                                local = Markup(f"the proofs of the cases of whether {self.predicate(p, True, subject='it')} (independent of ZFC)")
                            else:
                                what = Markup(f"{self.name('property', p)}: an open question")
                                local = Markup(f"the open question whether {self.predicate(p, True, subject='it')}")
                            return Citation("space", self.href("space", sid, f"p-{p}"), Markup(f"{sname} — {what}"),
                                            sid, local)

                        yield value_place, v.body, v.path, None
                    for cell in self.shown_facts[sid]:
                        v = val_links.get(cell.property)
                        if v is None:
                            continue
                        if sname is None:
                            sname = self.name("space", sid)

                        def value_place_f(sid=sid, sname=sname, cell=cell) -> Citation:
                            p = cell.property
                            if cell.value in ("true", "false"):
                                what = self.predicate(p, cell.value == "true")
                                local = Markup(f"the proof that {self.predicate(p, cell.value == 'true', subject='it')}")
                            elif cell.value == "independent":
                                what = Markup(f"{self.name('property', p)}: independent of ZFC")
                                local = Markup(f"the proofs of the cases of whether {self.predicate(p, True, subject='it')} (independent of ZFC)")
                            else:
                                what = Markup(f"{self.name('property', p)}: an open question")
                                local = Markup(f"the open question whether {self.predicate(p, True, subject='it')}")
                            return Citation("space", self.href("space", sid, f"p-{p}"), Markup(f"{sname} — {what}"),
                                            sid, local)

                        yield value_place_f, v.body, v.path, None
        for fid in self.family_order:
            f = c.families[fid]
            fname = None
            if (only is None or (id(f.body), id(f.path)) in only) and ("](" in f.body or "]:" in f.body):
                fname = self.name("family", fid)
                yield ((lambda fid=fid, fname=fname: Citation(
                            "space", self.href("family", fid), fname, fid, Markup("the description of the family"))),
                       f.body, f.path, None)
            for r in f.results.values():
                if only is not None and (id(r.body), id(r.path)) not in only:
                    continue
                if "](" not in r.body and "]:" not in r.body:
                    continue
                if fname is None:
                    fname = self.name("family", fid)
                def family_result_place(fid=fid, fname=fname, r=r) -> Citation:
                    rname = self.result_name(r)
                    return Citation("space", self.href("family", fid, self.result_anchor(r.id)),
                                    Markup("{} — {}").format(fname, rname), fid, Markup("“{}”").format(rname))

                yield family_result_place, r.body, r.path, ("result", r.key)
            for v in f.values.values():
                if only is not None and (id(v.body), id(v.path)) not in only:
                    continue
                if "](" not in v.body and "]:" not in v.body:
                    continue
                if fname is None:
                    fname = self.name("family", fid)
                def family_value_place(fid=fid, fname=fname, v=v) -> Citation:
                    what = self.family_value_phrase(v)
                    return Citation("space", self.href("family", fid, self.family_value_anchor(v.id)),
                                    Markup("{} — {}").format(fname, what), fid,
                                    Markup("the proof that {}").format(what))

                yield family_value_place, v.body, v.path, None
        for t in self.sorted_theorems():
            if (only_body_ids is not None and id(t.body) in only_body_ids and (id(t.body), id(t.path)) in only) or (
                only_body_ids is None and ("](" in t.body or "]:" in t.body)
            ):
                yield ((lambda t=t: Citation("theorem", self.href("theorem", t.id), self.name("theorem", t.id))),
                       t.body, t.path, ("theorem", t.id))
        others = ([("slice", "Monograph", s, c.slices[s]) for s in self.study_order(c.slices)]
                  + [("problem", "Open problem", p.id, p) for p in self.problems_sorted()]
                  + [("operator", "Construction", o, c.operators[o]) for o in sorted(c.operators)]
                  + [("axiom", "Axiom", a, c.axioms[a]) for a in sorted(c.axioms)]
                  + [("property", "Property", p, c.properties[p]) for p in sorted(c.properties)]
                  + [("glossary", "Concept", g, c.glossary[g]) for g in sorted(c.glossary)])
        for kind, word, rid, rec in others:
            if (only is None or (id(rec.body), id(rec.path)) in only) and ("](" in rec.body or "]:" in rec.body):
                yield ((lambda kind=kind, word=word, rid=rid: Citation(
                            "other", self.href(kind, rid), Markup("{}: {}").format(word, self.name(kind, rid)))),
                       rec.body, rec.path, (kind, rid))

    @staticmethod
    def _bodies(c: Content) -> Iterator[tuple[str, Path]]:
        """Every body :meth:`_citing_places` may show that might contain a Markdown link, with its file."""
        for holders in (c.spaces, c.families):
            for holder in holders.values():
                b = holder.body
                if "]" in b and ("](" in b or "]:" in b):
                    yield b, holder.path
                for r in holder.results.values():
                    b = r.body
                    if "]" in b and ("](" in b or "]:" in b):
                        yield b, r.path
                for v in holder.values.values():
                    b = v.body
                    if "]" in b and ("](" in b or "]:" in b):
                        yield b, v.path
        for records in (c.theorems, c.slices, c.open_problems, c.operators, c.axioms, c.properties, c.glossary):
            for rec in records.values():
                b = rec.body
                if "]" in b and ("](" in b or "]:" in b):
                    yield b, rec.path

    def _native_links_root(self) -> str | None:
        """The content root as the native reader of links takes it (:data:`_CONTENT_LINKS`); None
        where ``Renderer.content_links`` reads every body itself."""
        root = Path(self.renderer.content_root)
        if _CONTENT_LINKS is None or os.name != "posix" or not root.is_absolute():
            return None
        return posixpath.normpath(str(root))

    def _body_links(self) -> Callable[[str, Path], list[str]]:
        """``renderer.content_links``, which takes of each body what was found already, if it
        was: by the native reader of every body at once (:data:`_CONTENT_LINKS`), or by another
        process (``_links_aside``, of :meth:`_compute`)."""
        links = self.renderer.content_links
        root = self._native_links_root()
        if root is not None:
            bg = self.__dict__.pop("_links_thread", None)
            if bg is not None:
                t, box, errs = bg
                t.join()
                if errs:
                    raise errs[0]
                mode, bodies, found = box[0]
                if mode == "keys":
                    # Not expected when called through _body_links directly; fall back to _CONTENT_LINKS
                    found = _CONTENT_LINKS([text for text, _ in bodies], [str(path) for _, path in bodies], root,
                                           min(LINK_THREADS, os.process_cpu_count() or 1))
            else:
                bodies = list(self._bodies(self.c))
                _sf = getattr(self.c, "_symlink_free_root", None) or getattr(self.all, "_symlink_free_root", None)
                symlink_free = _sf is not None and str(_sf) == root
                found = _CONTENT_LINKS([text for text, _ in bodies], [str(path) for _, path in bodies], root,
                                       min(LINK_THREADS, os.process_cpu_count() or 1), symlink_free)
            # (by the objects themselves: the places hold the bodies and paths the records do)
            by_object = {(id(text), id(path)): x for (text, path), x in zip(bodies, found) if x is not None}

            def native_links(text: str, path: Path) -> list[str]:
                hit = by_object.get((id(text), id(path)))
                return links(text, path) if hit is None else hit

            return native_links
        wait = self.__dict__.pop("_links_aside", None)
        done = wait() if wait is not None else None
        if done is None:
            return links
        held = dict(zip(self._bodies(self.c), done[0]))

        def body_links(text: str, path: Path) -> list[str]:
            found = held.get((text, path))
            return links(text, path) if found is None else found

        return body_links

    def _compute_citations(self) -> None:
        """For each record a body links to (``(kind, id)``; a result about a space is ``("result",
        "<space>/<id>")``), the places this build shows whose prose links to it, in page order. Only
        shown prose counts, so in a publishing build a link from excluded material is not listed."""
        dirs = {v: k for k, v in KIND_DIRS.items()}
        self._citations: dict[tuple[str, str], list[Citation]] = {}
        listed: dict[tuple[str, str], set[Citation]] = {}  # the same places, to find one in
        root = self._native_links_root()
        if root is not None and _CONTENT_CITATION_KEYS is not None:
            bg = self.__dict__.pop("_links_thread", None)
            if bg is not None:
                t, box, errs = bg
                t.join()
                if errs:
                    raise errs[0]
                mode, bodies, found = box[0]
            else:
                bodies = list(self._bodies(self.c))
                _sf = getattr(self.c, "_symlink_free_root", None) or getattr(self.all, "_symlink_free_root", None)
                symlink_free = _sf is not None and str(_sf) == root
                mode = "keys"
                found = _CONTENT_CITATION_KEYS(
                    [text for text, _ in bodies],
                    [str(path) for _, path in bodies],
                    root, min(LINK_THREADS, os.process_cpu_count() or 1), symlink_free,
                )
            if mode == "keys":
                # Only bodies with non-empty citation keys or fallback (None) are present in found;
                # every body in `_citing_places()` is a subset of `bodies`, so bodies absent from
                # `keys_by_obj` are known to have zero citation keys.
                keys_by_obj: dict[tuple[int, int], list[tuple[str, str]] | None] = {}
                for idx, val in found:
                    text_i, path_i = bodies[idx]
                    keys_by_obj[(id(text_i), id(path_i))] = val
                fallback_links = self.renderer.content_links
                citations = self._citations
                for make, text, path, own in self._citing_places(only=keys_by_obj):
                    keys = keys_by_obj[(id(text), id(path))]
                    if keys is not None:
                        place = None
                        for key in keys:
                            if key == own:
                                continue
                            if place is None:
                                place = make()
                            lst = citations.get(key)
                            if lst is None:
                                citations[key] = [place]
                            elif lst[-1] is place or lst[-1] == place:
                                continue
                            else:
                                seen = listed.get(key)
                                if seen is None:
                                    if len(lst) < 4:
                                        if place in lst:
                                            continue
                                        lst.append(place)
                                    else:
                                        seen = listed[key] = set(lst)
                                        if place not in seen:
                                            seen.add(place)
                                            lst.append(place)
                                elif place not in seen:
                                    seen.add(place)
                                    lst.append(place)
                        continue
                    place = None
                    for rel in fallback_links(text, path):
                        parts = rel.removesuffix(".md").split("/")
                        if len(parts) == 2 and parts[0] in dirs and parts[0] != "spaces":
                            key = (dirs[parts[0]], parts[1])
                        elif len(parts) == 4 and parts[0] in ("spaces", "families") and parts[2] == RESULTS_DIR:
                            key = ("result", f"{parts[1]}/{parts[3]}")
                        else:
                            continue
                        if key == own:
                            continue
                        if place is None:
                            place = make()
                        lst = citations.get(key)
                        if lst is None:
                            citations[key] = [place]
                        elif lst[-1] == place:
                            continue
                        else:
                            seen = listed.get(key)
                            if seen is None:
                                if len(lst) < 4:
                                    if place in lst:
                                        continue
                                    lst.append(place)
                                else:
                                    seen = listed[key] = set(lst)
                                    if place not in seen:
                                        seen.add(place)
                                        lst.append(place)
                            elif place not in seen:
                                seen.add(place)
                                lst.append(place)
                return
        content_links = self._body_links()
        for make, text, path, own in self._citing_places():
            place = None
            for rel in content_links(text, path):
                parts = rel.removesuffix(".md").split("/")
                if len(parts) == 2 and parts[0] in dirs and parts[0] != "spaces":
                    key = (dirs[parts[0]], parts[1])
                elif len(parts) == 4 and parts[0] in ("spaces", "families") and parts[2] == RESULTS_DIR:
                    key = ("result", f"{parts[1]}/{parts[3]}")
                else:
                    continue
                if key == own:
                    continue
                if place is None:
                    place = make()
                seen = listed.setdefault(key, set())
                if place not in seen:
                    seen.add(place)
                    self._citations.setdefault(key, []).append(place)

    def citations(self, kind: str, rid: str, skip: Iterable[str] = ()) -> list[tuple[str, list[Citation]]]:
        """Where the prose of the shown pages cites a record, as (group, places) for each non-empty
        group of ``CITATION_GROUPS`` in order; ``skip`` leaves out places (hrefs) a page already
        lists for another reason."""
        skip = set(skip)
        xs = [x for x in self._citations.get((kind, rid), []) if x.href not in skip]
        return [(g, [x for x in xs if x.group == g]) for g in CITATION_GROUPS if any(x.group == g for x in xs)]

    def spaces_with_fact(self, pid: str, value: bool) -> list[Cell]:
        """The listed spaces whose Facts section lists the secondary property ``pid`` with ``value``."""
        return self._spaces_with_fact.get((pid, "true" if value else "false"), [])

    @functools.cached_property
    def _spaces_with_fact(self) -> dict[tuple[str, str], list[Cell]]:
        out: dict[tuple[str, str], list[Cell]] = {}
        for sid in self.space_order:
            for x in self.listed_facts.get(sid, []):
                out.setdefault((x.property, x.value), []).append(x)
        return out

    @staticmethod
    def _space_order(c: Content) -> list[str]:
        out: list[str] = []
        seen_out: set[str] = set()

        def add(sid: str) -> None:
            if sid in seen_out or sid not in c.spaces:
                return
            seen_out.add(sid)
            for a in c.spaces[sid].args:
                add(a)
            out.append(sid)

        for s in sorted(c.slices.values(), key=lambda s: s.id):
            for b in s.base_spaces:
                add(b)
        for sid in sorted(c.spaces):
            add(sid)
        # the members of a family together, where the first of them comes
        by_fam: dict[str, list[str]] = {}
        for sid in out:
            fam = c.spaces[sid].family
            if fam is not None:
                by_fam.setdefault(fam, []).append(sid)
        grouped: list[str] = []
        seen_fam: set[str] = set()
        for sid in out:
            fam = c.spaces[sid].family
            if fam is None:
                grouped.append(sid)
            elif fam not in seen_fam:
                seen_fam.add(fam)
                grouped.extend(sorted(by_fam[fam], key=lambda m: member_order_key(c.spaces[m])))
        return grouped

    @staticmethod
    def _display_order(c: Content, order: list[str]) -> list[str]:
        """The order of the grid's rows and the spaces index: ``order`` (:meth:`_space_order`, every
        space after its arguments), or, with ``content/space-groups.yaml``, the named groups in its
        order (a family by its members), then the spaces in no group, each in ``order``."""
        grouped = order
        if not c.space_groups:
            return grouped
        # the named groups of content/space-groups.yaml, in order (a family by its members), then
        # the spaces in no group, in the order above
        grouped_set = set(grouped)
        by_fam: dict[str, list[str]] = {}
        for sid in grouped:
            fam = c.spaces[sid].family
            if fam is not None:
                by_fam.setdefault(fam, []).append(sid)
        named: list[str] = []
        seen_named: set[str] = set()
        for g in c.space_groups:
            for x in g.entries:
                if x in grouped_set and x not in seen_named:
                    seen_named.add(x)
                    named.append(x)
                for sid in by_fam.get(x, ()):
                    if sid not in seen_named:
                        seen_named.add(sid)
                        named.append(sid)
        return named + [sid for sid in grouped if sid not in seen_named]

    def _space_groups(self) -> list[tuple[RowGroup, list[str]]]:
        """The listed spaces by the named groups of ``content/space-groups.yaml`` (in its order, a
        family standing for its members), then "Other spaces"; groups with no listed space are left
        out. Empty when the file is absent or empty (the spaces are then not grouped)."""
        c = self.c
        if not c.space_groups:
            return []
        out: list[tuple[RowGroup, list[str]]] = []
        placed: set[str] = set()
        for g in c.space_groups:
            ids = [sid for sid in self.space_order if sid not in placed
                   and (sid in g.entries or c.spaces[sid].family in g.entries)]
            placed.update(ids)
            if ids:
                out.append((RowGroup(g.id, g.name), ids))
        rest = [sid for sid in self.space_order if sid not in placed]
        if rest:
            out.append((RowGroup("other", "Other spaces"), rest))
        return out

    def row_group_label(self, g: RowGroup) -> Markup:
        return self.renderer.inline(g.name, f"space group {g.id}")

    # ----- the study views: minimal impossible combinations, the combinations that occur, open ones

    @staticmethod
    def impossible_entries(c: Content, s) -> list[ImpossibleCombination]:
        """The hook through which the package supplies a study's minimal impossible combinations
        with their justifications (single theorems today; chains of theorems later), in the
        priority order of the decision procedure. The build checks that they rule out exactly the
        impossible combinations."""
        return impossible_combinations(c, s)

    def _impossible_view(self, e: ImpossibleCombination) -> ImpossibleView:
        missing = [t for t in e.theorems if self.full.theorems[t].status != "lean"]
        return ImpossibleView(e, not missing, [("theorem", t) for t in missing])

    @staticmethod
    def _impossible_bits(s, imp: list[ImpossibleView]) -> list[tuple[int, int]] | None:
        """For each of a study's impossible combinations, the bits of a row it fixes and their
        values (a row contains it when ``row & mask == want``), as ``violated_by`` keeps them:
        every row of the study is asked of every combination. None where one keeps none."""
        bits = []
        for x in imp:
            x.entry.violated_by(s, 0)
            over = x.entry.__dict__.get("_over")
            if over is None or over[0] is not s.properties:
                return None
            bits.append((over[1], over[2]))
        return bits

    def _row_view(self, s, r: int, res, imp: list[ImpossibleView] | None = None,
                  bits: list[tuple[int, int]] | None = None, *, solutions=None,
                  verified_sparse_witness: bool = False) -> RowView:
        n = len(s.properties)
        rs = row_str(r, n)
        values = [ch == "1" for ch in rs]
        if verified_sparse_witness:
            cls = RowClass("witness")
        else:
            cls = classify_row(self.full, self.pub, self.lean_listed, s.properties, rs, res,
                               checked_study=s if solutions is not None else None, catalogue=solutions)
        entry = None
        if imp is not None:
            if bits is not None:
                for i, (mask, want) in enumerate(bits):
                    if r & mask == want:
                        entry = i
                        break
            else:
                entry = next((i for i, x in enumerate(imp) if x.entry.violated_by(s, r)), None)
            if isinstance(res, Refuted):
                if entry is None:
                    raise SiteError(f"study {s.id}: combination {rs} is impossible but contains none of the "
                                    "listed minimal impossible combinations")
                x = imp[entry]
                cls = type(cls)("refuted") if x.verified else type(cls)("expected", "refuted", list(x.awaiting))
            elif entry is not None:
                raise SiteError(f"study {s.id}: combination {rs} contains the impossible combination "
                                f"{imp[entry].key} but the decision procedure does not rule it out")
        kind = cls.kind
        rv = RowView(rs, values, kind, direction=cls.direction, awaiting=cls.awaiting, entry=entry)
        refuted = res if isinstance(res, Refuted) else getattr(res, "refutation", None)
        witness = getattr(res, "witness", res if hasattr(res, "expression") else None)
        if refuted is not None:
            t = study_clause(self.full, s, refuted.theorem)
            rv.theorem, rv.refutation_axioms = refuted.theorem, refuted.axioms
            rv.forbidden = frozenset(s.properties.index(p) for p, _ in t.forbidden())
        if witness is not None:
            rv.expression, rv.requires = witness.expression, witness.requires
        return rv

    def _study_view(self, s, views: list[RowView], imp: list[ImpossibleView], *,
                    sparse_refutations: dict[int, list] | None = None) -> StudyView:
        full = self.full
        n = len(s.properties)
        by_row = {v.row: v for v in views}
        for v in views:
            if v.entry is not None:
                imp[v.entry].rows.append(v)
        cond = [self._impossible_view(e) for e in impossible_combinations(full, s, zfc=False)]
        # the basic examples, each with its own combination (ZFC ones; the top space first)
        rows = {b: space_row(full, b) for b in s.base_spaces}
        basic: list[OccurringView] = []
        seen: set[str] = set()
        for b in s.base_spaces:
            if space_requirements(full, b):
                continue
            vals = [rows[b].get(p) for p in s.properties]
            if any(v is None for v in vals):
                continue
            code = "".join("1" if v else "0" for v in vals)
            rv = by_row.get(code)
            if rv is None or code in seen or rv.direction not in (None, "witness") or rv.kind not in ("witness", "expected"):
                continue
            seen.add(code)
            basic.append(self._occurring(s, rv, b, True))
        sums = [self._occurring(s, v, v.expression, False) for v in views
                if v.row not in seen and (v.kind == "witness" or (v.kind == "expected" and v.direction == "witness"))]
        sums.sort(key=lambda o: (o.summands, [-int(ch) for ch in o.rv.row]))
        independent = [v for v in views if v.kind == "independent" or v.direction == "independent"]
        open_rows = [v for v in views if v.kind == "open"]
        groups: dict[str, OpenView] = {}
        for v in open_rows:
            hits = self.problem_combinations(s, v.row)
            if not hits:
                groups.setdefault(v.row, OpenView(v.row, tuple(zip(s.properties, v.values)), None)).rows.append(v)
            for key, pid, lits in hits:
                groups.setdefault(key, OpenView(key, lits, pid)).rows.append(v)
        conditionals = {}
        sparse_cond_w = None
        sparse_cond_clauses = None
        if s.sparse is not None and open_rows:
            from ..slices import study_clauses, violates
            from ..sparse_studies import conditional_witnesses
            sparse_cond_w = conditional_witnesses(full, s)
            sparse_cond_clauses = [x for x in study_clauses(full, s, zfc=False) if x.status == "lean"]
        for v in open_rows:
            r = sum(1 << i for i, b in enumerate(v.values) if b)
            if s.sparse is not None:
                ws = sparse_cond_w.get(r, [])
                w = ws[0] if ws else None
                cl = next((x for x in sparse_cond_clauses if violates(x, s, r)), None)
                t = Refuted(cl.id, cl.axioms) if cl is not None else None
            else:
                w, t = conditional_results(full, s, r)
            cd = Conditional()
            if w is not None:
                cls = classify_row(full, self.pub, self.lean_listed, s.properties, v.row, w)
                cd.witness, cd.witness_requires, cd.witness_kind = w.expression, w.requires, cls.kind
                leaves = _expr_leaves_list(w.expression)
                cd.extended = (any(x in s.conditional_spaces for x in leaves)
                               or set(w.requires) != {a for x in leaves for a in space_requirements(full, x)})
            if t is not None:
                cd.refutation, cd.refutation_axioms = t.theorem, t.axioms
                cd.refutation_kind = ("refuted" if all(full.theorems[x].status == "lean" for x in t.theorems)
                                      else "expected")
            conditionals[v.row] = cd
        sparse_conditionals = {}
        if s.sparse is not None:
            from ..sparse_studies import conditional_refutations, recipe_pattern
            for i, entry in enumerate(s.sparse.conditional_recipes):
                try:
                    word, expr = recipe_pattern(full, s.properties, entry.recipe, entry.axioms)
                except (ValueError, KeyError):
                    continue  # check_sparse supplies the strict validation diagnostic
                code = row_str(word, n)
                cls = classify_row(full, self.pub, self.lean_listed, s.properties, code,
                                   Witness(expr, entry.axioms))
                cd = Conditional(witness=expr, witness_requires=entry.axioms,
                                 witness_kind=cls.kind, extended=True, proof_key=f"{s.id}/{i}")
                sparse_conditionals.setdefault(code, []).append(cd)
                if cls.kind != "witness":
                    self.exclusions.rows_expected.append((s.id, code, "conditional witness",
                                                         ", ".join(f"{k} {v}" for k, v in cls.awaiting)))
            if sparse_refutations is None:
                sparse_refutations = conditional_refutations(full, s)
            for word, refutations in sparse_refutations.items():
                for refutation in refutations:
                    sparse_conditionals.setdefault(row_str(word, n), []).append(Conditional(
                        refutation=refutation.theorem, refutation_axioms=refutation.axioms,
                        refutation_kind='refuted'))
        return StudyView(s.id, n, 2 ** n, imp, cond, basic, sums, independent,
                         list(groups.values()), conditionals, sparse_conditionals)

    def _occurring(self, s, rv: RowView, e: Expr, basic: bool) -> OccurringView:
        if basic:
            cls = classify_row(self.full, self.pub, self.lean_listed, s.properties, rv.row,
                               Witness(e, tuple(space_requirements(self.full, e))))
            kind, awaiting = cls.kind, cls.awaiting
        else:
            kind, awaiting = rv.kind, rv.awaiting
        used = self._used_theorems(e) if (kind == "witness" or self.drafts) else ()
        return OccurringView(rv, e, basic, kind, awaiting, used)

    def problem_combinations(self, s, row: str) -> list[tuple[str, str, tuple[tuple[str, bool], ...]]]:
        """The open problems that ask whether a combination of the study occurs, as (key, problem
        id, the problem's combination in study order) for each of a problem's combinations that
        is over the study's properties and contained in ``row``."""
        # (asked for every open combination of a study: the problems' combinations over the
        # study's properties are found once, each with the characters it needs of a row)
        table = self._memo_table("problem_combinations")
        prepared = table.get(s.id)
        if prepared is None:
            idx = {p: i for i, p in enumerate(s.properties)}
            prepared = table[s.id] = []
            for pid in sorted(self.c.open_problems):
                pr = self.c.open_problems[pid]
                if pr.status != "open":
                    continue
                for k, cl in enumerate(pr.combinations):
                    if not all(p in idx for p, _ in cl):
                        continue
                    key = pid if len(pr.combinations) == 1 else f"{pid}-{k + 1}"
                    prepared.append((key, pid, tuple(sorted(cl, key=lambda lit: idx[lit[0]])),
                                     [(idx[p], v) for p, v in cl]))
        return [(key, pid, lits) for key, pid, lits, wanted in prepared
                if all((row[i] == "1") == v for i, v in wanted)]

    def _used_theorems(self, e: Expr) -> tuple[str, ...]:
        """The theorems used at a witness's operator nodes, sorted."""
        if isinstance(e, SolutionExpression):
            return ()
        c = self.c
        full = self.full
        reqs_cache = self._memo_table("space_reqs")
        op_nodes = []
        ax_set: set[str] | None = None
        todo = [e]
        while todo:
            node = todo.pop()
            if isinstance(node, str):
                r = reqs_cache.get(node)
                if r is None:
                    r = reqs_cache[node] = space_requirements(full, node)
                if r:
                    if ax_set is None:
                        ax_set = set(r)
                    else:
                        ax_set.update(r)
            else:
                op_nodes.append(node)
                todo.extend(node[1])
        if not op_nodes:
            return ()
        axioms = sorted(ax_set) if ax_set else ()
        rows = [evaluate(c, node, axioms) for node in op_nodes]
        # (many examples use the same theorems: each set is sorted once)
        sets = self._memo_table("used_theorems")
        # (of every derivation of the rows, hundreds for each of thousands of examples: the
        # kernel that derived them says which, as a set of bits, without making them)
        native = theorem_bits(rows)
        if native is not None:
            ids = sets.get(native)
            if ids is None:
                raw_ids = native[1].theorem_ids(native[0])
                ids = raw_ids if type(raw_ids) is tuple else tuple(raw_ids)
                ids = sets[native] = self._theorem_sets.setdefault(ids, ids)
            return ids
        used: set[str] = set()
        for row in rows:
            used.update(row.derived_theorems())
        used.discard(None)  # (an asserted value has no theorem)
        used.discard("")
        key = frozenset(used)
        ids = sets.get(key)
        if ids is None:
            ids = tuple(sorted(used))
            ids = sets[key] = self._theorem_sets.setdefault(ids, ids)
        return ids

    def listed(self, kind: str, rid: str) -> bool:
        try:
            self.record(kind, rid)
            return True
        except SiteError:
            return False

    # ----- addressing

    def page_path(self, kind: str, rid: str | None = None) -> str:
        d = OUT_DIRS[kind]
        if rid is None:
            return f"{d}/index.html"
        if kind == "slice" and rid in self.monograph_by_slice:
            return f"{d}/{self.monograph_by_slice[rid].id}.html"
        return f"{d}/{rid}.html"

    def record(self, kind: str, rid: str):
        rec = getattr(self.c, _RECORD_TABLES[kind]).get(rid)
        if rec is None:
            raise SiteError(f"reference to unknown {kind} {rid!r}")
        return rec

    def href(self, kind: str, rid: str, fragment: str | None = None) -> str:
        rec = self.record(kind, rid)
        if kind == "space" and rec.family is not None:
            # a member of a family has no page: its section of the family's page
            return self.page_path("family", rec.family) + "#" + self.anchor(rid, fragment)
        return self.page_path(kind, rid) + (f"#{fragment}" if fragment else "")

    def is_member(self, sid: str) -> bool:
        sp = self.c.spaces.get(sid) or self.full.spaces.get(sid)
        return sp is not None and sp.family is not None

    def anchor(self, sid: str, fragment: str | None = None) -> str:
        """The id of a section of a space's own page (``p-<property>``, ``r-<result>``, ``facts-h``,
        ...): itself for a space with a page; for a member of a family, whose sections are on the
        family's page, prefixed with the member's anchor ``m-<id>`` (which alone is the member's
        section)."""
        if not self.is_member(sid):
            return fragment or ""
        return f"m-{sid}" + (f"-{fragment}" if fragment else "")

    def members(self, fid: str) -> list[str]:
        """The listed members of a family, in the order of the spaces list (one list, shared: not
        to be changed)."""
        return self._members.get(fid) or []

    @functools.cached_property
    def _members(self) -> dict[str, list[str]]:
        out: dict[str, list[str]] = {}
        for s in self.space_order:
            fam = self.c.spaces[s].family
            if fam is not None:
                out.setdefault(fam, []).append(s)
        return out

    def grouped_rows(self, spaces: Iterable[str]) -> list[tuple[str, str]]:
        """Rows of a table of spaces, with a heading row (``("family", id)``) before the first
        member of each family (``("space", id)`` rows otherwise)."""
        out: list[tuple[str, str]] = []
        seen: set[str] = set()
        for sid in spaces:
            fam = self.c.spaces[sid].family
            if fam is not None and fam not in seen:
                seen.add(fam)
                out.append(("family", fam))
            out.append(("space", sid))
        return out

    def family_value_anchor(self, vid: str) -> str:
        return f"v-{vid}"

    def family_of_value(self, key: str):
        """The family value named ``<family>/<id>`` (from the full content)."""
        fid, vid = key.split("/", 1)
        return self.full.families[fid].values[vid]

    def hypothesis_html(self, sid: str, root: str) -> Markup:
        """A member's hypothesis in words: its ``hypothesis_phrase`` ("$X$ is countably infinite"), else
        its conditions' statements joined ("$X$ is countable and $X$ is infinite")."""
        sp = self.c.spaces[sid]
        if sp.hypothesis_phrase:
            return self.renderer.inline(sp.hypothesis_phrase, sid)
        f = self.c.families[sp.family]
        parts = [self.renderer.inline(f.conditions[x].statement, f"family {f.id}") for x in sp.hypothesis]
        return _and_list(parts) if parts else Markup("no condition")

    @staticmethod
    def witness_only_html(cell: Cell) -> Markup:
        """A mark on a member's value shown for its example only, not for every space of the
        family its condition covers."""
        if not cell.witness_only:
            return Markup("")
        return Markup(' <span class="witness-only">(shown for this example only)</span>')

    def theorems_by_operator(self, theorems: Iterable[Theorem]) -> list[tuple[str, list[Theorem]]]:
        """The theorems about each construction, in the order given, the constructions in the
        order of their ids (``theorem_groups`` in ``_macros.html``): one pass over the theorems,
        where the template would make one for every construction."""
        groups: dict[str, list[Theorem]] = {}
        for t in theorems:
            if t.operator is not None:
                groups.setdefault(t.operator, []).append(t)
        return [(oid, groups[oid]) for oid in sorted(self.c.operators) if oid in groups]

    def derived_uses_html(self, cells: list[Cell], root: str) -> Markup:
        """The items of a theorem page's list of the values it gives (``theorem.html``): the
        space, and what it is shown to be, linked to the proof on the space's page."""
        link, href, predicate, draft = self.link, self.href, self.predicate, self.draft_html
        return Markup("".join(
            f'    <li>{link("space", cell.space, root)}: '
            f'<a href="{escape(root)}{escape(href("space", cell.space, "p-" + cell.property))}">'
            f'{escape(predicate(cell.property, cell.value == "true", subject="it"))}</a> {draft(cell.status)}</li>\n'
            for cell in cells))

    def witness_only_count(self, sid: str) -> int:
        return sum(1 for p in self.property_order if self.cell[(sid, p)].witness_only)

    def family_witness_only(self, fid: str) -> bool:
        return any(self.witness_only_count(s) for s in self.members(fid))

    def condition_from_family(self, sid: str, cid: str) -> bool:
        """Is the side condition established for the member ``sid`` by its family?"""
        from ..content import inherited_conditions

        return sid in self.full.spaces and cid in inherited_conditions(self.full, sid)

    def restated_condition(self, v):
        """The family condition that a family value merely restates, if any: the value's only
        condition says of the space what the value does (its ``property`` is the value's literal),
        as "countable when $X$ is countable" or "not finite when $X$ is infinite"."""
        if len(v.when) != 1:
            return None
        fc = self.full.families[v.family].conditions.get(v.when[0])
        said = (v.property, bool(v.value)) if v.property is not None else (v.condition, True)
        return fc if fc is not None and fc.property == said else None

    def restated_html(self, v) -> Markup:
        """The lead-in of a value that restates its condition: "The condition that $X$ is nonempty
        says exactly that the space is nonempty"."""
        return Markup("The condition that {} says exactly that {}.").format(
            self.when_html(v.family, v.when), self._family_value_says(v))

    def family_values_grouped(self, fid: str) -> list[tuple[str, list]]:
        """A family's values (:meth:`family_values`) in two groups: those for every space of the
        family, and those under conditions (empty groups left out)."""
        vals = self.family_values(fid)
        groups = [("For every space of the family", [v for v in vals if not v.when]),
                  ("Under conditions", [v for v in vals if v.when])]
        return [(h, vs) for h, vs in groups if vs]

    def member_label(self, sid: str) -> Markup:
        """A short label for a member, where its family's members stand side by side (the columns of
        the members table): its example's name (:meth:`arg_name`), else its example in words, with a
        capital initial; else its name."""
        sp = self.full.spaces[sid]
        if sp.example_name:
            return self.arg_name(sid)
        if sp.example:
            return self.renderer.inline(_cap(sp.example), f"space {sid}")
        return self.name("space", sid)

    def member_title(self, sid: str) -> str:
        """A member's full name and condition as plain text (a ``title``)."""
        sp = self.full.spaces[sid]
        if not sp.hypothesis and not sp.hypothesis_phrase:
            return self.plain("space", sid)
        return f"{self.plain('space', sid)}: {plain_text(hypothesis_text(self.full, sid), f'space {sid}')}"

    def family_value_heading(self, v, root: str) -> Markup:
        """A family value as a heading, saying what it states, from the property's forms (linked):
        "Not Hausdorff when $X$ is infinite", "Discrete". A value that restates its condition is
        headed by what it states alone ("Countable"), and introduced as the condition (see
        :meth:`restated_condition`)."""
        if v.property is not None:
            head = self.predicate(v.property, bool(v.value), root=root, initial=True)
        else:
            cond = self.full.conditions[v.condition]
            head = _cap_html(self.renderer.inline(cond.forms.adjective or cond.forms.noun or v.condition,
                                                  f"condition {v.condition}"))
        if v.when and self.restated_condition(v) is None:
            head = Markup("{} when {}").format(head, self.when_html(v.family, v.when))
        return head

    def family_values(self, fid: str) -> list:
        """A family's values in reading order: those for every space of the family first, then those
        under conditions, in the order of the conditions (then of the files)."""
        f = self.c.families[fid]
        order = {cid: i for i, cid in enumerate(f.conditions)}
        vals = list(f.values.values())
        return sorted(vals, key=lambda v: (bool(v.when), min((order.get(x, len(order)) for x in v.when), default=-1),
                                           vals.index(v)))

    def family_page_citations(self, kind: str, key: str, fid: str):
        """:meth:`citations` as a family's own page lists them: without the family's description,
        which is on the same page, just above."""
        own = self.href("family", fid)
        out = []
        for g, xs in self.citations(kind, key):
            xs = [x for x in xs if x.href != own]
            if xs:
                out.append((g, xs))
        return out

    def siblings(self, sid: str) -> list[str]:
        """The other listed members of a member's family (empty for any other space)."""
        fam = self.c.spaces[sid].family
        return [] if fam is None else [m for m in self.members(fam) if m != sid]

    def member_contrast(self, sid: str, root: str) -> list[tuple[str, Markup]]:
        """For a member: each other member of its family with how this one differs from it, as a
        predicate of this member ("is second countable and separable"), over the main properties where
        both values are true or false."""
        out = []
        for o in self.siblings(sid):
            items = [self._item("property", p, self.cell[(sid, p)].value == "true") for p in self.property_order
                     if self.cell[(sid, p)].value != self.cell[(o, p)].value
                     and {self.cell[(sid, p)].value, self.cell[(o, p)].value} <= {"true", "false"}]
            if items:
                out.append((o, self.predicates(items, root=root)))
        return out

    @functools.cached_property
    def _hypothesis_phrases(self) -> dict[tuple[str, frozenset[str]], str]:
        out: dict[tuple[str, frozenset[str]], str] = {}
        for sp in self.full.spaces.values():
            if sp.family and sp.hypothesis_phrase:
                out.setdefault((sp.family, frozenset(sp.hypothesis)), sp.hypothesis_phrase)
        return out

    def when_html(self, fid: str, when) -> Markup:
        """Conditions of a family in words: a member's ``hypothesis_phrase`` where its hypothesis is
        exactly these conditions ("$X$ is countably infinite"), else their statements joined."""
        f = self.full.families[fid]
        phrase = self._hypothesis_phrases.get((fid, frozenset(when))) if when else None
        if phrase is not None:
            return self.renderer.inline(phrase, f"family {fid}")
        return _and_list([self.renderer.inline(f.conditions[x].statement, f"family {fid}") for x in when])

    def family_members_table(self, fid: str) -> list[tuple[str, list[Cell], bool]]:
        """The members' rows over the main properties, each as (property, cells, whether the members
        differ in it), members in list order."""
        ms = self.members(fid)
        out = []
        for p in self.property_order:
            cells = [self.cell[(m, p)] for m in ms]
            out.append((p, cells, len({x.value for x in cells}) > 1))
        return out

    def content_url(self, rel: str) -> str | None:
        parts = rel.split("/")
        if parts[0] == "families" and len(parts) >= 3 and parts[-1].endswith(".md"):
            # a family's page, one of its values (``v-<id>``) or one of its results (``r-<id>``)
            fid = parts[1]
            if fid not in self.all.families:
                return None
            if len(parts) == 3 and parts[2] == "index.md":
                return self.href("family", fid) if fid in self.c.families else self._excluded_link(rel, "family", fid)
            if len(parts) == 4 and parts[2] in ("values", RESULTS_DIR):
                stem = parts[3][:-3]
                f = self.c.families.get(fid)
                table = "values" if parts[2] == "values" else "results"
                if f is not None and stem in getattr(f, table):
                    return self.href("family", fid, (self.family_value_anchor(stem) if table == "values"
                                                     else self.result_anchor(stem)))
                if stem in getattr(self.all.families[fid], table):
                    if (self._current_body, rel) not in self.exclusions.links:
                        self.exclusions.links.append((self._current_body, rel))
                    return EXCLUDED
            return None
        if len(parts) == 2 and parts[1].endswith(".md"):
            kind = {v: k for k, v in KIND_DIRS.items()}.get(parts[0])
            rid = parts[1][:-3]
            if rid == "index" and kind in KIND_INDEX_PAGES:
                return KIND_INDEX_PAGES[kind]
            if kind is None or kind == "space":
                return None
            if self.listed(kind, rid):
                return self.href(kind, rid)
            return self._excluded_link(rel, kind, rid)
        if len(parts) == 3 and parts[0] == "spaces" and parts[2].endswith(".md"):
            sid, stem = parts[1], parts[2][:-3]
            if sid not in self.c.spaces:
                return self._excluded_link(rel, "space", sid) if sid in self.full.spaces else None
            if stem == "index":
                return self.href("space", sid)
            if stem in self.c.spaces[sid].values:
                return self.href("space", sid, f"p-{stem}")
            if stem in self.all.spaces[sid].values:
                if (self._current_body, rel) not in self.exclusions.links:
                    self.exclusions.links.append((self._current_body, rel))
                return EXCLUDED
        if len(parts) == 4 and parts[0] == "spaces" and parts[2] == RESULTS_DIR and parts[3].endswith(".md"):
            # a result about a space: its section on the space's page
            sid, rid = parts[1], parts[3][:-3]
            if sid in self.c.spaces and rid in self.c.spaces[sid].results:
                return self.href("space", sid, self.result_anchor(rid))
            if sid in self.all.spaces and rid in self.all.spaces[sid].results:
                if (self._current_body, rel) not in self.exclusions.links:
                    self.exclusions.links.append((self._current_body, rel))
                return EXCLUDED
        return None

    @staticmethod
    def result_anchor(rid: str) -> str:
        """The id of a result's section on its space's page (values use ``p-<property>``)."""
        return f"r-{rid}"

    def _excluded_link(self, rel: str, kind: str, rid: str):
        """A body link to an item the full content has but this build does not list."""
        table = {"property": self.all.properties, "space": self.all.spaces, "theorem": self.all.theorems,
                 "operator": self.all.operators, "axiom": self.all.axioms, "slice": self.all.slices,
                 "problem": self.all.open_problems, "family": self.all.families,
                 "glossary": self.all.glossary}[kind]
        if rid not in table:
            return None
        if (self._current_body, rel) not in self.exclusions.links:
            self.exclusions.links.append((self._current_body, rel))
        return EXCLUDED

    _current_body = ""

    def source_url(self, repo_rel: str, root: str, line: int | None = None) -> str:
        if self.config.source_base_url:
            return self.config.source_base_url.rstrip("/") + "/" + repo_rel + (f"#L{line}" if line else "")
        # relative from the page (at depth given by root) to the checkout
        return root + Path(os.path.relpath(self.repo_root / repo_rel, self.out)).as_posix()

    # ----- names and links (used by templates)

    @_memo
    def name(self, kind: str, rid: str) -> Markup:
        if kind == "slice" and rid in self.monograph_by_slice:
            return Markup(escape(self.monograph_by_slice[rid].short_title))
        rec = self.record(kind, rid)
        return self.renderer.inline(rec.name, f"{kind} {rid}")

    def result_name(self, r) -> Markup:
        """A result's short title (it has no page of its own: it is a section of its space's page)."""
        return self.renderer.inline(r.name, f"result {r.key}")

    @_memo
    def plain(self, kind: str, rid: str) -> str:
        """A name as plain text, for places that cannot hold markup (the ``<title>`` element,
        ``title=`` attributes): its TeX rendered as Unicode text ($G_\\delta$ as "Gδ")."""
        if kind == "slice" and rid in self.monograph_by_slice:
            return self.monograph_by_slice[rid].short_title
        return plain_text(self.record(kind, rid).name, f"{kind} {rid}")

    def link(self, kind: str, rid: str, root: str, fragment: str | None = None, text: Any = None) -> Markup:
        if fragment is None and text is None:
            return self._plain_link(kind, rid, root)
        label = self.name(kind, rid) if text is None else text
        return Markup(f'<a href="{escape(root + self.href(kind, rid, fragment))}">{escape(label)}</a>')

    @_memo
    def _plain_link(self, kind: str, rid: str, root: str) -> Markup:
        return Markup(f'<a href="{escape(root + self.href(kind, rid))}">{escape(self.name(kind, rid))}</a>')

    def study_link_lower(self, sid: str, root: str, fragment: str | None = None) -> Markup:
        """A link to a study named inside a sentence, after "the study of": its name with a
        lower-case initial ("the study of <a>compactness and its variants</a>")."""
        name = self.name("slice", sid)
        return self.link("slice", sid, root, fragment=fragment, text=Markup(name[:1].lower()) + Markup(name[1:]))

    # ----- grammatical forms (recorded on each property and side condition: Forms)

    def forms(self, pid: str) -> Forms:
        p = self.c.properties.get(pid) or self.full.properties[pid]
        return p.forms

    def prop_phrase(self, pid: str, initial: bool = False) -> str:
        """A property named inside a sentence or a list: its recorded adjective ("first
        countable", "Lindelöf"), or its noun ("countable extent")."""
        text = self.forms(pid).mention
        return _cap(text) if initial else text

    def space_subject(self, sid: str, initial: bool = False) -> Markup:
        """A space as the subject of a sentence ("the Sorgenfrey line"): its recorded
        ``forms.subject``, else its name."""
        memo = self.__dict__.get("_space_subject_memo")
        if memo is None:
            memo = self._space_subject_memo = self._memo_table("space_subject")
        key = (sid, True) if initial else sid
        out = memo.get(key)
        if out is None:
            sp = self.full.spaces[sid]
            text = sp.subject or sp.name
            out = memo[key] = self.renderer.inline(_cap(text) if initial else text, f"space {sid}")
        return out

    def space_subject_link(self, sid: str, root: str) -> Markup:
        if sid in self.c.spaces:
            return self.link("space", sid, root, text=self.space_subject(sid))
        return self.space_subject(sid)

    # A member of a family stands for a class of spaces, but a space built from it is built from its
    # example: where a space is an argument of a construction (a construction line, a sum or product
    # in a study, a reason that names a factor), a member is named by its example's name.

    def _example_name(self, sid: str) -> str | None:
        sp = self.full.spaces.get(sid)
        return sp.example_name if sp is not None and sp.family is not None and sp.example_name else None

    def arg_subject(self, sid: str, initial: bool = False) -> Markup:
        """A space as an argument of a construction, inside a sentence ("the two-point discrete
        space"): a member's ``example_name``, else :meth:`space_subject`."""
        memo = self.__dict__.get("_arg_subject_memo")
        if memo is None:
            memo = self._arg_subject_memo = self._memo_table("arg_subject")
        key = (sid, True) if initial else sid
        out = memo.get(key)
        if out is None:
            ex = self._example_name(sid)
            if ex is None:
                out = self.space_subject(sid, initial)
            else:
                out = self.renderer.inline(_cap(ex) if initial else ex, f"space {sid}")
            memo[key] = out
        return out

    def arg_subject_link(self, sid: str, root: str, initial: bool = False) -> Markup:
        """:meth:`arg_subject`, linked to the space's page (a member's section of its family's page)."""
        if sid in self.c.spaces:
            return self.link("space", sid, root, text=self.arg_subject(sid, initial))
        return self.arg_subject(sid, initial)

    def arg_name(self, sid: str) -> Markup:
        """A space as an argument of a construction in a formula ("Two-point discrete space ×
        Sorgenfrey line"): a member's ``example_name`` without its article, with a capital initial;
        else the space's name."""
        ex = self._example_name(sid)
        if ex is None:
            return self.name("space", sid) if sid in self.c.spaces else self.full_name("space", sid)
        return self.renderer.inline(_cap(re.sub(r"^(?:the|an?)\s+", "", ex)), f"space {sid}")

    def space_requirements(self, sid: str) -> tuple[str, ...]:
        """Display assumptions inherited through named constructions as well as direct ones."""
        return space_requirements(self.full, sid)

    def _construction_template(self, op: str, is_square: bool, root: str | None, initial: bool) -> tuple:
        """Compiled operator construction template: a tuple of ``(arg_idx, first)`` or ``(None, html_str)``.
        When ``root is None``, omits the operator's link (for :meth:`expr_text`)."""
        tcache = self._memo_table("construction_tmpl")
        tkey = (op, is_square, root, initial)
        hit = tcache.get(tkey)
        if hit is not None:
            return hit
        rec = self.full.operators[op]
        template = SQUARE_OPERATORS[op] if is_square else rec.phrase_template()
        parts = _ARG_SPLIT.split(template)
        compiled: list[tuple[int | None, Any]] = []

        def inline(text: str) -> str:
            lead, core, trail = _STRIP_WS.fullmatch(text).groups()
            inner = self.renderer.inline(core, f"operator {op}") if core else ""
            return f"{escape(lead)}{inner}{escape(trail)}"

        for chunk in parts:
            m = _ARG_NUM.fullmatch(chunk)
            if m:
                compiled.append((int(m.group(1)) - 1, initial and not compiled))
                continue
            if not chunk:
                continue
            text = _cap(chunk) if initial and not compiled else chunk
            lm = _OP_NOUN.fullmatch(text) if not compiled else None
            if lm and op in self.c.operators:
                art = escape(lm.group(1)) if lm.group(1) else ""
                if root is not None:
                    piece = f"{art}{self.link('operator', op, root, text=Markup(inline(lm.group(2))))}{inline(lm.group(3))}"
                else:
                    piece = f"{art}{inline(lm.group(2))}{inline(lm.group(3))}"
                compiled.append((None, piece))
            else:
                compiled.append((None, inline(text)))
        res = tcache[tkey] = tuple(compiled)
        return res

    def construction_html(self, op: str, args, root: str, initial: bool = False) -> Markup:
        """A construction in words, from the operator's ``phrase`` (or "the <name> of ..."), its
        arguments named as arguments (:meth:`arg_subject_link`, or a nested expression), and the
        operator's noun (between the article and "of") linked to its page: "the countable power of
        the two-point discrete space", "the product of $[0, \\omega_1]$ and the convergent sequence";
        a product of a space with itself is its square (:data:`SQUARE_OPERATORS`)."""
        cache = self._memo_table("construction_html")
        key = (op, tuple(args), root, initial)
        hit = cache.get(key)
        if hit is not None:
            return hit
        is_square = op in SQUARE_OPERATORS and len(args) == 2 and args[0] == args[1]
        compiled = self._construction_template(op, is_square, root, initial)
        out: list[str] = []
        for idx, val in compiled:
            if idx is None:
                out.append(val)
            else:
                a = args[idx]
                out.append(str(self.arg_subject_link(a, root, val) if isinstance(a, str)
                               else self.expr_html(a, root, top=False, arg=True)))
        res = cache[key] = Markup("".join(out))
        return res

    def _construction_text(self, op: str, args, initial: bool = False) -> str:
        """Like :meth:`construction_html`, without any ``<a>`` links (for :meth:`expr_text`)."""
        cache = self._memo_table("construction_text")
        key = (op, tuple(args), initial)
        hit = cache.get(key)
        if hit is not None:
            return hit
        is_square = op in SQUARE_OPERATORS and len(args) == 2 and args[0] == args[1]
        compiled = self._construction_template(op, is_square, None, initial)
        out: list[str] = []
        for idx, val in compiled:
            if idx is None:
                out.append(val)
            else:
                a = args[idx]
                if isinstance(a, str):
                    out.append(str(self.arg_subject(a, val)))
                else:
                    out.append(self._expr_text_inner(a, top=False, arg=True))
        res = cache[key] = "".join(out)
        return res

    def _item(self, kind: str, rid: str, value: bool) -> tuple[Forms, bool, str, str]:
        """A literal for :meth:`predicates`: a property or side condition, with its value."""
        try:
            memo = self._item_memo
        except AttributeError:
            memo = self._item_memo = self._memo_table("item")
        key = (kind, rid, value)
        out = memo.get(key)
        if out is None:
            forms = self.full.conditions[rid].forms if kind == "condition" else self.forms(rid)
            out = memo[key] = (forms, value, kind, rid)
        return out

    def _form_html(self, item, text: str, root: str | None) -> Markup:
        _, _, kind, rid = item
        if root is None or kind != "property":
            return self.renderer.inline(text, f"{kind} {rid}")
        # (a form of a property, linked: the same in every statement that has it)
        held = self._memo_table("form_html")
        key = (rid, text, root)
        out = held.get(key)
        if out is None:
            out = held[key] = Markup(f'<a href="{escape(root + self.href("property", rid))}">'
                                     f'{self.renderer.inline(text, f"{kind} {rid}")}</a>')
        return out

    def predicates(self, items, plural: bool = False, root: str | None = None) -> Markup:
        """Several literals of one subject as one predicate, from their recorded forms: "is
        separable", "is Lindelöf and metrizable", "is separable but not second countable", "is
        separable but does not have countable extent", "is nonempty and not compact" (a side condition
        joins with "and"). Copular forms ("is <adjective>") share the verb; the others are given in full. ``items`` are (forms, value, kind, id) (:meth:`_item`);
        with ``root``, each property links to its page. Remembered by the literals (the forms are
        those of the property or side condition named): the reasons of thirty thousand values are
        a few thousand predicates of different subjects."""
        memo = self.__dict__.get("_predicates_memo")
        if memo is None:
            memo = self._predicates_memo = self._memo_table("predicates")
        n_items = len(items)
        if n_items == 1:
            x0 = items[0]
            key = (((x0[2], x0[3], x0[1]),), plural, root)
        elif n_items == 2:
            x0, x1 = items[0], items[1]
            key = (((x0[2], x0[3], x0[1]), (x1[2], x1[3], x1[1])), plural, root)
        else:
            key = (tuple((x[2], x[3], x[1]) for x in items), plural, root)
        out = memo.get(key)
        if out is None:
            out = memo[key] = self._predicates(items, plural, root)
        return out

    def _predicates(self, items, plural: bool, root: str | None) -> Markup:
        cop = "are" if plural else "is"
        pos = [x for x in items if x[1]]
        neg = [x for x in items if not x[1]]

        def adjs(xs):
            return [self._form_html(x, x[0].adjective, root) for x in xs]

        def full(xs, value):
            return [self._form_html(x, x[0].verb(value, plural), root) for x in xs]

        pos_parts, neg_parts = [], []
        cp = [x for x in pos if x[0].copular_for(True)]
        if cp:
            pos_parts.append(Markup(f"{cop} {_and_list(adjs(cp))}"))
        pos_parts += full([x for x in pos if not x[0].copular_for(True)], True)
        cn = [x for x in neg if x[0].copular_for(False)]
        if cn:
            shared = bool(cp) and len(cp) == len(pos)  # "is A but not B": the positives share the verb
            neg_parts.append(_not_list(adjs(cn)) if shared else Markup(f"{cop} {_not_list(adjs(cn))}"))
        neg_parts += full([x for x in neg if not x[0].copular_for(False)], False)
        if pos_parts and neg_parts:
            # "but" contrasts properties that hold with properties that fail; side conditions join
            # with "and" ("is nonempty and not compact"), and so does a failing property whose negation
            # reads positively ("is scattered and has at least two points")
            reads_negative = bool(cn) or any(
                " not " in f" {x[0].verb(False, plural)} " for x in neg if not x[0].copular_for(False))
            joiner = "but" if reads_negative and any(x[2] != "condition" for x in pos) else "and"
            return Markup(f"{_and_list(pos_parts)} {joiner} {_and_list(neg_parts)}")
        return _and_list(pos_parts or neg_parts)

    def clauses_html(self, groups, root: str | None = None, subject_html=None) -> Markup:
        """Literals about several subjects, as clauses joined by "and": ``groups`` is a list of
        (subject, items). Subjects with the same literals share a plural clause ("$X$ and $Y$ are
        nonempty")."""
        n_groups = len(groups)
        if n_groups == 1:
            subj, items = groups[0]
            word = subject_html(subj) if subject_html else subj
            pred = self.predicates(items, False, root)
            return Markup(f"{word} {pred}" if type(word) is Markup or isinstance(word, Markup) else f"{escape(word)} {pred}")
        if n_groups == 2:
            s0, it0 = groups[0]
            s1, it1 = groups[1]
            same = len(it0) == len(it1)
            if same:
                for a, b in zip(it0, it1):
                    if a[2] != b[2] or a[3] != b[3] or a[1] != b[1]:
                        same = False
                        break
            w0 = subject_html(s0) if subject_html else s0
            w1 = subject_html(s1) if subject_html else s1
            if type(w0) is not Markup and not isinstance(w0, Markup):
                w0 = escape(w0)
            if type(w1) is not Markup and not isinstance(w1, Markup):
                w1 = escape(w1)
            if same:
                pred = self.predicates(it0, True, root)
                return Markup(f"{w0} and {w1} {pred}")
            p0 = self.predicates(it0, False, root)
            p1 = self.predicates(it1, False, root)
            return Markup(f"{w0} {p0} and {w1} {p1}")
        merged: list[tuple[list, list]] = []
        merged_keys: list[list] = []
        for subj, items in groups:
            key = [(x[2], x[3], x[1]) for x in items]
            for idx, mkey in enumerate(merged_keys):
                if mkey == key:
                    merged[idx][0].append(subj)
                    break
            else:
                merged.append(([subj], list(items)))
                merged_keys.append(key)
        out = []
        for subjects, items in merged:
            words = [subject_html(s) if subject_html else s for s in subjects]
            pred = self.predicates(items, len(subjects) > 1, root)
            lhs = _and_list(words)
            out.append(Markup(f"{lhs} {pred}" if isinstance(lhs, Markup) else f"{escape(lhs)} {pred}"))
        return _and_list(out)

    def literal_html(self, pid: str, value: bool, root: str, initial: bool = False) -> Markup:
        phrase = self.prop_phrase(pid, initial and value)
        link = Markup('<a href="{}">{}</a>').format(root + self.href("property", pid),
                                                    self.renderer.inline(phrase, f"property {pid}"))
        if value:
            return link
        return Markup("{} {}").format("Not" if initial else "not", link)

    # ----- reasons: why a derived value holds, from the last step of its derivation

    def _step_groups(self, cell: Cell) -> list[tuple[str, list]]:
        """The premises of the last step of a derived value, by subject (a space id), for the short
        reason: the theorem's side conditions (as established for their spaces) first, then its
        premises. A side condition is left out where a premise about the same space implies it
        (``implied_by`` in ``conditions.yaml``: "is not compact" says that the space is nonempty);
        the full derivation (:meth:`step_conditions`) still lists it."""
        d = cell.derivation
        t = self.full.theorems[d.theorem]
        premises = d.premises
        if not t.conditions:
            if len(premises) == 1:
                subj, q, val = premises[0]
                return [(subj, [self._item("property", q, val)])]
            prem: dict[str, list] = {}
            for subj, q, val in dict.fromkeys(premises):
                prem.setdefault(subj, []).append(self._item("property", q, val))
            return list(prem.items())
        sp = self.full.spaces[cell.space]
        prem = {}
        lits: dict[str, set] = {}
        for subj, q, val in (premises if len(premises) <= 1 else dict.fromkeys(premises)):
            prem.setdefault(subj, []).append(self._item("property", q, val))
            lits.setdefault(subj, set()).add((q, val))
        cond_implied = self.__dict__.get("_cond_implied_by")
        if cond_implied is None:
            cond_implied = self._cond_implied_by = {
                cid: frozenset(cond.implied_by) for cid, cond in self.full.conditions.items()
            }
        conds: dict[str, list] = {}
        for role, cid in self._step_theorem_conditions(cell):
            subj = cell.space if role in (None, "result") else sp.args[int(role[3:]) - 1]
            subj_lits = lits.get(subj)
            if subj_lits is not None and not subj_lits.isdisjoint(cond_implied[cid]):
                continue
            item = self._item("condition", cid, True)
            lst = conds.get(subj)
            if lst is None:
                conds[subj] = [item]
            elif item not in lst:
                lst.append(item)
        order = list(prem) + [s for s in conds if s not in prem]
        return [(s, conds.get(s, []) + prem.get(s, [])) for s in order]

    def _step_theorem_conditions(self, cell: Cell) -> tuple[tuple[str | None, str], ...]:
        """The side conditions of the theorem of a derived value's last step that the clause it
        applies needs (:meth:`~topology_by_example.content.Theorem.clause_conditions`): none for
        the forward clause of a transfer theorem with ``forward_lean`` ("a product of Hausdorff
        spaces is Hausdorff" needs no factor to be nonempty). The clause is the one the step's
        premises (negated) and its conclusion make up, about the space and its arguments."""
        d = cell.derivation
        t = self.full.theorems[d.theorem]
        if t.kind != "transfer" or t.forward_lean is None or t.rule != "iff-all":
            return t.conditions
        sp = self.full.spaces.get(cell.space)
        if sp is None or sp.operator != t.operator:
            return t.conditions
        # Only t.clauses[0] (the forward clause) ever drops conditions in clause_conditions().
        cl0 = t.clauses[0]
        if len(d.premises) + 1 > len(cl0):
            return t.conditions
        sd = self.__dict__
        cl0_cache = sd.get("_cl0_parsed")
        if cl0_cache is None:
            cl0_cache = sd["_cl0_parsed"] = {}
        parsed = cl0_cache.get(d.theorem)
        if parsed is None:
            items: list[tuple[int, str, bool]] = []
            res_lits: list[tuple[str, bool]] = []
            max_arg = -1
            valid = True
            for r, q, v in cl0:
                if r == "result":
                    items.append((-1, q, v))
                    res_lits.append((q, v))
                elif r.startswith("arg"):
                    idx = int(r[3:]) - 1
                    if idx < 0:
                        valid = False
                        break
                    if idx > max_arg:
                        max_arg = idx
                    items.append((idx, q, v))
                else:
                    valid = False
                    break
            parsed = (valid, max_arg, tuple(items), tuple(res_lits))
            cl0_cache[d.theorem] = parsed
        valid, max_arg, items, res_lits = parsed
        args = sp.args
        if not valid or max_arg >= len(args):
            return t.conditions
        sid = cell.space
        concl_v = cell.value == "true"
        if res_lits and (cell.property, concl_v) not in res_lits and sid not in args:
            return t.conditions
        cl0_set = {(sid if idx < 0 else args[idx], q, v) for idx, q, v in items}
        step = {(s, q, not v) for s, q, v in d.premises}
        step.add((sid, cell.property, concl_v))
        if cl0_set == step:
            return ()
        return t.conditions

    def reason(self, cell: Cell) -> Markup | None:
        """Why a derived value holds, in words, from exactly the premises of the last step of its
        derivation: "because it is separable", "because it is separable but not second countable",
        "because the Sorgenfrey line is not compact" (a side condition implied by another premise is
        left out; one that is not joins with "and": "is nonempty and separable"). None for a value
        that is not derived (proved directly, independent, open)."""
        d = cell.derivation
        if d is None or d.asserted or cell.value == "independent":
            return None
        # (a value's reason is asked for wherever the value is a premise: remembered by the cell,
        # which the memo holds so that its identity stays its own)
        cells = self.__dict__.get("_cell_reason_dict")
        if cells is None:
            cells = self.__dict__["_cell_reason_dict"] = self._cell_reasons
        cid = id(cell)
        hit = cells.get(cid)
        if hit is not None and hit[0] is cell:
            return hit[1]
        out = self._reason_of(cell)
        cells[cid] = (cell, out)
        return out

    def _reason_of(self, cell: Cell) -> Markup:
        d = cell.derivation
        # A step all about the space itself, by a theorem whose side conditions are the space's,
        # reads the same for every space ("because it is separable"): by its theorem and premises.
        # Likewise any conditionless step (including transfer theorems) depends only on the theorem
        # and its premises with own-space normalized to None.
        key = None
        space, premises = cell.space, d.premises
        n_prem = len(premises)
        tid = d.theorem
        if n_prem == 1:
            p0 = premises[0]
            if p0[0] == space:
                try:
                    own = self._own_conditions
                except AttributeError:
                    own = self._own_conditions = self._memo_table("own_conditions")
                ok = own.get(tid)
                if ok is None:
                    t = self.full.theorems[tid]
                    ok = own[tid] = (t.kind != "transfer"
                                     and all(role in (None, "result") for role, _ in t.conditions))
                if ok:
                    try:
                        reasons_1 = self._reasons_1
                    except AttributeError:
                        reasons_1 = self._reasons_1 = self._memo_table("reasons_1")
                    k1 = (tid, p0[1], p0[2])
                    hit = reasons_1.get(k1)
                    if hit is not None:
                        return hit
                    out = self._reason(cell)
                    reasons_1[k1] = out
                    return out
                return self._reason(cell)
            try:
                no_cond = self._no_conditions
            except AttributeError:
                no_cond = self._no_conditions = self._memo_table("no_conditions")
            has_no_cond = no_cond.get(tid)
            if has_no_cond is None:
                has_no_cond = no_cond[tid] = not self.full.theorems[tid].conditions
            if has_no_cond:
                key = (tid, None, (p0,))
                hit = self._reasons.get(key)
                if hit is not None:
                    return hit
            out = self._reason(cell)
            if key is not None:
                self._reasons[key] = out
            return out
        if n_prem == 0:
            all_own = True
        else:
            all_own = True
            for x in premises:
                if x[0] != space:
                    all_own = False
                    break
        if all_own:
            try:
                own = self._own_conditions
            except AttributeError:
                own = self._own_conditions = self._memo_table("own_conditions")
            ok = own.get(tid)
            if ok is None:
                t = self.full.theorems[tid]
                ok = own[tid] = (t.kind != "transfer"
                                 and all(role in (None, "result") for role, _ in t.conditions))
            if ok:
                key = (tid, ()) if n_prem == 0 else (tid, tuple((q, v) for _, q, v in premises))
                hit = self._reasons.get(key)
                if hit is not None:
                    return hit
        else:
            try:
                no_cond = self._no_conditions
            except AttributeError:
                no_cond = self._no_conditions = self._memo_table("no_conditions")
            has_no_cond = no_cond.get(tid)
            if has_no_cond is None:
                has_no_cond = no_cond[tid] = not self.full.theorems[tid].conditions
            if has_no_cond:
                key = (tid, None, tuple((None if s == space else s, q, v) for s, q, v in premises))
                hit = self._reasons.get(key)
                if hit is not None:
                    return hit
        out = self._reason(cell)
        if key is not None:
            self._reasons[key] = out
        return out

    def _reasons_batch(self, entries, cell_map) -> list[Markup]:
        """Same as ``[self._reason_of(cell_map[(sid, pid)]) for sid, pid, _ in entries]``,
        hoisting memo-table lookups out of the 400k-cell loop."""
        own = self._memo_table("own_conditions")
        self._own_conditions = own
        reasons_1 = self._memo_table("reasons_1")
        self._reasons_1 = reasons_1
        no_cond = self._memo_table("no_conditions")
        self._no_conditions = no_cond
        reasons = self._reasons
        theorems = self.full.theorems
        compute = self._reason
        own_get = own.get
        r1_get = reasons_1.get
        nc_get = no_cond.get
        r_get = reasons.get
        out: list[Markup] = []
        append = out.append
        for sid, pid, _ in entries:
            cell = cell_map[(sid, pid)]
            d = cell.derivation
            premises = d.premises
            n_prem = len(premises)
            tid = d.theorem
            if n_prem == 1:
                p0 = premises[0]
                if p0[0] == sid:
                    ok = own_get(tid)
                    if ok is None:
                        t = theorems[tid]
                        ok = own[tid] = (t.kind != "transfer"
                                         and all(role in (None, "result") for role, _ in t.conditions))
                    if ok:
                        k1 = (tid, p0[1], p0[2])
                        hit = r1_get(k1)
                        if hit is None:
                            hit = reasons_1[k1] = compute(cell)
                        append(hit)
                    else:
                        append(compute(cell))
                    continue
                has_nc = nc_get(tid)
                if has_nc is None:
                    has_nc = no_cond[tid] = not theorems[tid].conditions
                if has_nc:
                    key = (tid, None, (p0,))
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    append(hit)
                else:
                    t = theorems[tid]
                    if t.forward_lean is None or t.rule != "iff-all":
                        sp_args = self.full.spaces[sid].args
                        ckey = (tid, "c", (p0,), tuple(
                            (None if r in (None, "result") else sp_args[int(r[3:]) - 1], cid)
                            for r, cid in t.conditions
                        ))
                        hit = r_get(ckey)
                        if hit is None:
                            hit = reasons[ckey] = compute(cell)
                        append(hit)
                    else:
                        append(compute(cell))
                continue
            if n_prem == 0:
                ok = own_get(tid)
                if ok is None:
                    t = theorems[tid]
                    ok = own[tid] = (t.kind != "transfer"
                                     and all(role in (None, "result") for role, _ in t.conditions))
                if ok:
                    key = (tid, ())
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    append(hit)
                else:
                    append(compute(cell))
                continue
            if n_prem == 2:
                p0, p1 = premises
                if p0[0] == sid and p1[0] == sid:
                    ok = own_get(tid)
                    if ok is None:
                        t = theorems[tid]
                        ok = own[tid] = (t.kind != "transfer"
                                         and all(role in (None, "result") for role, _ in t.conditions))
                    if ok:
                        key = (tid, ((p0[1], p0[2]), (p1[1], p1[2])))
                        hit = r_get(key)
                        if hit is None:
                            hit = reasons[key] = compute(cell)
                        append(hit)
                    else:
                        append(compute(cell))
                    continue
                all_own = False
            else:
                all_own = True
                for x in premises:
                    if x[0] != sid:
                        all_own = False
                        break
            if all_own:
                ok = own_get(tid)
                if ok is None:
                    t = theorems[tid]
                    ok = own[tid] = (t.kind != "transfer"
                                     and all(role in (None, "result") for role, _ in t.conditions))
                if ok:
                    key = (tid, ()) if n_prem == 0 else (tid, tuple((q, v) for _, q, v in premises))
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    append(hit)
                else:
                    append(compute(cell))
            else:
                has_nc = nc_get(tid)
                if has_nc is None:
                    has_nc = no_cond[tid] = not theorems[tid].conditions
                if has_nc:
                    key = (tid, None, tuple((None if s == sid else s, q, v) for s, q, v in premises))
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    append(hit)
                else:
                    t = theorems[tid]
                    if t.forward_lean is None or t.rule != "iff-all":
                        sp_args = self.full.spaces[sid].args
                        ckey = (
                            tid,
                            "c",
                            tuple((None if s == sid else s, q, v) for s, q, v in premises),
                            tuple(
                                (None if r in (None, "result") else sp_args[int(r[3:]) - 1], cid)
                                for r, cid in t.conditions
                            ),
                        )
                        hit = r_get(ckey)
                        if hit is None:
                            hit = reasons[ckey] = compute(cell)
                        append(hit)
                    else:
                        append(compute(cell))
        return out

    def _check_reasons_batch(self, entries, unique, cell_map, cap_cache, cap_html) -> int:
        """Verify every ``(sid, pid, ridx)`` in ``entries`` against ``self._reason_of(cell)``
        in a single pass without building a 600k intermediate list."""
        own = self._memo_table("own_conditions")
        self._own_conditions = own
        reasons_1 = self._memo_table("reasons_1")
        self._reasons_1 = reasons_1
        no_cond = self._memo_table("no_conditions")
        self._no_conditions = no_cond
        reasons = self._reasons
        theorems = self.full.theorems
        compute = self._reason
        own_get = own.get
        r1_get = reasons_1.get
        nc_get = no_cond.get
        r_get = reasons.get
        cap_by_id: dict[int, tuple[object, tuple[str, str]]] = {}
        ok_pairs: set[tuple[int, int]] = set()
        # Fast-path memos for the ~96% 0/1/2-premise own-space and 1-premise transfer cases: map key -> verified ridx.
        ok_r0: dict[str, int] = {}
        ok_r0_get = ok_r0.get
        ok_r1: dict[tuple[str, str, bool], int] = {}
        ok_r1_get = ok_r1.get
        ok_r1_other: dict[tuple[str, tuple[str, str, bool]], int] = {}
        ok_r1_other_get = ok_r1_other.get
        ok_r2: dict[tuple[str, str, bool, str, bool], int] = {}
        ok_r2_get = ok_r2.get
        ok_keys: dict[tuple, int] = {}
        ok_keys_get = ok_keys.get
        spaces_map = self.full.spaces

        def _verify(r, ridx: int, sid: str, pid: str) -> None:
            rid = id(r)
            pair = (rid, ridx)
            if pair in ok_pairs:
                hit = cap_by_id.get(rid)
                if hit is not None and hit[0] is r:
                    return
            hit = cap_by_id.get(rid)
            if hit is not None and hit[0] is r:
                want = hit[1]
            else:
                s = str(r)
                want = cap_cache.get(s)
                if want is None:
                    want = cap_cache[s] = (s, str(cap_html(r)))
                cap_by_id[rid] = (r, want)
            assert unique[ridx] == want, (sid, pid)
            ok_pairs.add(pair)

        for sid, pid, ridx in entries:
            cell = cell_map[(sid, pid)]
            d = cell.derivation
            premises = d.premises
            n_prem = len(premises)
            tid = d.theorem
            if n_prem == 1:
                p0 = premises[0]
                if p0[0] == sid:
                    ok = own_get(tid)
                    if ok is None:
                        t = theorems[tid]
                        ok = own[tid] = (t.kind != "transfer"
                                         and all(role in (None, "result") for role, _ in t.conditions))
                    if ok:
                        k1 = (tid, p0[1], p0[2])
                        if ok_r1_get(k1) == ridx:
                            continue
                        hit = r1_get(k1)
                        if hit is None:
                            hit = reasons_1[k1] = compute(cell)
                        _verify(hit, ridx, sid, pid)
                        ok_r1[k1] = ridx
                    else:
                        _verify(compute(cell), ridx, sid, pid)
                    continue
                has_nc = nc_get(tid)
                if has_nc is None:
                    has_nc = no_cond[tid] = not theorems[tid].conditions
                if has_nc:
                    k1o = (tid, p0)
                    if ok_r1_other_get(k1o) == ridx:
                        continue
                    key = (tid, None, (p0,))
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    _verify(hit, ridx, sid, pid)
                    ok_r1_other[k1o] = ridx
                else:
                    t = theorems[tid]
                    if t.forward_lean is None or t.rule != "iff-all":
                        sp_args = spaces_map[sid].args
                        ckey = (tid, "c", (p0,), tuple(
                            (None if r in (None, "result") else sp_args[int(r[3:]) - 1], cid)
                            for r, cid in t.conditions
                        ))
                        if ok_keys_get(ckey) == ridx:
                            continue
                        hit = r_get(ckey)
                        if hit is None:
                            hit = reasons[ckey] = compute(cell)
                        _verify(hit, ridx, sid, pid)
                        ok_keys[ckey] = ridx
                    else:
                        _verify(compute(cell), ridx, sid, pid)
                continue
            if n_prem == 0:
                if ok_r0_get(tid) == ridx:
                    continue
                ok = own_get(tid)
                if ok is None:
                    t = theorems[tid]
                    ok = own[tid] = (t.kind != "transfer"
                                     and all(role in (None, "result") for role, _ in t.conditions))
                if ok:
                    key = (tid, ())
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    _verify(hit, ridx, sid, pid)
                    ok_r0[tid] = ridx
                else:
                    _verify(compute(cell), ridx, sid, pid)
                continue
            if n_prem == 2:
                p0, p1 = premises
                if p0[0] == sid and p1[0] == sid:
                    ok = own_get(tid)
                    if ok is None:
                        t = theorems[tid]
                        ok = own[tid] = (t.kind != "transfer"
                                         and all(role in (None, "result") for role, _ in t.conditions))
                    if ok:
                        k2 = (tid, p0[1], p0[2], p1[1], p1[2])
                        if ok_r2_get(k2) == ridx:
                            continue
                        key = (tid, ((p0[1], p0[2]), (p1[1], p1[2])))
                        hit = r_get(key)
                        if hit is None:
                            hit = reasons[key] = compute(cell)
                        _verify(hit, ridx, sid, pid)
                        ok_r2[k2] = ridx
                    else:
                        _verify(compute(cell), ridx, sid, pid)
                    continue
                all_own = False
            else:
                all_own = True
                for x in premises:
                    if x[0] != sid:
                        all_own = False
                        break
            if all_own:
                ok = own_get(tid)
                if ok is None:
                    t = theorems[tid]
                    ok = own[tid] = (t.kind != "transfer"
                                     and all(role in (None, "result") for role, _ in t.conditions))
                if ok:
                    key = (tid, ()) if n_prem == 0 else (tid, tuple((q, v) for _, q, v in premises))
                    if ok_keys_get(key) == ridx:
                        continue
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    _verify(hit, ridx, sid, pid)
                    ok_keys[key] = ridx
                else:
                    _verify(compute(cell), ridx, sid, pid)
            else:
                has_nc = nc_get(tid)
                if has_nc is None:
                    has_nc = no_cond[tid] = not theorems[tid].conditions
                if has_nc:
                    key = (tid, None, tuple((None if s == sid else s, q, v) for s, q, v in premises))
                    if ok_keys_get(key) == ridx:
                        continue
                    hit = r_get(key)
                    if hit is None:
                        hit = reasons[key] = compute(cell)
                    _verify(hit, ridx, sid, pid)
                    ok_keys[key] = ridx
                else:
                    t = theorems[tid]
                    if t.forward_lean is None or t.rule != "iff-all":
                        sp_args = spaces_map[sid].args
                        ckey = (
                            tid,
                            "c",
                            tuple((None if s == sid else s, q, v) for s, q, v in premises),
                            tuple(
                                (None if r in (None, "result") else sp_args[int(r[3:]) - 1], cid)
                                for r, cid in t.conditions
                            ),
                        )
                        if ok_keys_get(ckey) == ridx:
                            continue
                        hit = r_get(ckey)
                        if hit is None:
                            hit = reasons[ckey] = compute(cell)
                        _verify(hit, ridx, sid, pid)
                        ok_keys[ckey] = ridx
                    else:
                        _verify(compute(cell), ridx, sid, pid)
        return len(entries)

    def _reason(self, cell: Cell) -> Markup:
        d = cell.derivation
        premises = d.premises
        n_prem = len(premises)
        if not self.full.theorems[d.theorem].conditions:
            if n_prem == 1:
                subj, q, val = premises[0]
                word = _IT_MARKUP if subj == cell.space else self.arg_subject(subj)
                pred_memo = self.__dict__.get("_predicates_memo")
                if pred_memo is None:
                    pred_memo = self._predicates_memo = self._memo_table("predicates")
                pkey = ((("property", q, val),), False, None)
                pred = pred_memo.get(pkey)
                if pred is None:
                    pred = pred_memo[pkey] = self._predicates((self._item("property", q, val),), False, None)
                return Markup(f"because {word} {pred}")
            if n_prem == 2:
                (s0, q0, v0), (s1, q1, v1) = premises
                if s0 != s1:
                    w0 = _IT_MARKUP if s0 == cell.space else self.arg_subject(s0)
                    w1 = _IT_MARKUP if s1 == cell.space else self.arg_subject(s1)
                    pred_memo = self.__dict__.get("_predicates_memo")
                    if pred_memo is None:
                        pred_memo = self._predicates_memo = self._memo_table("predicates")
                    if q0 == q1 and v0 == v1:
                        pkey = ((("property", q0, v0),), True, None)
                        pred = pred_memo.get(pkey)
                        if pred is None:
                            pred = pred_memo[pkey] = self._predicates((self._item("property", q0, v0),), True, None)
                        return Markup(f"because {w0} and {w1} {pred}")
                    pk0 = ((("property", q0, v0),), False, None)
                    p0 = pred_memo.get(pk0)
                    if p0 is None:
                        p0 = pred_memo[pk0] = self._predicates((self._item("property", q0, v0),), False, None)
                    pk1 = ((("property", q1, v1),), False, None)
                    p1 = pred_memo.get(pk1)
                    if p1 is None:
                        p1 = pred_memo[pk1] = self._predicates((self._item("property", q1, v1),), False, None)
                    return Markup(f"because {w0} {p0} and {w1} {p1}")
                if q0 != q1 or v0 != v1:
                    word = _IT_MARKUP if s0 == cell.space else self.arg_subject(s0)
                    pred_memo = self.__dict__.get("_predicates_memo")
                    if pred_memo is None:
                        pred_memo = self._predicates_memo = self._memo_table("predicates")
                    pkey = ((("property", q0, v0), ("property", q1, v1)), False, None)
                    pred = pred_memo.get(pkey)
                    if pred is None:
                        pred = pred_memo[pkey] = self._predicates(
                            (self._item("property", q0, v0), self._item("property", q1, v1)), False, None
                        )
                    return Markup(f"because {word} {pred}")
        groups = self._step_groups(cell)
        if not groups:
            return Markup("by the theorem “{}”").format(self.full_name("theorem", d.theorem))
        subject = lambda s: _IT_MARKUP if s == cell.space else self.arg_subject(s)  # noqa: E731
        clauses = self.clauses_html(groups, subject_html=subject)
        if all(x[2] == "condition" for _, items in groups for x in items):
            # only side conditions ("the summands are nonempty"): name the theorem, or the reason
            # would read as if being nonempty were the cause
            return Markup(f'by the theorem “{escape(self.full_name("theorem", d.theorem))}”, since {clauses}')
        return Markup(f"because {clauses}")

    def how_text(self, cell: Cell, initial: bool = False) -> Markup:
        """How a value is known, for a reader: the reason of a derived value, else "proved
        directly" ("proved separately in each case" for an independent value; "open question",
        "not determined")."""
        r = self.reason(cell)
        text = r if r is not None else Markup(self.how_word(cell)[:1].lower() + self.how_word(cell)[1:])
        return _cap_html(text) if initial else text

    def step_conditions(self, cell: Cell) -> list[tuple[str, str]]:
        """The side conditions the last step of a derived value uses, as (space id, condition id)."""
        d = cell.derivation
        if d is None or d.asserted:
            return []
        sp = self.full.spaces[cell.space]
        out = []
        for role, cid in self._step_theorem_conditions(cell):
            subj = cell.space if role in (None, "result") else sp.args[int(role[3:]) - 1]
            if (subj, cid) not in out:
                out.append((subj, cid))
        return out

    def condition_html(self, sid: str, cid: str, subject: Any) -> Markup:
        return Markup("{} {}").format(subject, self.renderer.inline(self.full.conditions[cid].forms.predicate,
                                                                   f"condition {cid}"))

    def condition_status(self, sid: str, cid: str) -> str | None:
        """The status of a side condition established for a space: recorded, or derived from its
        construction (a product of nonempty spaces is nonempty)."""
        return established_conditions(self.full, sid).get(cid)

    def condition_recorded(self, sid: str, cid: str) -> bool:
        """The space records the side condition (it is proved directly), rather than its
        construction giving it."""
        return cid in self.full.spaces[sid].conditions

    # ----- theorem statements

    def statement_html(self, t: Theorem, root: str) -> Markup:
        """The theorem's statement generated from its structured fields and the recorded forms (a
        general theorem states itself in its body: here, its name). An implication's side
        conditions join its hypotheses, and so do a single-clause transfer theorem's; another
        transfer theorem's are stated first."""
        if t.kind == "general":
            return self.name("theorem", t.id)
        if t.kind == "characterisation":
            return _mf("If {} {}, then it is homeomorphic to {}.",
                _var("X"), self.predicates(self._hypothesis_items(t), root=root),
                _or_to_list([self.space_subject_link(s, root) for s in t.spaces]))
        if t.kind == "implication":
            hyps = [self._item("condition", cid, True) for _, cid in t.conditions]
            hyps += [self._item("property", p, v) for p, v in t.hypotheses]
            x = _var("X")
            if t.conclusion is None:
                return _mf("No space {}.", self.predicates(hyps, root=root))
            return _mf("If {} {}, then it {}.",
                x, self.predicates(hyps, root=root), self.predicates([self._item("property", *t.conclusion)], root=root))
        vars_ = _variables(self.c.operators[t.operator].arity)
        by_role: dict[str, list] = {}
        for role, cid in t.conditions:
            by_role.setdefault(role, []).append(self._item("condition", cid, True))
        if t.rule is None and len(t.clauses) == 1:
            # a single clause: its side conditions join its hypotheses ("If $X$ is T₁ and has at
            # least two points, then $X^+$ is not normal")
            return self._transfer_html(t, root, by_role)
        body = self._transfer_html(t, root)
        if not t.conditions:
            return body
        result = self.operator_formula(t.operator, vars_)
        subj = lambda role: result if role == "result" else _var(vars_[int(role[3:]) - 1])  # noqa: E731
        if t.forward_lean is not None:
            # the conditions are those of the converse only: "If X and Y are Hausdorff, then X × Y is
            # Hausdorff. Conversely, if X and Y are nonempty and X × Y is Hausdorff, then X and Y are
            # Hausdorff."
            item = [self._item("property", t.rule_property, True)]
            args = _and_list([_var(v) for v in vars_])
            many = self.predicates(item, plural=len(vars_) > 1, root=root)
            fwd = _mf("If {} {}, then {} {}.", args, many, result, self.predicates(item, root=root))
            hyp = self.clauses_html(list(by_role.items()) + [("result", item)], root, subj)
            return _mf("{} Conversely, if {}, then {} {}.", fwd, hyp, args, many)
        conds = self.clauses_html(list(by_role.items()), subject_html=subj)
        return _mf("Assume that {}. {}", conds, body)

    def _hypothesis_items(self, t: Theorem) -> list:
        """An implication's or characterisation's side conditions and hypotheses, as items for
        :meth:`predicates`."""
        return ([self._item("condition", cid, True) for _, cid in t.conditions]
                + [self._item("property", p, v) for p, v in t.hypotheses])

    @functools.cached_property
    def _characterisations(self) -> list[Theorem]:
        return [t for t in self.sorted_theorems() if t.kind == "characterisation"]

    @functools.cached_property
    def _characterisations_by_space(self) -> dict[str, list[Theorem]]:
        by: dict[str, list[Theorem]] = {}
        for t in self._characterisations:
            for sid in t.spaces:
                by.setdefault(sid, []).append(t)
        return by

    def characterisations_of(self, sid: str, root: str) -> list[tuple[str, Markup]]:
        """The characterisations this build shows that list the space, each as (theorem id, a
        sentence: "Every space that has at most one point is homeomorphic to this space or to the
        empty space")."""
        ts = self._characterisations_by_space.get(sid)
        if not ts:
            return []
        out = []
        for t in ts:
            others = [Markup("this space")] + [self.space_subject_link(s, root) for s in t.spaces if s != sid]
            out.append((t.id, _mf("Every space that {} is homeomorphic to {}.",
                self.predicates(self._hypothesis_items(t), root=root), _or_to_list(others))))
        return out

    @functools.cached_property
    def _induced_by_char(self) -> dict[str, list]:
        out: dict[str, list] = {}
        for x in induced_clauses(self.c):
            out.setdefault(x.characterisation, []).append(x)
        order = self._prop_order_idx
        default = len(order)
        for xs in out.values():
            xs.sort(key=lambda x: order.get(x.property, default))
        return out

    @functools.cached_property
    def _prop_order_idx(self) -> dict[str, int]:
        return {p: i for i, p in enumerate(self.property_order + list(self.c.secondary_properties))}

    def characterisation_consequences(self, tid: str, root: str) -> Markup | None:
        """What a characterisation gives (its induced clauses in this build), as a lead sentence and
        a list grouped as the grid groups the main properties (by study), the secondary properties
        last: "The empty space and the one-point space have every property below, ... so every space
        that has at most one point has them too:", then one item per group ("<study>: it is first
        countable, ..."). None if it gives nothing."""
        t = self.c.theorems[tid]
        xs = self._induced_by_char.get(tid)
        if not xs:
            return None
        value = {x.property: x.value for x in xs}
        groups: list[tuple[Markup, list[str]]] = []
        for g, ps in self.property_groups:
            got = [p for p in ps if p in value]
            if got:
                groups.append((self.group_label(g, root), got))
        placed = {p for _, ps in groups for p in ps}
        rest = [x.property for x in xs if x.property not in placed]
        if rest:
            groups.append((Markup("Further properties"), rest))
        lead = Markup("{} {} each of the properties below, and each is preserved by homeomorphisms, so every "
                      "space that {} has them too:").format(
            _cap_html(_and_list([self.space_subject_link(s, root) for s in t.spaces])),
            "have" if len(t.spaces) > 1 else "has",
            self.predicates(self._hypothesis_items(t), root=root))
        items = Markup("").join(
            _mf("<li>{}: it {}.</li>",
                label, self.predicates([self._item("property", p, value[p]) for p in ps], root=root))
            for label, ps in groups)
        return _mf("<p>{}</p>\n<ul>{}</ul>", lead, items)

    def _transfer_html(self, t: Theorem, root: str, conditions: dict[str, list] | None = None) -> Markup:
        """A transfer theorem's clauses as sentences. A clause reads as "If <hypotheses>, then
        <conclusion>": its negative literals are the hypotheses and its positive ones the
        conclusions, except that a clause whose last literal is the only one about the result,
        and negative, reads with that literal as the conclusion and the literals about the
        arguments as hypotheses ("If $X$ is not normal, then $X^*$ is not completely normal").
        ``conditions`` (side-condition items by role) join the hypotheses of every clause."""
        op = self.c.operators[t.operator]
        vars_ = _variables(op.arity)
        result = self.operator_formula(op.id, vars_)
        if t.rule is not None:
            item = [self._item("property", t.rule_property, True)]
            one = self.predicates(item, root=root)
            many = self.predicates(item, plural=True, root=root)
            args = _and_list([_var(v) for v in vars_])
            both = "both " if op.arity == 2 else ("all of " if op.arity > 2 else "")
            if t.rule == "iff-all":
                return _mf("{} {} if and only if {}{} {}.", result, one, both, args, many) if op.arity > 1 \
                    else _mf("{} {} if and only if {} {}.", result, one, args, one)
            return _mf("If {}{} {}, then {} {}.", both, args, many, result, one) if op.arity > 1 \
                else _mf("If {} {}, then {} {}.", args, one, result, one)
        parts = []

        def subj(role: str) -> Markup:
            return result if role == "result" else _var(vars_[int(role[3:]) - 1])

        if not conditions:
            iff = self._transfer_iff_html(t, root, subj)
            if iff is not None:
                return iff
        for cl in t.clauses:
            neg = [(r, p) for r, p, v in cl if not v]
            pos = [(r, p) for r, p, v in cl if v]
            hyps: dict[str, list] = {}  # "If $X$ is Hausdorff and weakly locally compact"
            n_result = sum(1 for r, _, _ in cl if r == "result")
            if len(cl) > 1 and n_result == 1 and cl[-1][0] == "result" and not cl[-1][2]:
                for r, p, v in cl[:-1]:
                    hyps.setdefault(r, []).append(self._item("property", p, not v))
                concl = [("result", cl[-1][1], False)]
            elif not pos and len(neg) == 1:
                concl = [(neg[0][0], neg[0][1], False)]
            else:
                for r, p in neg:
                    hyps.setdefault(r, []).append(self._item("property", p, True))
                concl = [(r, p, True) for r, p in pos]
            for r, items in (conditions or {}).items():
                hyps.setdefault(r, []).extend(items)
            hyp = self.clauses_html(list(hyps.items()), root, subj)
            con = Markup(" or ").join(_mf("{} {}", subj(r), self.predicates([self._item("property", p, v)],
                                                                                    root=root)) for r, p, v in concl)
            if hyps and concl:
                parts.append(_mf("If {}, then {}.", hyp, con))
            elif concl:
                parts.append(_mf("{}.", _cap_html(con)))
            else:
                parts.append(_mf("It is never the case that {}.", hyp))
        return Markup(" ").join(parts)

    def _transfer_iff_html(self, t: Theorem, root: str, subj) -> Markup | None:
        """A transfer theorem whose clauses say "the result has P if and only if the arguments have
        Q₁, ..., Qₖ", possibly with extra hypotheses on either direction, in one or two sentences;
        None if the clauses do not have that shape. The shape: every clause has exactly one literal
        about the result; one clause (the "if" direction, "if Q₁, ..., Qₖ and H', then the result
        has P") has it positive in P's sense and every other clause (an "only if" direction, "if H
        and the result has P, then Qᵢ") negative, the "only if" clauses having the same hypotheses
        H about the arguments, each its own conclusion Qᵢ, and the Qᵢ being exactly the literals of
        the "if" clause other than H'. With H and H' empty it reads "R has P if and only if Q₁ and
        ... and Qₖ"; otherwise "If Q₁, ..., Qₖ and H', then R has P. Conversely, if H and R has P,
        then Q₁ and ... and Qₖ." Either way it says exactly what the clauses say."""
        cls = [frozenset(cl) for cl in t.clauses]
        if len(cls) < 2 or len(set(cls)) != len(cls) or any(len(cl) != len(t.clauses[i]) for i, cl in enumerate(cls)):
            return None
        if any(sum(1 for r, _, _ in cl if r == "result") != 1 for cl in cls):
            return None
        res = [next(lit for lit in cl if lit[0] == "result") for cl in cls]
        props = {(r, p) for r, p, _ in res}
        if len(props) != 1:
            return None
        for sense in (True, False):
            ifs = [i for i, lit in enumerate(res) if lit[2] == sense]
            if len(ifs) != 1:
                continue
            back = cls[ifs[0]] - {res[ifs[0]]}
            fwd = [cls[i] - {res[i]} for i in range(len(cls)) if i != ifs[0]]
            if len(fwd) == 1:
                # one "only if" clause: its conclusion is its one literal that the "if" clause negates
                concls = [frozenset(lit for lit in fwd[0] if (lit[0], lit[1], not lit[2]) in back)]
                common = fwd[0] - concls[0]
            else:
                common = frozenset.intersection(*fwd)
                concls = [f - common for f in fwd]
            if not all(len(x) == 1 for x in concls):
                continue
            qs = [next(iter(x)) for x in concls]
            negs = {(r, p, not v) for r, p, v in qs}
            if len(negs) != len(qs) or not negs <= back or (common & back) or (common & negs):
                continue
            extra = back - negs
            # each "only if" clause's Qᵢ comes first in the "if" clause's order where it can
            order = [lit for lit in t.clauses[ifs[0]] if lit in negs]
            q_lits = [(r, p, not v) for r, p, v in order]

            def groups(lits):
                by: dict[str, list] = {}
                for r, p, v in lits:
                    by.setdefault(r, []).append(self._item("property", p, v))
                return list(by.items())

            _, pid = next(iter(props))
            p_html = _mf("{} {}", subj("result"), self.predicates([self._item("property", pid, sense)],
                                                                             root=root))
            q_html = self.clauses_html(groups(q_lits), root, subj)
            if not common and not extra:
                return _mf("{} if and only if {}.", p_html, q_html)
            fwd_order = [lit for lit in t.clauses[[i for i in range(len(cls)) if i != ifs[0]][0]] if lit in common]
            extra_order = [lit for lit in t.clauses[ifs[0]] if lit in extra]
            if_hyp = self.clauses_html(groups(q_lits + [(r, p, not v) for r, p, v in extra_order]), root, subj)
            only_hyp = self.clauses_html(groups([(r, p, not v) for r, p, v in fwd_order]) +
                                         [("result", [self._item("property", pid, sense)])], root, subj)
            return _mf("If {}, then {}. Conversely, if {}, then {}.", if_hyp, p_html, only_hyp, q_html)
        return None

    def operator_formula(self, oid: str, vars_: list[str]) -> Markup:
        """The construction applied to variables, as mathematics, from the operator's ``notation``:
        $X \\sqcup Y$, $X \\times Y$, $X^{\\mathbb{N}}$."""
        op = self.c.operators[oid]
        if op.notation is not None:
            tex = re.sub(r"\{arg(\d+)\}", lambda m: vars_[int(m.group(1)) - 1], op.notation)
            return Markup(math_html(tex, False, f"operator {oid}"))
        if oid in TEX_INFIX:
            return Markup(math_html(f" {TEX_INFIX[oid]} ".join(vars_), False, f"operator {oid}"))
        return Markup("{}({})").format(op.name, Markup(", ").join(_var(x) for x in vars_))

    def shown_aliases(self, name: str, aliases) -> list[str]:
        """The aliases worth showing beside a name: those that are not merely the name spelled
        without its accents or dashes, or in another case ("Arens-Fort space" beside "Arens–Fort
        space"). The others still serve search, through the filter text and the search index."""
        def key(t: str) -> str:
            t = unicodedata.normalize("NFKD", t.lower())
            return re.sub(r"[^a-z0-9]", "", "".join(ch for ch in t if not unicodedata.combining(ch)))
        seen = {key(name)}
        out = []
        for a in aliases:
            if key(a) not in seen:
                seen.add(key(a))
                out.append(a)
        return out

    def construction_restates_name(self, sid: str) -> bool:
        """Does a built space's name merely say its construction ("Countable power of the real line")?
        Then a listing does not repeat the construction after the name."""
        sp = self.c.spaces[sid]
        words = re.sub(r"<[^>]+>", "", str(self.construction_html(sp.operator, sp.args, "")))

        def norm(t: str) -> str:
            return re.sub(r"\s+", " ", re.sub(r"^the\s+", "", html_unescape(t).strip().lower()))
        return norm(words) == norm(re.sub(r"<[^>]+>", "", str(self.name("space", sid))))

    @_memo
    def expr_html(self, e: Expr, root: str, top: bool = True, arg: bool = False) -> Markup:
        """A witness expression: a space by its name, linked; an argument of a construction (``arg``)
        by :meth:`arg_name` (a member by its example); sums and products infix ("A ⊔ B"), other
        constructions in words (:meth:`construction_html`), bracketed when not ``top``."""
        if isinstance(e, SolutionExpression):
            from ..content import parse_expr
            e = parse_expr(e.recipe)
        if isinstance(e, tuple) and e[0] == "solution":
            pid = e[1][0].upper()
            entry = self.catalogue.by_id.get(pid) if self.catalogue else None
            label = Markup("the witness for {}").format(pid)
            return Markup('<a href="{}">{}</a>').format(root + entry.page_path, label) if entry else label
        if isinstance(e, str):
            label = self.arg_name(e) if arg else None
            # a space this build does not list (an expected example) is named, not linked
            if e in self.c.spaces:
                return self.link("space", e, root, text=label)
            return label if label is not None else self.full_name("space", e)
        op, args = e
        if op in INFIX:
            parts = []
            for a in args:
                if not isinstance(a, str) and a[0] == op and op in ASSOCIATIVE:
                    parts.append(str(self.expr_html(a, root, top=True, arg=True)))  # sums and products are associative
                else:
                    parts.append(str(self.expr_html(a, root, top=False, arg=True)))
            inner = f" {INFIX[op]} ".join(parts)
            return Markup(inner if top else f"({inner})")
        words = self.construction_html(op, args, root, initial=top)
        return words if top else Markup(f"({words})")

    def _expr_text_inner(self, e: Expr, top: bool = True, arg: bool = False) -> str:
        if isinstance(e, SolutionExpression):
            from ..content import parse_expr
            e = parse_expr(e.recipe)
        if isinstance(e, tuple) and e[0] == "solution":
            pid = e[1][0].upper()
            return f"the witness for {escape(pid)}"
        if isinstance(e, str):
            label = self.arg_name(e) if arg else None
            if e in self.c.spaces:
                return str(label if label is not None else self.name("space", e))
            return str(label if label is not None else self.full_name("space", e))
        op, args = e
        if op in INFIX:
            parts = []
            for a in args:
                if not isinstance(a, str) and a[0] == op and op in ASSOCIATIVE:
                    parts.append(self._expr_text_inner(a, top=True, arg=True))
                else:
                    parts.append(self._expr_text_inner(a, top=False, arg=True))
            inner = f" {INFIX[op]} ".join(parts)
            return inner if top else f"({inner})"
        words = self._construction_text(op, args, initial=top)
        return words if top else f"({words})"

    def expr_text(self, e: Expr) -> Markup:
        """An expression without its links (for use as the text of one link), mathematics kept."""
        cache = self.__dict__.setdefault("_expr_text_cache", {})
        hit = cache.get(e)
        if hit is not None:
            return hit
        out = cache[e] = Markup(self._expr_text_inner(e, top=True, arg=False))
        return out

    def witnessed_items_html(self, sid: str, occurring: list[OccurringView], root: str) -> Markup:
        """The ``<li>`` items for a theorem page's witnessed examples list, cached per (study, row)."""
        base = f"{escape(root + self.href('slice', sid))}#c-{escape(sid)}-"
        cache = self.__dict__.setdefault("_witnessed_li_cache", {})
        items = cache.get((sid, base))
        if items is None:
            items = cache[(sid, base)] = {}
        out: list[str] = []
        append = out.append
        expr_text = self.expr_text
        for o in occurring:
            row = o.rv.row
            li = items.get(row)
            if li is None:
                li = items[row] = f'<li><a href="{base}{row}">{expr_text(o.expression)}</a></li>'
            append(li)
        return Markup("".join(out))

    # ----- status and values

    def draft_html(self, status: str | None) -> Markup:
        """Nothing for Lean-verified material; in a drafts build, a plain label on the rest."""
        if status == "lean" or not self.drafts:
            return Markup("")
        return Markup('<span class="draft-label">not yet formalised</span>')

    def mark_html(self, state: str, text: str | None = None) -> Markup:
        """The mark of a non-verified state: ``open`` or ``expected``."""
        mark, label = (OPEN_MARK, "open") if state == "open" else (EXPECTED_MARK, "expected, not yet formalised")
        return Markup('<span class="nv nv-{}"><span class="nv-mark" aria-hidden="true">{}</span> {}</span>').format(
            state, mark, text or label)

    @_memo
    def value_html(self, value: str, compact: bool = False) -> Markup:
        glyph = {"true": "✓", "false": "✗", "independent": "⊥", "unknown": "?"}[value]
        word = GRID_WORD[value]
        if compact:
            return Markup('<span class="val val-{}"><span aria-hidden="true">{}</span><span class="sr-only">{}</span></span>'
                          ).format(value, glyph, word)
        return Markup('<span class="val val-{}"><span aria-hidden="true">{}</span> {}</span>').format(value, glyph, word)

    def _conditional_proofs_aside(self) -> list[Callable[[], tuple[Any] | None]]:
        """Start making, in other processes, the derivations of the conditional values the pages
        of the spaces show (:meth:`conditional_proof_html`): each needs the rows of its space and
        of the spaces it is built from under the axioms of its case, which the processes that
        found the cases derived and this one has not. (Nothing without :func:`_aside`: a page
        then makes its own.)"""
        if not self._aside:
            return []
        keys = []
        for cell in itertools.chain(self.cells, *self.shown_facts.values()):
            if cell.cases and not (cell.value == "independent" and self.c.spaces[cell.space].values.get(cell.property)):
                sp = self.c.spaces[cell.space]
                page = self.page_path("space", cell.space) if sp.family is None else self.page_path("family", sp.family)
                keys += [(cell.space, cell.property, cs.axioms, "../" * page.count("/")) for cs in cell.cases]
        # (the proofs of a space together: they share its rows)
        part = {sid: k % CASE_PROCESSES for k, sid in enumerate(dict.fromkeys(key[0] for key in keys))}
        parts = [[key for key in keys if part[key[0]] == k] for k in range(CASE_PROCESSES)]
        return [_aside(lambda todo=todo: {key: str(self._conditional_proof(*key)) for key in todo})
                for todo in parts if todo]

    def _adopt_conditional_proofs(self) -> None:
        """Take what :meth:`_conditional_proofs_aside` started (a process that failed leaves its
        derivations to the pages, which raise what it raised)."""
        held: dict[tuple, str] = {}
        for wait in self.__dict__.pop("_proofs_aside", None) or ():
            try:
                done = wait()
            except SiteError:
                continue
            if done is not None:
                held.update(done[0])
        if held:
            self._conditional_proofs = held

    def conditional_proof_html(self, sid, pid, axioms, root):
        """The complete existing derivation of one conditional value, with proof links."""
        held = self.__dict__.get("_conditional_proofs")
        if held is not None:
            hit = held.get((sid, pid, axioms, root))
            if hit is not None:
                return Markup(hit)
        return self._conditional_proof(sid, pid, axioms, root)

    def _conditional_proof(self, sid, pid, axioms, root) -> Markup:
        from ..content import space_row

        sub_cache = self.__dict__.get("_cond_proof_sub")
        if sub_cache is None:
            sub_cache = self.__dict__["_cond_proof_sub"] = {}
        ctx_cache = sub_cache.get((axioms, root))
        if ctx_cache is None:
            ctx_cache = sub_cache[(axioms, root)] = {}

        esc_root = str(escape(root))
        theorems = self.c.theorems
        rows_by_ax = self._memo_table("cond_rows")
        rows_cache = rows_by_ax.get(axioms)
        if rows_cache is None:
            rows_cache = rows_by_ax[axioms] = {}
        subj_cache = self.__dict__.get("_cond_subj_cache")
        if subj_cache is None:
            subj_cache = self.__dict__["_cond_subj_cache"] = {}
        subj_root = subj_cache.get(root)
        if subj_root is None:
            subj_root = subj_cache[root] = {}
        pred_cache = self.__dict__.get("_cond_pred_cache")
        if pred_cache is None:
            pred_cache = self.__dict__["_cond_pred_cache"] = {}
        thm_link_cache = self.__dict__.get("_cond_thm_link_cache")
        if thm_link_cache is None:
            thm_link_cache = self.__dict__["_cond_thm_link_cache"] = {}
        thm_root = thm_link_cache.get(root)
        if thm_root is None:
            thm_root = thm_link_cache[root] = {}
        seen: set[tuple[str, str]] = set()
        seen_add = seen.add
        seen_discard = seen.discard
        ctx_get = ctx_cache.get
        rows_get = rows_cache.get
        subj_get = subj_root.get
        pred_get = pred_cache.get
        thm_get = thm_root.get

        def proof(space, prop):
            key = (space, prop)
            if key in seen:
                raise SiteError(f"cyclic conditional proof: {space}/{prop}")
            hit = ctx_get(key)
            if hit is not None:
                return hit
            row = rows_get(space)
            if row is None:
                row = rows_cache[space] = space_row(self.c, space, axioms)
            d = row.derivation(prop)
            if d is None:
                raise KeyError(prop)
            sl = subj_get(space)
            if sl is None:
                s_val = self.arg_subject_link(space, root)
                sl = subj_root[space] = str(s_val) if isinstance(s_val, Markup) else str(escape(s_val))
            pkey = (prop, d.value)
            pr = pred_get(pkey)
            if pr is None:
                p_val = self.predicate(prop, d.value, subject="")
                pr = pred_cache[pkey] = str(p_val) if isinstance(p_val, Markup) else str(escape(p_val))
            assertion = f"{sl} {pr}"
            if d.asserted:
                out = (f'{assertion} (<a href="{esc_root}{escape(self.href("space", space, "p-" + prop))}">'
                       f'the proof</a>)')
                ctx_cache[key] = out
                return out
            seen_add(key)
            try:
                prems = d.premises
                if len(prems) <= 1:
                    steps = [f"<li>{proof(subj, p)}</li>" for subj, p, _ in prems]
                else:
                    steps = [f"<li>{proof(subj, p)}</li>" for subj, p, _ in dict.fromkeys(prems)]
            finally:
                seen_discard(key)
            thm = theorems.get(d.theorem)
            if thm is not None and thm.conditions:
                branch_cell = Cell(space, prop, "true" if d.value else "false", d.status,
                                   d, False, {}, [])
                for subj, cid in self.step_conditions(branch_cell):
                    steps.append(f"<li>{escape(self.condition_html(subj, cid, self.arg_subject_link(subj, root)))}</li>")
            tl = thm_get(d.theorem)
            if tl is None:
                t_val = self.link("theorem", d.theorem, root)
                tl = thm_root[d.theorem] = str(t_val) if isinstance(t_val, Markup) else str(escape(t_val))
            out = f'{assertion} by “{tl}”<ul>{"".join(steps)}</ul>'
            ctx_cache[key] = out
            return out

        return Markup(proof(sid, pid))

    @staticmethod
    def how_word(cell: Cell) -> str:
        """Reader-facing wording for how a cell is known (the data model's asserted/derived)."""
        d = cell.derivation
        if cell.value == "independent":
            return "Proved separately in each case"
        if d is not None and d.asserted:
            return "Proved for the family" if d.family else "Proved directly"
        if d is None:
            return "Open question" if cell.explained else "Currently unknown"
        return "Follows from theorems"

    # ----- Lean: the library's reading pages, and "See it in Lean" links

    def _load_lean(self) -> None:
        """Parse the Lean library (if this build presents one) and index its declarations."""
        self.lean_modules: list[Module] = []
        self.lean_decl: collections.abc.Mapping[str, tuple[Module, Decl]] = {}  # full name -> (module, declaration)
        self.lean_module: dict[str, Module] = {}
        self.terms = {}
        self.check_anchor: dict[tuple[str, str], tuple[str, str]] = {}  # content subject -> (page, anchor)
        self.decl_uses: dict[tuple[str, str], list[tuple[Markup, str]]] = {}  # (module, anchor) -> uses
        if self.lean_dir is None:
            return
        # the real library's parsed modules are kept from one build to the next
        parse_cache = None
        if os.environ.get("TBX_SITE_CACHE", "1") != "0" and self.lean_dir == CONTENT_DIR.resolve().parent / "lean":
            parse_cache = CONTENT_DIR.resolve().parent / "work" / "site-cache" / "lean-parse.pkl"
        self.lean_modules = load_library(
            self.lean_dir, self.repo_root, parse_cache=parse_cache, release_nondef_proofs=NATIVE_LEAN_PAGES
        )
        if self.lean_modules and "_native_lib" in self.lean_modules[0].__dict__:
            lib = self.lean_modules[0].__dict__["_native_lib"][0]
            if all(m.__dict__.get("_native_lib") == (lib, i) for i, m in enumerate(self.lean_modules)):
                for m in self.lean_modules:
                    self.lean_module[m.name] = m
                self.lean_decl = _LazyDeclMap(lib, self.lean_modules, release_nondef_proofs=NATIVE_LEAN_PAGES)
                for skind, skey, mod_idx, anchor in lib.check_anchors():
                    self.check_anchor[(skind, skey)] = (self.lean_modules[mod_idx].page, anchor)
                return
        lean_decl: dict[str, tuple[Module, Decl]] = {}
        self.lean_decl = lean_decl
        for m in self.lean_modules:
            self.lean_module[m.name] = m
            is_cc = is_content_check_module(m.name)
            for d in m.decls:
                if d.name:
                    lean_decl.setdefault(d.name, (m, d))
                if is_cc and d.subject is not None:
                    self.check_anchor[d.subject] = (m.page, d.anchor)

    def _compact_lean_modules(self) -> None:
        """Present each generated check module (:data:`.lean_pages.COMPACT_PREFIX`) compactly
        (:func:`.lean_pages.compact_module`), showing in full every declaration the site links to:
        from content pages, and from the code and docstrings shown on any Lean page, including
        the compact pages themselves (until nothing more is shown)."""
        compact = {m.name: m for m in self.lean_modules
                   if m.name.startswith(COMPACT_PREFIX) and not m.certificate_mode}
        if not compact:
            return
        shown: dict[str, set[str]] = {m.page: set() for m in compact.values()}
        todo: list[tuple[str, str, tuple[str, ...]]] = []  # (text, namespace, opens) still to scan

        def show(page: str, anchor: str) -> None:
            if page in shown and anchor not in shown[page]:
                shown[page].add(anchor)
                d = anchors[page].get(anchor)
                if d is not None:
                    todo.extend((x, d.namespace, d.opens) for x in (d.statement, d.proof, d.doc) if x)

        anchors = {m.page: {d.anchor: d for d in m.decls} for m in compact.values()}
        for m in self.lean_modules:
            for item in m.items:
                if item.kind == "doc":
                    todo.append((item.text, item.namespace, item.opens))
                elif m.name in compact:
                    continue  # its declarations are scanned when shown
                elif item.kind == "context" and not m.certificate_mode:
                    todo.append((item.text, item.namespace, item.opens))
                elif item.decl is not None and (not m.certificate_mode or m.is_endpoint(item.decl)):
                    d = item.decl
                    todo.extend((x, d.namespace, d.opens) for x in (d.statement, d.proof, d.doc) if x)
        for page, anchor in [*self.lean_links.values(), *self.decl_uses]:
            show(page, anchor)
        # Identifiers that may name a declaration of a compact module: those with a part that is
        # the last part of such a name (the highlighter links a name or its longest prefix that
        # resolves, :func:`.lean_pages.highlight`; a docstring links a code span that resolves).
        last = {d.name.rsplit(".", 1)[-1] for m in compact.values() for d in m.decls if d.name}
        while todo:
            text, namespace, opens = todo.pop()
            for ident in _LEAN_IDENT.findall(text):
                parts = ident.split(".")
                if not any(p in last for p in parts):
                    continue
                for k in range(len(parts), 0, -1):
                    target = self._lean_lookup(".".join(parts[:k]), namespace, opens)
                    if target is not None:
                        if isinstance(target, tuple):
                            show(target[0].page, target[1].anchor)
                        break
        for name, m in compact.items():
            compact_module(m, shown[m.page], None if m.source_file is not None
                           else (self.repo_root / m.path).read_bytes())

    def _lean_target(self, name: str | None, subject: tuple[str, str] | None, where: str,
                     anchor_map: dict[str, tuple[str, str]] | None = None) -> tuple[str, str] | None:
        """Prefer the defining declaration, then the exact expression in the record."""
        if self.lean_dir is None:
            return None
        if name and name != "instance":
            if anchor_map is not None:
                hit = anchor_map.get(name)
                if hit is not None:
                    return hit
            elif isinstance(self.lean_decl, _LazyDeclMap):
                hit = self.lean_decl.lookup_page_anchor(name)
                if hit is not None:
                    return hit
            elif name in self.lean_decl:
                m, d = self.lean_decl[name]
                return m.page, d.anchor
        if name and name.startswith(LIBRARY + ".") and (
            (anchor_map is not None and name not in anchor_map) or (anchor_map is None and name not in self.lean_decl)
        ) and name not in self.lean_module:
            raise SiteError(f"{where}: Lean declaration {name!r} is not in the Lean library under {self.lean_dir}")
        if subject is not None and subject in self.check_anchor:
            return self.check_anchor[subject]
        if name in self.mathlib_decls:
            return None
        raise SiteError(f"{where}: missing Lean declaration or original proof field {name!r}")

    def _index_terms(self, anchor_map: dict[str, tuple[str, str]] | None = None):
        """Display original terms that do not have a local declaration page."""
        lazy = self.lean_decl if (anchor_map is None and isinstance(self.lean_decl, _LazyDeclMap)) else None
        check_anchor = self.check_anchor
        terms_map = self.terms

        def add(kind, key, term):
            if not term or (kind, key) in check_anchor:
                return
            if anchor_map is not None:
                hit = anchor_map.get(term)
                if hit is not None:
                    check_anchor[kind, key] = hit
                    return
            elif lazy is not None:
                hit = lazy.lookup_page_anchor(term)
                if hit is not None:
                    check_anchor[kind, key] = hit
                    return
            elif term in self.lean_decl:
                module, decl = self.lean_decl[term]
                check_anchor[kind, key] = module.page, decl.anchor
                return
            page = f"lean/terms/{kind}.html"
            anchor = f"{kind}-{key.replace('/', '--')}"
            terms_map.setdefault(page, {})[anchor] = (key, term)
            check_anchor[kind, key] = page, anchor

        def proof(kind, key, record):
            if record.status == "lean":
                term = record.lean_proof or record.lean
                add(kind, key, "inferInstance" if term == "instance" else term)

        c = self.c
        for group in (c.properties, c.operators, c.axioms):
            for key, record in group.items():
                add("item", key, record.lean)
        for tid, theorem in c.theorems.items():
            proof("theorem", tid, theorem)
        for sid, space in c.spaces.items():
            if space.lean:
                add("space", sid, space.lean["type"])
            for pid, value in space.values.items():
                key = f"{sid}/{pid}"
                if value.value == "independent":
                    for k, case in enumerate(value.cases, 1):
                        proof("case", f"{key}/{k}", case)
                else:
                    proof("value", key, value)
            for result in space.results.values():
                add("result", result.key, result.lean)
        for fid, family in c.families.items():
            if family.lean:
                add("family", fid, family.lean["space"])
            for v in family.values.values():
                proof("family-value", v.key, v)
            for result in family.results.values():
                add("result", result.key, result.lean)

    def _resolve_lean_links(self) -> None:
        """Every "See it in Lean" target of the listed content, computed once (so that a missing
        declaration fails the build before any page is written), with the uses of each declaration."""
        self.lean_links: dict[tuple[str, str], tuple[str, str]] = {}
        if self.lean_dir is None:
            return
        c = self.c

        lazy_decl = self.lean_decl if isinstance(self.lean_decl, _LazyDeclMap) else None
        anchor_map: dict[str, tuple[str, str]] | None = None
        if lazy_decl is not None:
            # Batch-resolve every declaration name referenced by `_index_terms` and
            # `_resolve_lean_links` in a single Rust FFI call instead of ~30,000 individual lookups.
            needed: set[str] = set()
            for group in (c.properties, c.operators, c.axioms):
                for rec in group.values():
                    if rec.lean:
                        needed.add(rec.lean)
            for t in c.theorems.values():
                if t.status == "lean":
                    if t.lean:
                        needed.add(t.lean)
                    if t.lean_proof:
                        needed.add(t.lean_proof)
            for sp in c.spaces.values():
                if sp.lean and sp.lean.get("type"):
                    needed.add(sp.lean["type"])
                for v in sp.values.values():
                    if v.value == "independent":
                        for cs in v.cases:
                            if cs.status == "lean":
                                if cs.lean:
                                    needed.add(cs.lean)
                                if cs.lean_proof:
                                    needed.add(cs.lean_proof)
                    elif v.status == "lean":
                        if v.lean:
                            needed.add(v.lean)
                        if v.lean_proof:
                            needed.add(v.lean_proof)
                for r in sp.results.values():
                    if r.lean:
                        needed.add(r.lean)
            for f in c.families.values():
                if f.lean and f.lean.get("space"):
                    needed.add(f.lean["space"])
                for v in f.values.values():
                    if v.status == "lean":
                        if v.lean:
                            needed.add(v.lean)
                        if v.lean_proof:
                            needed.add(v.lean_proof)
                for r in f.results.values():
                    if r.lean:
                        needed.add(r.lean)
            needed.discard("instance")
            needed.add("inferInstance")
            anchor_map = lazy_decl.lookup_page_anchors_batch(needed)

        self._index_terms(anchor_map)

        seen_uses: dict[tuple[str, str], set[tuple[Markup, str]]] = {}

        pred_phrase = self._predicate_phrase
        pred_cache: dict[tuple[str, bool], str] = {}
        lean_target = self._lean_target
        decl_uses = self.decl_uses
        lean_links = self.lean_links

        def add(key, target, label: Markup, href: str) -> None:
            if target is None:
                return
            lean_links[key] = target
            pair = (label, href)
            lst = decl_uses.get(target)
            if lst is None:
                decl_uses[target] = [pair]
                return
            seen = seen_uses.get(target)
            if seen is None:
                if len(lst) < 4:
                    if pair not in lst:
                        lst.append(pair)
                else:
                    seen = seen_uses[target] = set(lst)
                    if pair not in seen:
                        seen.add(pair)
                        lst.append(pair)
            elif pair not in seen:
                seen.add(pair)
                lst.append(pair)

        def cached_pred(pid: str, pos: bool) -> str:
            pk = (pid, pos)
            hit = pred_cache.get(pk)
            if hit is None:
                hit = pred_cache[pk] = pred_phrase(pid, pos, None, "singular", True)
            return hit

        for tid, t in c.theorems.items():
            if t.status == "lean":
                add(("theorem", tid), lean_target(t.lean, ("theorem", tid), f"theorem {tid}", anchor_map),
                    Markup(f"Theorem: {self.name('theorem', tid)}"), f"theorems/{tid}.html")
        for sid, sp in c.spaces.items():
            if sp.lean:
                typ, mod = sp.lean.get("type"), sp.lean.get("module")
                if anchor_map is not None and typ and (hit := anchor_map.get(typ)) is not None:
                    target = hit
                elif lazy_decl is not None and anchor_map is None and typ and (hit := lazy_decl.lookup_page_anchor(typ)) is not None:
                    target = hit
                elif lazy_decl is None and typ in self.lean_decl:
                    target = (self.lean_decl[typ][0].page, self.lean_decl[typ][1].anchor)
                elif mod in self.lean_module:
                    target = (self.lean_module[mod].page, "")
                else:
                    target = lean_target(None, ("space", sid), f"space {sid}", anchor_map)
                add(("space", sid), target, Markup(f"Space: {self.name('space', sid)}"), self.href("space", sid))
            sp_subj_esc = None
            sp_prop_prefix = None
            for pid, v in sp.values.items():
                if v.value == "independent":
                    for k, cs in enumerate(v.cases, start=1):
                        if cs.status == "lean":
                            if sp_subj_esc is None:
                                sp_subj_esc = escape(self.space_subject(sid, initial=True))
                                sp_prop_prefix = (f"{self.href('space', sid)}-p-" if sp.family is not None
                                                  else f"{self.href('space', sid)}#p-")
                            key = f"{sid}/{pid}/{k}"
                            pred = f"{sp_subj_esc} {cached_pred(pid, bool(cs.value))}"
                            axs = ", ".join(str(self.axiom_literal_markup(a)) for a in cs.axioms)
                            add(("case", key), lean_target(cs.lean, ("case", key), f"spaces/{sid}/{pid} case {k}", anchor_map),
                                Markup(f"{pred} (assuming {axs})"),
                                f"{sp_prop_prefix}{pid}")
                elif v.status == "lean":
                    if sp_subj_esc is None:
                        sp_subj_esc = escape(self.space_subject(sid, initial=True))
                        sp_prop_prefix = (f"{self.href('space', sid)}-p-" if sp.family is not None
                                          else f"{self.href('space', sid)}#p-")
                    phrase = cached_pred(pid, v.bool_value is not False)
                    add(("value", f"{sid}/{pid}"),
                        lean_target(v.lean, ("value", f"{sid}/{pid}"), f"spaces/{sid}/{pid}", anchor_map),
                        Markup(f"{sp_subj_esc} {phrase}"),
                        f"{sp_prop_prefix}{pid}")
            for r in sp.results.values():
                if r.status == "lean":
                    add(("result", r.key), lean_target(r.lean, ("result", r.key), f"spaces/{r.key}", anchor_map),
                        Markup(f"{self.name('space', sid)}: {self.result_name(r)}"),
                        self.href("space", sid, self.result_anchor(r.id)))
        for fid, f in c.families.items():
            if f.lean is None:
                continue
            mod = f.lean.get("module")
            target = ((self.lean_module[mod].page, "") if mod in self.lean_module
                      else lean_target(None, ("family", fid), f"family {fid}", anchor_map))
            add(("family", fid), target, Markup(f"Family: {self.name('family', fid)}"), self.href("family", fid))
            for v in f.values.values():
                if v.status == "lean":
                    add(("family-value", v.key), lean_target(v.lean, ("family-value", v.key), f"families/{v.key}", anchor_map),
                        Markup(f"{self.name('family', fid)}: {self.family_value_phrase(v)}"),
                        self.href("family", fid, self.family_value_anchor(v.id)))
            for r in f.results.values():
                if r.status == "lean":
                    add(("result", r.key), lean_target(r.lean, ("result", r.key), f"families/{r.key}", anchor_map),
                        Markup(f"{self.name('family', fid)}: {self.result_name(r)}"),
                        self.href("family", fid, self.result_anchor(r.id)))
        for sid, sp in c.spaces.items():
            if sp.family is None:
                continue
            # a value taken from the family: its check for every parameter of the member's hypothesis
            for p, fv in inherited_values(c, sid).items():
                if fv.status == "lean" and ("family-value", fv.key) in self.lean_links:
                    add(("value", f"{sid}/{p}"), self.lean_links["family-value", fv.key],
                        self.predicate(p, fv.value, subject=self.space_subject(sid, initial=True)),
                        self.href("space", sid, f"p-{p}"))
        for pid, p in c.properties.items():
            if p.lean and ("item", pid) in self.check_anchor:
                add(("property", pid), self._lean_target(None, ("item", pid), f"property {pid}"),
                    Markup("Property: {}").format(self.name("property", pid)), self.href("property", pid))
        for aid, a in c.axioms.items():
            if a.lean and ("item", aid) in self.check_anchor:
                add(("axiom", aid), self._lean_target(None, ("item", aid), f"axiom {aid}"),
                    Markup("Axiom: {}").format(self.name("axiom", aid)), self.href("axiom", aid))
        for oid, o in c.operators.items():
            if o.lean and ("item", oid) in self.check_anchor:
                add(("operator", oid), self._lean_target(None, ("item", oid), f"operator {oid}"),
                    Markup("Operator: {}").format(self.name("operator", oid)), self.href("operator", oid))
        for sid, s in c.slices.items():
            lean = s.lean if isinstance(s.lean, dict) else None
            if not lean:
                continue
            labels = {"correctness": "The correctness of the decision procedure for {}",
                      "completeness": "The completeness of the decision procedure for {}",
                      "count": "The number of combinations of {} that occur"}
            labels.update({"coverage": "The candidate cover of {}", "bounds": "Bounds for the number of combinations of {}"})
            roles = ("correctness", "coverage", "bounds") if s.sparse is not None else ("correctness", "completeness", "count")
            for role in roles:
                name = lean.get(role)
                if role == "count" and name is None:
                    continue
                if name not in self.lean_decl:
                    raise SiteError(f"slice {sid}: Lean declaration {name!r} ({role}) is not in the Lean library")
                m, d = self.lean_decl[name]
                add(("slice-" + role, sid), (m.page, d.anchor),
                    Markup(labels[role]).format(self.name("slice", sid)), self.href("slice", sid))
            for k, cr in enumerate(s.conditional, start=1):
                assuming = Markup(", ").join(self.axiom_literal_markup(a) for a in cr.axioms)
                for role, name in (("completeness", cr.completeness), ("count", cr.count)):
                    if name is None:
                        continue
                    if name not in self.lean_decl:
                        raise SiteError(f"slice {sid}: Lean declaration {name!r} (conditional {role}) is not in the "
                                        "Lean library")
                    m, d = self.lean_decl[name]
                    what = "Which combinations of {} occur" if role == "completeness" else \
                        "The number of combinations of {} that occur"
                    add((f"slice-conditional-{role}", f"{sid}/{k}"), (m.page, d.anchor),
                        Markup(what + " (assuming {})").format(self.name("slice", sid), assuming),
                        self.href("slice", sid, f"conditional-{sid}"))
        for pid, pr in c.open_problems.items():
            for k, x in enumerate(pr.lean, start=1):
                if x.declaration not in self.lean_decl:
                    raise SiteError(f"problem {pid}: Lean declaration {x.declaration!r} is not in the Lean library")
                m, d = self.lean_decl[x.declaration]
                add(("problem-lean", f"{pid}/{k}"), (m.page, d.anchor),
                    Markup("Problem: {}").format(self.name("problem", pid)), self.href("problem", pid, "proved"))

    def lean_href(self, kind: str, rid: str, root: str) -> str | None:
        """Where "See it in Lean" goes for a content item (``kind`` theorem, space, value
        (``rid`` "space/property"), case (of an independent value, ``rid`` "space/property/k",
        counting from 1), result (``rid`` "space/result"), property, operator,
        slice-correctness, slice-completeness)."""
        t = self.lean_links.get((kind, rid))
        if t is None:
            return None
        page, anchor = t
        return root + page + (f"#{fragment(anchor)}" if anchor else "")

    def see_lean(self, kind: str, rid: str, root: str, text: str = "See it in Lean") -> Markup:
        href = self.lean_href(kind, rid, root)
        if href is None:
            return Markup("")
        return Markup(f'<a class="see-lean" href="{escape(href)}">{escape(text)}</a>')

    def predicate(self, pid: str, value: bool, subject: Any = None, root: str | None = None,
                  initial: bool = False, form: str = "singular") -> Markup:
        # the few fixed subjects ("it", "this space", none) are asked for again and again
        if subject is None or (type(subject) is str and len(subject) < 16):
            return self._predicate_fixed(pid, value, subject, root, initial, form)
        return self._predicate(pid, value, subject, root, initial, form)

    @_memo
    def _predicate_fixed(self, pid, value, subject, root, initial, form) -> Markup:
        return self._predicate(pid, value, subject, root, initial, form)

    @_memo
    def _predicate_phrase(self, pid: str, value: bool, root: str | None, form: str, has_subject: bool) -> Markup:
        if form not in ("singular", "plural"):
            raise ValueError(f"unknown form {form!r}")
        f = self.forms(pid)
        if not has_subject and form == "singular" and f.adjective:
            text = f.adjective if value else f"not {f.adjective}"
        else:
            text = f.verb(value, plural=form == "plural")
        phrase = self.renderer.inline(text, f"property {pid}")
        if root is not None:
            phrase = Markup(f'<a href="{escape(root + self.href("property", pid))}">{phrase}</a>')
        return phrase

    def _predicate(self, pid: str, value: bool, subject: Any, root: str | None, initial: bool,
                   form: str) -> Markup:
        """A property as a predicate of a space, from its recorded forms: "is (not) compact",
        "satisfies (does not satisfy) the countable chain condition". With ``subject``, the clause
        starts with it; without one, the predicate stands alone, as the adjective where there is
        one ("Compact", "Not regular") and else in full ("Has countable extent"). With ``root``, the
        phrase links to the property's page. ``form`` "plural" gives the predicate for a plural
        subject ("are compact", "have countable extent")."""
        has_subject = subject is not None
        phrase = self._predicate_phrase(pid, value, root, form, has_subject)
        if has_subject and subject != "":
            return Markup(f"{escape(subject)} {phrase}")
        return _cap_html(phrase) if initial else phrase

    # Lean pages

    def lean_resolver(self, root: str):
        """Identifier -> URL, for highlighting code on a page at depth ``root``."""
        resolvers = self.__dict__.setdefault("_lean_resolvers", {})
        res = resolvers.get(root)
        if res is not None:
            return res
        frag_cache: dict[str, str] = {}
        decls = self.lean_decl
        if isinstance(decls, _LazyDeclMap):
            pa_cache = self.__dict__.setdefault("_lean_lookup_pa_cache", {})
            ml_pa_cache = self.__dict__.setdefault("_lean_lookup_ml_cache", {})
            prefix_cache = self.__dict__.setdefault("_lean_prefix_cache", {})
            tail_info = self.__dict__.get("_lean_tail_info")
            if tail_info is None:
                lib_tails = decls.decl_tails()
                if lib_tails is not None:
                    ml_tails = frozenset(k.rsplit(".", 1)[-1] for k in self.mathlib_decls)
                    ml_roots = frozenset(k.split(".", 1)[0] for k in self.mathlib_decls if "." in k)
                    all_tails = lib_tails | ml_tails
                    tail_info = self.__dict__["_lean_tail_info"] = (lib_tails, ml_tails, ml_roots, all_tails)
            if tail_info is not None:
                lib_tails, ml_tails, ml_roots, all_tails = tail_info
            else:
                lib_tails = ml_tails = ml_roots = all_tails = None
            lookup_pa = decls.lookup_page_anchor
            mathlib_get = self.mathlib_decls.get
            mathlib_url = self.mathlib_module_url
            _miss = object()

            def resolve(ident: str, namespace: str, opens: tuple[str, ...]) -> str | None:
                tail = ident.rsplit(".", 1)[-1] if "." in ident else ident
                if all_tails is not None and tail not in all_tails:
                    return None
                # Fast path: identifier tail is only in Mathlib (never in library decls) and the
                # current namespace root is not a Mathlib namespace (e.g. TopologyByExample.*).
                # Result then depends only on (ident, opens), hitting O(1) across all Lean modules.
                if (
                    lib_tails is not None
                    and tail not in lib_tails
                    and not ident.startswith("_root_.")
                    and (not namespace or namespace.split(".", 1)[0] not in ml_roots)
                ):
                    mkey = (ident, opens)
                    mtarget = ml_pa_cache.get(mkey, _miss)
                    if mtarget is _miss:
                        mtarget = None
                        for o in reversed(opens):
                            if o.split(".", 1)[0] in ml_roots:
                                hit = mathlib_get(f"{o}.{ident}")
                                if hit is not None:
                                    url = mathlib_url(hit.module)
                                    if url:
                                        mtarget = url
                                        break
                        if mtarget is None:
                            hit = mathlib_get(ident)
                            if hit is not None:
                                url = mathlib_url(hit.module)
                                if url:
                                    mtarget = url
                        ml_pa_cache[mkey] = mtarget
                    return mtarget
                key = (ident, namespace, opens)
                target = pa_cache.get(key, _miss)
                if target is _miss:
                    if ident.startswith("_root_."):
                        bare = ident[7:]
                        target = lookup_pa(bare) if (lib_tails is None or tail in lib_tails) else None
                        if target is None and (ml_tails is None or tail in ml_tails):
                            hit = mathlib_get(bare)
                            if hit is not None:
                                target = mathlib_url(hit.module) or None
                    else:
                        pkey = (namespace, opens)
                        prefixes = prefix_cache.get(pkey)
                        if prefixes is None:
                            ns = namespace.split(".") if namespace else []
                            prefixes = tuple(
                                [".".join(ns[:k]) + "." for k in range(len(ns), 0, -1)]
                                + [f"{o}." for o in reversed(opens)]
                                + [""]
                            )
                            prefix_cache[pkey] = prefixes
                        target = None
                        if lib_tails is None or tail in lib_tails:
                            for pre in prefixes:
                                hit = lookup_pa(pre + ident if pre else ident)
                                if hit is not None:
                                    target = hit
                                    break
                        if target is None and (ml_tails is None or tail in ml_tails):
                            for pre in prefixes:
                                if pre and ml_roots is not None and pre.split(".", 1)[0] not in ml_roots:
                                    continue
                                hit = mathlib_get(pre + ident if pre else ident)
                                if hit is not None:
                                    url = mathlib_url(hit.module)
                                    if url:
                                        target = url
                                        break
                    if isinstance(target, tuple):
                        page, anchor = target
                        f = frag_cache.get(anchor)
                        if f is None:
                            f = frag_cache[anchor] = fragment(anchor)
                        target = (page + "#" + f,)
                    pa_cache[key] = target
                if isinstance(target, tuple):
                    return root + target[0]
                return target

            if all_tails is not None:
                resolve._all_tails = all_tails  # type: ignore[attr-defined]
        else:
            lookup = self._lean_lookup

            def resolve(ident: str, namespace: str, opens: tuple[str, ...]) -> str | None:
                target = lookup(ident, namespace, opens)
                if isinstance(target, tuple):
                    m, d = target
                    f = frag_cache.get(d.anchor)
                    if f is None:
                        f = frag_cache[d.anchor] = fragment(d.anchor)
                    return root + m.page + "#" + f
                return target

        resolvers[root] = resolve
        return resolve

    def _lean_lookup(self, ident: str, namespace: str, opens: tuple[str, ...]) -> tuple[Module, Decl] | str | None:
        """What an identifier in code at ``namespace`` with ``opens`` names: our declaration
        (module, declaration), else the URL of a Mathlib declaration's module, else None."""
        cache = self.__dict__.setdefault("_lean_lookup_cache", {})
        key = (ident, namespace, opens)
        if key in cache:
            return cache[key]
        decls, mathlib = self.lean_decl, self.mathlib_decls
        if ident.startswith("_root_."):
            cands = (ident[len("_root_."):],)
        else:
            ns = namespace.split(".") if namespace else []
            cands = [".".join(ns[:k] + [ident]) for k in range(len(ns), 0, -1)]
            cands += [f"{o}.{ident}" for o in reversed(opens)] + [ident]
        res: tuple[Module, Decl] | str | None = None
        for x in cands:
            hit = decls.get(x)
            if hit is not None:
                res = hit
                break
        if res is None:
            for x in cands:
                hit = mathlib.get(x)
                if hit is not None:
                    url = self.mathlib_module_url(hit.module)
                    if url:
                        res = url
                        break
        cache[key] = res
        return res

    def lean_code(self, code: str, root: str, namespace: str, opens: tuple[str, ...], self_href: str | None = None) -> Markup:
        if NATIVE_HIGHLIGHT:
            out = self._native_highlighter.highlight(code, root, namespace, list(opens), self_href)
            if out is not None:
                return Markup(out)
        return highlight(code, self.lean_resolver(root), namespace, opens, self_href)

    def _native_decls_arg(self):
        if isinstance(self.lean_decl, _LazyDeclMap):
            return (self.lean_decl._lib, [m.page for m in self.lean_decl._modules])
        return self.lean_decl_hrefs

    @functools.cached_property
    def _native_highlighter(self):
        """The Rust port of :func:`highlight`'s fast path, with :meth:`_lean_lookup`'s tables:
        each of our declarations' page and fragment, and each Mathlib declaration's URL."""
        mathlib = {}
        for name, hit in self.mathlib_decls.items():
            url = self.mathlib_module_url(hit.module)
            if url:
                mathlib[name] = url
        return _query.LeanHighlighter(sorted(_FAST_WORD_KWS), sorted(_FAST_ERR_KWS), list(FAST_OPS),
                                      self._native_decls_arg(), mathlib)

    @property
    def lean_decl_hrefs(self) -> dict[str, str]:
        """Each of our declarations' page and fragment, below the root, by its full name (made
        once: the native highlighter and the native renderer of the Lean pages each copy it)."""
        held = self.__dict__.get("_lean_decl_hrefs")
        if held is None:
            if isinstance(self.lean_decl, _LazyDeclMap):
                held = self.lean_decl.decl_hrefs()
            else:
                pages: dict[int, str] = {}
                native_fn = getattr(_query, "lean_decl_hrefs", None)
                if native_fn is not None:
                    items = []
                    for name, (m, d) in self.lean_decl.items():
                        page = pages.get(id(m))
                        if page is None:
                            page = pages[id(m)] = m.page + "#"
                        items.append((name, page, d.anchor))
                    held = native_fn(items)
                else:
                    held = {}
                    for name, (m, d) in self.lean_decl.items():
                        page = pages.get(id(m))
                        if page is None:
                            page = pages[id(m)] = m.page + "#"
                        held[name] = page + fragment(d.anchor)
            self.__dict__["_lean_decl_hrefs"] = held
        return held

    _LEAN_DOC_BIB_RE = re.compile(r"\[([^\]\[]+)\]\[[\w-]+\]")
    _LEAN_DOC_TOP_H1_RE = re.compile(r"^\s*#\s+.+\n?")
    _LEAN_DOC_H1_RE = re.compile(r"<(/?)h1>")
    _LEAN_DOC_H12_RE = re.compile(r"<(/?)h[12]>")
    _LEAN_DOC_H36_RE = re.compile(r"<(/?)h[3-6]>")
    _LEAN_DOC_IDENT_RE = re.compile(r"[^\s()\[\]{}:,]+")
    _LEAN_DOC_CODE_RE = re.compile(r"<code>([^<]*)</code>")

    def lean_doc(self, text: str, root: str, namespace: str = "", opens: tuple[str, ...] = (), top: bool = False) -> Markup:
        """A Lean docstring as prose: Markdown, mathematics typeset, identifiers in code linked.
        For a module's first docstring (``top``), its title heading is dropped (it is the page's
        title); in later module docstrings, headings become section headings."""
        if "][" in text:
            text = self._LEAN_DOC_BIB_RE.sub(r"\1", text)  # [text][bibkey]: no bibliography here
        if top and "#" in text:
            text = self._LEAN_DOC_TOP_H1_RE.sub("", text, count=1)
        html = str(self.renderer.markdown(text, f"Lean docstring ({namespace or 'root'})"))
        if "<h" in html:
            if top:
                html = self._LEAN_DOC_H1_RE.sub(r"<\1h2>", html)
            else:
                html = self._LEAN_DOC_H12_RE.sub(r"<\1h2>", html)
                html = self._LEAN_DOC_H36_RE.sub(r"<\1h3>", html)
        if "<code>" not in html:
            return Markup(html)
        resolve = self.lean_resolver(root)
        ident_fullmatch = self._LEAN_DOC_IDENT_RE.fullmatch

        def link(m: re.Match) -> str:
            inner = m.group(1)
            ident = html_unescape(inner) if "&" in inner else inner
            if ident_fullmatch(ident):
                href = resolve(ident, namespace, opens)
                if href:
                    return f'<a href="{escape(href)}"><code>{inner}</code></a>'
            return m.group(0)

        return Markup(self._LEAN_DOC_CODE_RE.sub(link, html))

    def lean_doc_plain(self, text: str) -> str:
        """A one-line Lean docstring fragment (a module title) as plain text, for the ``<title>``
        element: code spans without their backticks, mathematics as Unicode text."""
        return plain_text(re.sub(r"`([^`]*)`", r"\1", text), "Lean docstring")

    def lean_doc_inline(self, text: str, root: str) -> Markup:
        """A one-line Lean docstring fragment (a module title or summary) as inline prose."""
        html = str(self.lean_doc(text, root))
        return Markup(re.sub(r"^<p>(.*)</p>$", r"\1", html.strip(), flags=re.S))

    @staticmethod
    def fragment(anchor: str) -> str:
        return fragment(anchor)

    @staticmethod
    def show_body_inline(d: Decl) -> bool:
        """A short definition is shown whole; proofs (and long definitions) are collapsed."""
        return d.kind in ("def", "abbrev", "opaque") and (d.proof or "").count("\n") <= 3

    def module_import(self, name: str, root: str) -> Markup:
        if name in self.lean_module:
            return Markup('<a href="{}">{}</a>').format(root + self.lean_module[name].page, name)
        url = self.mathlib_module_url(name)
        if url:
            return Markup('<a href="{}">{}</a>').format(url, name)
        return Markup("{}").format(name)

    def modules_by_role(self) -> list[tuple[str, list[Module]]]:
        return [(label, [m for m in self.lean_modules if m.role == role]) for role, label in ROLES
                if any(m.role == role for m in self.lean_modules)]

    def modules_by_role_keyed(self) -> list[tuple[str, str, list[Module]]]:
        return [(role, label, [m for m in self.lean_modules if m.role == role]) for role, label in ROLES
                if any(m.role == role for m in self.lean_modules)]

    def has_lean_role(self, role: str) -> bool:
        return any(m.role == role for m in self.lean_modules)

    @functools.cached_property
    def textbooks(self) -> list[dict[str, Any]]:
        """Tier-2 formalised textbooks under ``lean/Textbooks/*/manifest.yaml`` when the full
        Lean library is loaded."""
        if not self.lean_modules:
            return []
        tb_root = self.repo_root / "lean" / "Textbooks"
        if not tb_root.is_dir():
            return []
        out: list[dict[str, Any]] = []
        base = self.config.source_base_url.rstrip("/") if self.config.source_base_url else ""
        for yml in sorted(tb_root.glob("*/manifest.yaml")):
            meta = safe_load_yaml(yml.read_text(encoding="utf-8")) or {}
            book_dir = yml.parent
            lean_files = sorted(book_dir.rglob("*.lean"))
            loc = sum(len(f.read_text(encoding="utf-8").splitlines()) for f in lean_files)
            rel_dir = book_dir.relative_to(self.repo_root).as_posix()
            prov = meta.get("provenance") or {}
            out.append({
                "id": str(meta.get("id", book_dir.name)),
                "name": str(meta.get("name", book_dir.name)),
                "lean_lib": str(meta.get("lean_lib", book_dir.name)),
                "files": len(lean_files),
                "lines": loc,
                "origin": str(prov.get("origin", "")).strip(),
                "rel_dir": rel_dir,
                "source_url": f"{base}/{rel_dir}" if base else None,
            })
        return out

    @staticmethod
    def _clean_tex_heading(raw: str) -> str:
        """Convert a TeX ``\\part`` or ``\\chapter`` argument into clean plain text."""
        text = re.sub(r"\\texorpdfstring\{[^{}]*\}\{([^{}]*)\}", r"\1", raw)
        for cmd, rep in (
            (r"\ZFC", "ZFC"), (r"\CH", "CH"), (r"\GCH", "GCH"), (r"\PFA", "PFA"),
            (r"\MA", "MA"), (r"\OCA", "OCA"), (r"\SH", "SH"), (r"\cont", "𝔠"),
            (r"\omega", "ω"), (r"\aleph", "ℵ"), (r"~", " "), ("---", "—"), ("--", "–"),
        ):
            text = text.replace(cmd, rep)
        text = re.sub(r"\\(?:emph|textit|textbf|textsf|texttt|mathrm|mathsf|mathcal)\{([^{}]*)\}", r"\1", text)
        text = re.sub(r"\\[A-Za-z]+\*?", "", text)
        text = text.replace("{", "").replace("}", "").replace("$", "")
        return re.sub(r"\s+", " ", text).strip()

    def monograph_outline(self, mono: MonographEntry) -> list[tuple[str, str]]:
        """Extract ordered ``(kind, title)`` entries (``'part'`` or ``'chapter'``) from a
        standalone monograph's ``main.tex`` and its ``\\input{chapters/...}`` files."""
        if mono.source_dir is None:
            return []
        main_tex = mono.source_dir / "main.tex"
        if not main_tex.is_file():
            return []
        outline: list[tuple[str, str]] = []
        pat = re.compile(r"\\(part|chapter|input)\*?(?:\[[^\]]*\])?\{((?:[^{}]|\{[^{}]*\})+)\}")

        def scan(tex_path: Path) -> None:
            if not tex_path.is_file():
                return
            for line in tex_path.read_text(encoding="utf-8").splitlines():
                stripped = line.split("%", 1)[0]
                for m in pat.finditer(stripped):
                    cmd, arg = m.group(1), m.group(2).strip()
                    if cmd in ("part", "chapter"):
                        title = self._clean_tex_heading(arg)
                        if title:
                            outline.append((cmd, title))
                    elif cmd == "input" and arg.startswith("chapters/"):
                        child = mono.source_dir / (arg if arg.endswith(".tex") else f"{arg}.tex")
                        scan(child)

        scan(main_tex)
        return outline

    def monograph_lean_roles(self, mono: MonographEntry) -> list[tuple[str, str, int]]:
        """Lean library sections backing a standalone monograph: ``(role, label, module_count)``."""
        role_map = {
            "set-theory-by-example": ("forcing", "axioms"),
            "04-cardinal-functions": ("cardinals", "forcing"),
        }
        roles = role_map.get(mono.id, ())
        if not roles or not self.lean_modules:
            return []
        labels = dict(ROLES)
        out = []
        for r in roles:
            count = sum(1 for m in self.lean_modules if m.role == r)
            if count:
                out.append((r, labels[r], count))
        return out

    def monograph_source_url(self, mono: MonographEntry) -> str | None:
        if not self.config.source_base_url or mono.source_dir is None:
            return None
        try:
            rel = mono.source_dir.resolve().relative_to(self.repo_root.resolve()).as_posix()
        except ValueError:
            return None
        return f"{self.config.source_base_url.rstrip('/')}/{rel}"

    @property
    def journal_papers_newest_first(self) -> list[JournalPaper]:
        return sorted(self.journal_papers, key=lambda p: (p.date, int(p.number)), reverse=True)

    def _link_open_problems(self, rendered: Markup, root: str) -> Markup:
        if self.catalogue is None or "TBE-OP-" not in rendered:
            return rendered
        parts = re.split(r"(<a\b[^>]*>.*?</a>|<[^>]+>)", str(rendered), flags=re.DOTALL | re.IGNORECASE)
        for i in range(0, len(parts), 2):
            if "TBE-OP-" in parts[i]:
                parts[i] = re.sub(
                    r"\bTBE-OP-\d{4,5}\b",
                    lambda m: (
                        f'<a href="{escape(root + pe.page_path)}">{m.group(0)}</a>'
                        if (pe := self.journal_problem_entry(m.group(0))) is not None
                        else m.group(0)
                    ),
                    parts[i],
                )
        return Markup("".join(parts))

    def journal_article_body(self, paper: JournalPaper, root: str) -> Markup:
        text = paper.article_md.read_text(encoding="utf-8")
        return self._link_open_problems(self.body(text, paper.article_md, root), root)

    def journal_inline(self, text: str, ctx: str = "journal", root: str | None = None) -> Markup:
        rendered = self.renderer.inline(text, ctx)
        return self._link_open_problems(rendered, root) if root is not None else rendered

    def journal_source_url(self, paper: JournalPaper) -> str | None:
        if not self.config.source_base_url:
            return None
        try:
            rel = paper.tex_main.resolve().relative_to(self.repo_root.resolve()).as_posix()
        except ValueError:
            return None
        return f"{self.config.source_base_url.rstrip('/')}/{rel}"

    def journal_lean_href(self, decl_name: str, root: str) -> str | None:
        target = self.lean_decl.get(decl_name)
        if target is None:
            return None
        m, d = target
        return root + m.page + "#" + fragment(d.anchor)

    def journal_problem_entry(self, problem_id: str) -> OpenProblemEntry | None:
        if self.catalogue is None:
            return None
        return self.catalogue.by_id.get(problem_id)

    def journal_problems_heading(self, paper: JournalPaper) -> str:
        noun = "open problems" if len(paper.open_problems) != 1 else "open problem"
        entries = [
            pe for pid in paper.open_problems
            if (pe := self.journal_problem_entry(pid)) is not None
        ]
        if entries and any(pe.state in ("open", "half") for pe in entries):
            return f"Partially resolves {noun}"
        return f"Resolves {noun}"

    @staticmethod
    def _short_surname(name: str) -> str:
        clean = re.sub(r",?\s+Jr\.?$", "", name.strip()).strip()
        parts = clean.split()
        if not parts:
            return clean
        if len(parts) >= 2 and parts[-2].lower() in {"van", "von", "de", "di", "da", "del", "la", "le"}:
            return f"{parts[-2]} {parts[-1]}"
        return parts[-1]

    def journal_problem_origin(self, pe: OpenProblemEntry) -> str:
        if pe.provenance in ("frontier-mined", "classification") or any(
            a.startswith("Topology by Example") for a in pe.origin_authors
        ):
            return "new"
        surnames: list[str] = []
        for a in pe.origin_authors:
            s = self._short_surname(a)
            if s and s not in surnames:
                surnames.append(s)
        if not surnames:
            return ""
        if len(surnames) == 1:
            return surnames[0]
        if len(surnames) == 2:
            return f"{surnames[0]} & {surnames[1]}"
        if len(surnames) == 3:
            return f"{surnames[0]}, {surnames[1]} & {surnames[2]}"
        return f"{surnames[0]} et al."

    def journal_problem_citation(self, pe: OpenProblemEntry) -> str:
        origin = self.journal_problem_origin(pe)
        if origin == "new":
            return "new"
        loc = pe.locator.strip()
        if origin and loc:
            return f"{origin}; {loc}"
        return origin or loc

    def _theorem_highlight_card(self, entry, root: str) -> dict[str, Any] | None:
        """Render one curated theorem highlight, or ``None`` if the theorem is not published."""
        t = self.c.theorems.get(entry.theorem)
        if t is None:
            return None
        title = (self.renderer.inline(entry.title, f"highlights {entry.theorem}")
                 if entry.title else self.name("theorem", entry.theorem))
        blurb = self.renderer.inline(entry.blurb, f"highlights {entry.theorem}")
        mono = self.monograph_by_id.get(entry.monograph) if entry.monograph else None
        return {
            "kind": "theorem",
            "theorem": entry.theorem,
            "href": root + self.href("theorem", entry.theorem),
            "title": title,
            "blurb": blurb,
            "axioms": [self.axiom_literal_html(a, root) for a in t.axioms],
            "monograph_title": mono.short_title if mono is not None else None,
            "monograph_href": (root + mono.page_href) if (mono is not None and mono.page_href) else None,
        }

    def notable_theorems_by_theme(self, root: str) -> list[tuple[Any, list[dict[str, Any]]]]:
        """Curated notable theorems from ``content/highlights.yaml``, grouped by declared theme."""
        hl = self.c.highlights
        if not hl.theorems:
            return []
        by_theme: dict[str, list[dict[str, Any]]] = {}
        for entry in hl.theorems:
            card = self._theorem_highlight_card(entry, root)
            if card is not None:
                by_theme.setdefault(entry.theme, []).append(card)
        return [(th, by_theme[th.id]) for th in hl.themes if th.id in by_theme]

    def monograph_highlights_for(self, mid: str, root: str) -> list[dict[str, Any]]:
        """Curated highlights for monograph ``mid``: theorem highlights tagged with ``mid``,
        followed by any standalone monograph highlights."""
        hl = self.c.highlights
        out: list[dict[str, Any]] = []
        for entry in hl.theorems:
            if entry.monograph == mid:
                card = self._theorem_highlight_card(entry, root)
                if card is not None:
                    out.append(card)
        for item in hl.monograph_highlights.get(mid, ()):
            lean_href = (root + f"lean/index.html#role-{item.lean_role}"
                         if item.lean_role and self.has_lean_role(item.lean_role) else None)
            out.append({
                "kind": "standalone",
                "title": self.renderer.inline(item.title, f"highlights {mid}"),
                "blurb": self.renderer.inline(item.blurb, f"highlights {mid}"),
                "href": lean_href,
                "axioms": [],
                "monograph_title": None,
                "monograph_href": None,
            })
        return out

    def decl_heading(self, m: Module, d: Decl, root: str) -> Markup:
        """A declaration's heading on its module page."""
        if d.subject is not None:
            kind, rid = d.subject
            return Markup("Checked: {}").format(self.subject_html(kind, rid, root))
        if d.name:
            return Markup('<span class="decl-kind">{}</span> <code>{}</code>').format(
                _KIND_WORD.get(d.kind, d.kind), d.name.rsplit(".", 1)[-1] if d.namespace else d.name)
        word = _KIND_WORD.get(d.kind, d.kind)
        return Markup('<span class="decl-kind">{}</span>{}').format(
            word, Markup(" <span class=\"muted\">{}</span>").format(d.label[3:]) if d.label else "")

    def subject_html(self, kind: str, rid: str, root: str) -> Markup:
        """The content item a generated check states, named and linked if this build lists it."""
        if kind == "family-value":
            fid, vid = rid.split("/", 1)
            f = self.full.families.get(fid)
            v = f.values.get(vid) if f is not None else None
            if v is None:
                return Markup("{}").format(rid)
            if fid in self.c.families and vid in self.c.families[fid].values:
                return Markup('<a href="{}">{}</a>').format(
                    root + self.href("family", fid, self.family_value_anchor(vid)),
                    Markup("{}: {}").format(self.name("family", fid), self.family_value_phrase(v)))
            return Markup("{}: {}").format(self.renderer.inline(f.name, fid), self.family_value_phrase(v))
        if kind == "value":
            sid, pid = rid.split("/")
            v = self.full.spaces[sid].values.get(pid) if sid in self.full.spaces else None
            if v is None and sid in self.full.spaces:
                fv = inherited_values(self.full, sid).get(pid)
                if fv is None:
                    return Markup("{}").format(rid)
                subject = self.space_subject(sid, initial=True)
                if sid in self.c.spaces:
                    subject = Markup('<a href="{}">{}</a>').format(root + self.href("space", sid, f"p-{pid}"), subject)
                return Markup("{}, for every space of its family that the hypothesis covers").format(
                    self.predicate(pid, fv.value, subject=subject))
            if v is None:
                return Markup("{}").format(rid)
            value = v.bool_value is not False
            if sid in self.c.spaces and pid in self.c.spaces[sid].values:
                subject = Markup('<a href="{}">{}</a>').format(root + self.href("space", sid, f"p-{pid}"),
                                                               self.space_subject(sid, initial=True))
            else:
                subject = self.space_subject(sid, initial=True)
            return self.predicate(pid, value, subject=subject)
        for k in ("theorem", "property", "space", "operator"):
            table = {"theorem": self.full.theorems, "property": self.full.properties, "space": self.full.spaces,
                     "operator": self.full.operators}[k]
            if rid in table:
                word = {"theorem": "theorem", "property": "property", "space": "space", "operator": "operator"}[k]
                if self.listed(k, rid):
                    return Markup("{} {}").format(word, self.link(k, rid, root))
                return Markup("{} {}").format(word, self.renderer.inline(table[rid].name, rid))
        return Markup("{}").format(rid)

    def _family_value_says(self, v) -> Markup:
        """What a family value says, of "the space" ("the space is not Hausdorff")."""
        subject = Markup("the space")
        if v.property is not None:
            return self.predicate(v.property, v.value, subject=subject)
        cond = self.full.conditions[v.condition]
        return Markup("{} {}").format(subject, self.renderer.inline(cond.forms.predicate, f"condition {v.condition}"))

    def family_value_phrase(self, v) -> Markup:
        """What a family value says, of "the space" ("the space is not Hausdorff"), with the
        conditions it assumes ("when $X$ is infinite")."""
        text = self._family_value_says(v)
        if self.restated_condition(v) is not None:
            text = Markup("{}: the condition that {}").format(text, self.when_html(v.family, v.when))
        elif v.when:
            text = Markup("{} when {}").format(text, self.when_html(v.family, v.when))
        return text

    @property
    def mathlib_repo(self) -> str:
        """Mathlib's repository, as the pinned Mathlib snapshot records it."""
        return self.src.mathlib_snapshot.get("repository", MATHLIB_REPO)

    def mathlib_module_url(self, module: str) -> str | None:
        commit = self.src.mathlib_snapshot.get("commit")
        if not commit or not module.startswith("Mathlib"):
            return None
        return f"{self.mathlib_repo}/blob/{commit}/{module.replace('.', '/')}.lean"

    # ----- references (the bottom of every page)

    def references(self, rec) -> list[RenderedReference]:
        """A record's references (one list for a record, shared: not to be changed). The
        bibliography asks them of every record and each page of its own again."""
        held = self._memo_table("references")
        hit = held.get(id(rec))
        if hit is not None and hit[0] is rec:
            return hit[1]
        out = record_references(rec, self.src.ref_ctx)
        held[id(rec)] = (rec, out)
        return out

    def reference_html(self, r: RenderedReference, root: str | None = None) -> Markup:
        """A conventional citation: "Steen and Seebach, <cite>Counterexamples in Topology</cite>,
        2nd ed. (1978), Example 48"; a π-Base entry as a link, with its name. When ``root`` is
        given and the source is in the bibliography, links to ``bibliography.html#bib-<id>``."""
        inline = self.renderer.inline
        note = ""
        if r.note:
            note = f' <span class="ref-note">({escape(inline(r.note, "reference note"))})</span>'
        bib_href = (f"{root}bibliography.html#bib-{r.source}"
                    if root is not None and self.bib_entry(r.source) is not None else None)
        if r.source == "pi-base":
            src_lbl = f'<a href="{escape(bib_href)}">π-Base</a>' if bib_href else "π-Base"
            loc = f'<a href="{escape(r.url)}">{escape(r.locator)}</a>' if r.url else escape(r.locator)
            name = self.pibase_name(r.locator[:1], r.locator) if r.locator[:1] in ("P", "S") else None
            named = f': {escape(inline(name, f"π-Base {r.locator}"))}' if name else ""
            return Markup(f"{src_lbl}, {loc}{named}{note}")
        head = str(escape(r.short_authors))
        if r.title:
            cite = f"<cite>{escape(r.title)}</cite>"
            if bib_href:
                cite = f'<a href="{escape(bib_href)}">{cite}</a>'
            head = f"{head}, {cite}"
        elif bib_href:
            head = f'<a href="{escape(bib_href)}">{head}</a>'
        if r.short_edition:
            head += f", {escape(r.short_edition)}"
        if r.year:
            head += f" ({escape(r.year)})"
        return Markup(f"{head}, {escape(r.locator)}{note}")

    # ----- sources

    def bib_entry(self, sid: str) -> dict | None:
        table = self._memo_table("bib_entry")
        if not table:
            for e in self.src.bibliography:
                table.setdefault(e.get("id"), e)  # (the first of an id, as a search of the list finds)
            table.setdefault(_NO_ENTRY, None)  # (made, also when the bibliography is empty)
        return table.get(sid)

    def bib_label(self, sid: str) -> str:
        e = self.bib_entry(sid)
        if e is None:
            return sid
        parts = [e.get("title") or sid]
        if e.get("edition"):
            parts.append(e["edition"][:1].lower() + e["edition"][1:])
        if e.get("year"):
            parts.append(str(e["year"]))
        return ", ".join(parts)

    def bib_citation(self, e: dict) -> Markup:
        authors = ", ".join(e.get("authors") or [])
        bits = [escape(authors) + "," if authors else "", Markup("<cite>{}</cite>").format(e.get("title", e["id"]))]
        tail_parts: list[str] = []
        if e.get("edition"):
            tail_parts.append(str(e["edition"]))
        if e.get("journal"):
            j = str(e["journal"])
            vol = e.get("volume")
            num = e.get("number")
            if vol is not None:
                j += f" {vol}" + (f"({num})" if num is not None else "")
            tail_parts.append(j)
        if e.get("series"):
            tail_parts.append(str(e["series"]))
        if e.get("publisher"):
            tail_parts.append(str(e["publisher"]))
        if e.get("pages") is not None:
            pg = str(e["pages"])
            tail_parts.append(f"pp. {pg}" if any(c in pg for c in ("–", "-")) else f"p. {pg}")
        if e.get("year"):
            tail_parts.append(str(e["year"]))
        out = Markup(" ").join(b for b in bits if b)
        if tail_parts:
            out += Markup(", {}").format(", ".join(tail_parts))
        if e.get("isbn"):
            out += Markup(". ISBN {}").format(e["isbn"])
        doi = e.get("doi")
        if doi:
            out += Markup('. DOI <a href="https://doi.org/{}">{}</a>').format(doi, doi)
        url = e.get("url")
        if url and not (doi and str(url).rstrip("/") == f"https://doi.org/{doi}".rstrip("/")):
            disp = str(url).removeprefix("https://").removeprefix("http://").rstrip("/")
            out += Markup('. <a href="{}">{}</a>').format(url, disp)
        live = e.get("live_site")
        if live and live != url:
            disp = str(live).removeprefix("https://").removeprefix("http://").rstrip("/")
            out += Markup('; live site <a href="{}">{}</a>').format(live, disp)
        return out + Markup(".")

    @staticmethod
    def _bib_sort_key(e: dict) -> tuple[str, int, str]:
        authors = e.get("authors") or []
        first = str(authors[0]).strip() if authors else ""
        first_clean = re.sub(r",?\s+(Jr|Sr)\.?$", "", first)
        first_clean = re.sub(r"\s*\([^)]*\)$", "", first_clean).strip()
        if first_clean.lower().startswith("the "):
            surname = first_clean[4:].lower()
        else:
            parts = first_clean.split()
            surname = parts[-1].lower() if parts else str(e.get("title") or e["id"]).lower()
        year = int(e["year"]) if isinstance(e.get("year"), int) else 9999
        return (surname, year, str(e.get("title") or e["id"]).lower())

    @functools.cached_property
    def bibliography_entries(self) -> list[dict]:
        """Every bibliography entry, sorted alphabetically by first author, then year and title."""
        return sorted(self.src.bibliography, key=self._bib_sort_key)

    def bib_filter_text(self, e: dict) -> str:
        parts = [str(e.get("id") or ""), str(e.get("title") or "")]
        parts.extend(str(a) for a in (e.get("authors") or []))
        for k in ("journal", "publisher", "series", "year", "isbn", "doi"):
            if e.get(k):
                parts.append(str(e[k]))
        return " | ".join(parts)

    @functools.cached_property
    def _bib_backlinks(self) -> dict[str, list[BibBacklink]]:
        """Every place on the built site that cites or uses each bibliography id."""
        bib_ids = {e["id"] for e in self.src.bibliography if "id" in e}
        by_src: dict[str, list[BibBacklink]] = {bid: [] for bid in bib_ids}
        seen: dict[tuple[str, str], int] = {}

        def add(sid: str, group: str, href: str, label: Markup, locator: str = "") -> None:
            if sid not in by_src:
                return
            key = (sid, href)
            if key in seen:
                idx = seen[key]
                old = by_src[sid][idx]
                if locator and locator not in old.locator.split("; "):
                    merged = f"{old.locator}; {locator}" if old.locator else locator
                    by_src[sid][idx] = BibBacklink(old.group, old.href, old.label, merged)
                return
            seen[key] = len(by_src[sid])
            by_src[sid].append(BibBacklink(group, href, label, locator))

        c = self.c
        # 1. Spaces (description, results, shown value proofs)
        for sp_id in self.space_order:
            sp = c.spaces[sp_id]
            sname = self.name("space", sp_id)
            shref = self.href("space", sp_id)
            for r in self.references(sp):
                add(r.source, "space", shref, sname, r.locator)
            # (a place's label is made where it has a reference: few proofs have their own)
            for res in sp.results.values():
                refs = self.references(res)
                if not refs:
                    continue
                rhref = self.href("space", sp_id, self.result_anchor(res.id))
                rlabel = _mf("{} — {}", sname, self.result_name(res))
                for r in refs:
                    add(r.source, "space", rhref, rlabel, r.locator)
            for cell in self.cells_for_space(sp_id) + self.shown_facts[sp_id]:
                v = sp.values.get(cell.property)
                if v is None:
                    continue
                refs = self.references(v)
                if not refs:
                    continue
                vhref = self.href("space", sp_id, f"p-{cell.property}")
                vlabel = _mf("{} — {}", sname, self.name("property", cell.property))
                for r in refs:
                    add(r.source, "space", vhref, vlabel, r.locator)

        # 2. Families (description, results, values)
        for fid in self.family_order:
            f = c.families[fid]
            fname = self.name("family", fid)
            fhref = self.href("family", fid)
            for r in self.references(f):
                add(r.source, "space", fhref, fname, r.locator)
            for res in f.results.values():
                refs = self.references(res)
                if not refs:
                    continue
                rhref = self.href("family", fid, self.result_anchor(res.id))
                rlabel = _mf("{} — {}", fname, self.result_name(res))
                for r in refs:
                    add(r.source, "space", rhref, rlabel, r.locator)
            for v in f.values.values():
                refs = self.references(v)
                if not refs:
                    continue
                vhref = self.href("family", fid, self.family_value_anchor(v.id))
                vlabel = _mf("{} — {}", fname, self.family_value_phrase(v))
                for r in refs:
                    add(r.source, "space", vhref, vlabel, r.locator)

        # 3. Properties, theorems, operators, axioms, content open problems, slices
        for pid in self.property_order:
            p = c.properties[pid]
            for r in self.references(p):
                add(r.source, "property", self.href("property", pid), self.name("property", pid), r.locator)
        for t in self.sorted_theorems():
            for r in self.references(t):
                add(r.source, "theorem", self.href("theorem", t.id), self.name("theorem", t.id), r.locator)
        for oid in sorted(c.operators):
            o = c.operators[oid]
            for r in self.references(o):
                add(r.source, "operator", self.href("operator", oid), self.name("operator", oid), r.locator)
        for aid in sorted(c.axioms):
            a = c.axioms[aid]
            for r in self.references(a):
                add(r.source, "axiom", self.href("axiom", aid), self.name("axiom", aid), r.locator)
        for cr in c.consistency:
            for r in self.references(cr):
                for lit in cr.axioms:
                    aid = lit.lstrip("~")
                    if aid in c.axioms:
                        add(r.source, "axiom", self.href("axiom", aid, "consistency-refs-h"),
                            Markup("{} (joint consistency)").format(self.name("axiom", aid)), r.locator)
        for sl_id in self.study_order(c.slices):
            sl = c.slices[sl_id]
            for r in self.references(sl):
                add(r.source, "slice", self.href("slice", sl_id), self.name("slice", sl_id), r.locator)
        for pr in self.problems_sorted():
            for r in self.references(pr):
                add(r.source, "problem", self.href("problem", pr.id), self.name("problem", pr.id), r.locator)

        # 4. Monographs citing index.yaml entries in generated/references.bib
        for mono in self.monographs:
            if mono.source_dir is None:
                continue
            gen_bib = mono.source_dir / "generated" / "references.bib"
            if not gen_bib.is_file():
                continue
            mhref = (self.href("slice", mono.slice)
                     if mono.slice and mono.slice in c.slices else mono.page_href)
            if not mhref:
                continue
            mlabel = Markup("<cite>{}</cite>").format(mono.full_title)
            for key in re.findall(r"@\w+\s*\{\s*([^,\s]+)\s*,", gen_bib.read_text(encoding="utf-8")):
                add(key, "slice", mhref, mlabel)

        # 5. Open-problems catalogue
        if self.catalogue is not None:
            for entry in self.catalogue.problems:
                if entry.source_id in by_src:
                    label = Markup(f"<code>{escape(entry.id)}</code>: {escape(notation_html(entry.title, entry.id))}")
                    add(entry.source_id, "problem", entry.page_path, label, entry.locator)

        # 6. Core site pages (About, Errata, Lean library)
        add("pi-base", "site", "about.html#pi-base-credit", Markup("About this project — π-Base"))
        add("pi-base", "site", "errata.html", Markup("Errata"))
        add("steen-seebach-2e", "site", "about.html", Markup("About this project"))
        add("steen-seebach-2e", "site", "errata.html", Markup("Errata"))
        add("mathlib", "site", "about.html#mathlib", Markup("About this project — Mathlib"))
        add("lean-4", "site", "about.html#lean", Markup("About this project — What “proved in Lean” means here"))
        if self.lean_modules:
            add("mathlib", "site", "lean/index.html", Markup("The Lean library"))
            add("lean-4", "site", "lean/index.html", Markup("The Lean library"))
        add("engelking", "site", "about.html#method", Markup("About this project — Formalised textbooks"))
        add("halbeisen-2025-combinatorial-set-theory", "site", "about.html#method",
            Markup("About this project — Formalised textbooks"))

        return by_src

    def bib_backlinks_grouped(self, sid: str) -> list[tuple[str, str, list[BibBacklink]]]:
        """Backlinks for bibliography entry ``sid``, grouped by category in ``BIB_GROUPS`` order."""
        xs = self._bib_backlinks.get(sid, [])
        out = []
        for gkey, _singular, plural in BIB_GROUPS:
            items = [x for x in xs if x.group == gkey]
            if items:
                out.append((gkey, plural, items))
        return out

    def bib_backlink_summary(self, sid: str) -> str:
        """Short summary like '14 places (6 spaces, 5 theorems, 3 open problems)'."""
        xs = self._bib_backlinks.get(sid, [])
        if not xs:
            return ""
        total = len(xs)
        parts = []
        for gkey, singular, _plural in BIB_GROUPS:
            n = sum(1 for x in xs if x.group == gkey)
            if n:
                word = singular if n == 1 else (singular[:-1] + "ies" if singular.endswith("y") else singular + "s")
                parts.append(f"{n} {word}")
        place_word = "place" if total == 1 else "places"
        return f"{total} {place_word} ({', '.join(parts)})"

    def bib_usage_counts(self) -> dict[str, int]:
        """Summary counts for the bibliography page header."""
        total = len(self.src.bibliography)
        used = sum(1 for e in self.src.bibliography if self._bib_backlinks.get(e.get("id", "")))
        links = sum(len(v) for v in self._bib_backlinks.values())
        return {"total": total, "used": used, "links": links}

    def pibase_where(self) -> Markup:
        """Where π-Base is found, from its bibliography entry: its repository, live site and DOI."""
        e = self.bib_entry("pi-base") or {}
        parts = []
        if e.get("url"):
            parts.append(Markup('<a href="{}">{}</a>').format(e["url"], e["url"].removeprefix("https://")))
        if e.get("live_site"):
            parts.append(Markup('live site\n<a href="{}">{}</a>').format(
                e["live_site"], e["live_site"].removeprefix("https://")))
        if e.get("doi"):
            parts.append(Markup("DOI {}").format(e["doi"]))
        return Markup("; ").join(parts)

    @property
    def pibase_site(self) -> str:
        """π-Base's live site, as the pinned snapshot records it."""
        return self.src.pibase_snapshot.get("live_site", PIBASE_SITE)

    @functools.cached_property
    def pibase_counts(self) -> dict[str, int]:
        """How much of what this build shows corresponds to π-Base entries (through the records'
        cross-ids), and the size of the pinned snapshot (zero where no snapshot was loaded)."""
        spaces = self.c.spaces.values()
        snap = self.src.pibase_snapshot.get("counts") or {}
        return {"rows": len(self.c.spaces), "rows_pibase": sum(1 for sp in spaces if sp.pibase_ids),
                "pibase_spaces": len({i for sp in spaces for i in sp.pibase_ids}),
                "main": len(self.c.main_properties),
                "main_pibase": sum(1 for p in self.c.main_properties if self.c.properties[p].cross_ids.get("pi-base")),
                "theorems": len(self.c.theorems),
                "theorems_pibase": sum(1 for t in self.c.theorems.values() if t.cross_ids.get("pi-base")),
                "snapshot_spaces": int(snap.get("spaces", 0)), "snapshot_properties": int(snap.get("properties", 0)),
                "snapshot_theorems": int(snap.get("theorems", 0))}

    def pibase_url(self, kind: str, uid: str, prop: str | None = None) -> str:
        base = self.pibase_site.rstrip("/")
        path = {"P": "properties", "S": "spaces", "T": "theorems"}[kind]
        return f"{base}/{path}/{uid}" + (f"/properties/{prop}" if prop else "")

    def pibase_name(self, kind: str, uid: str) -> str | None:
        pb = self.src.refs.pibase if self.src.refs is not None else None
        if pb is None:
            return None
        table = {"P": pb.properties, "S": pb.spaces}.get(kind)
        rec = table.get(uid) if table is not None else None
        return rec.name if rec is not None else None

    def book_property(self, edition: str, pid: str):
        s = self.src.book_sources.get(edition)
        return None if s is None else next((p for p in s.properties if p.id == pid), None)

    def book_space(self, edition: str, number: int):
        s = self.src.book_sources.get(edition)
        return None if s is None else next((x for x in s.spaces if x.number == number), None)

    # ----- errata: where the sources disagree with us or with each other

    def chart_label(self, edition: str, chart_id: str, example: int | None = None, prop: str | None = None) -> str:
        """A chart's title with the printed page: the page holding the cell when the chart's
        page layout locates it, else the chart's page range."""
        s = self.src.book_sources.get(edition)
        ch = None if s is None else next((x for x in s.charts if x.id == chart_id), None)
        if ch is None:
            return chart_id
        pages = list(ch.pages)
        if example is not None and ch.page_layout:
            cols = [c.property for c in ch.columns]
            hits = []
            for pl in ch.page_layout:
                if not pl.rows[0] <= example <= pl.rows[1]:
                    continue
                if prop is not None and prop in cols and pl.columns[0] in cols and pl.columns[1] in cols:
                    if not cols.index(pl.columns[0]) <= cols.index(prop) <= cols.index(pl.columns[1]):
                        continue
                hits.append(pl.page)
            if len(hits) == 1:
                pages = hits
        if not pages:
            return ch.title
        if len(pages) == 1:
            return f"{ch.title}, p. {pages[0]}"
        if pages == list(range(pages[0], pages[-1] + 1)):
            return f"{ch.title}, pp. {pages[0]}–{pages[-1]}"
        return f"{ch.title}, pp. {', '.join(map(str, pages))}"

    def book_property_name(self, edition: str, pid: str) -> str:
        bp = self.book_property(edition, pid)
        return bp.name if bp is not None else pid

    def book_space_name(self, edition: str, number: int) -> str | None:
        bs = self.book_space(edition, number)
        return bs.name if bs is not None else None

    def grid_cell_for_book(self, number: int, book_pid: str) -> Cell | None:
        """Our grid cell for a book example number and book property id, if both are in content."""
        sid = next((s for s in self.space_order if number in (self.c.spaces[s].cross_ids.get("steen-seebach") or [])), None)
        pid = next((p for p in self.property_order if self.c.properties[p].cross_ids.get("steen-seebach") == book_pid), None)
        return None if sid is None or pid is None else self.cell[(sid, pid)]

    def errata_established(self) -> list[dict]:
        """Every grid cell where a source's claim differs from our value (the grid's flags)."""
        out = []
        for cell in self.cells:
            if not cell.flags:
                continue
            p = self.c.properties[cell.property]
            claims = []
            for key, v in cell.sources.items():
                if not any(f.startswith(key + " ") for f in cell.flags):
                    continue
                if key.startswith("pi-base#"):
                    s_uid, (p_uid, positive) = key.partition("#")[2], p.pibase_literal
                    where = f"space {s_uid}, property {p_uid}" + ("" if positive else " (negated)")
                    claims.append({"source": "π-Base", "where": where,
                                   "url": self.pibase_url("S", s_uid, p_uid), "value": v["value"],
                                   "detail": "asserted there" if v.get("asserted") else "deduced there"})
                else:
                    edition, _, num = key.partition("#")
                    marks = v.get("marks") or {}
                    where = f"Example {num}"
                    name = self.book_space_name(edition, int(num))
                    if name:
                        where += f" ({name})"
                    claims.append({"source": self.bib_label(edition), "where": where, "url": None,
                                   "value": v["value"],
                                   "detail": "; ".join(f"{self.chart_label(edition, k, int(num), p.cross_ids.get('steen-seebach'))}: {m or 'blank'}"
                                                       for k, m in sorted(marks.items()))})
            note = self.src.pinned_notes.get(f"{cell.space}/{cell.property}")
            # the notes are one paragraph each, with TeX between dollars: typeset like a name
            out.append({"cell": cell, "claims": claims,
                        "note": self.renderer.inline(note, f"pinned note {cell.space}/{cell.property}")
                        if note else note})
        return out

    def other_differences(self) -> list[dict]:
        """Pinned differences that are not grid cells (e.g. a slice's theory against π-Base)."""
        return [d for d in self.src.pinned_differences if d.get("source") != "grid"]

    def errata_inconsistencies(self) -> list[dict]:
        """Cross-chart contradictions inside the book layer, with whether our grid settles them."""
        out = []
        for edition, src in self.src.book_sources.items():
            for k in src.known_inconsistencies:
                cell = self.grid_cell_for_book(k.space, k.property)
                out.append({"edition": edition, "entry": k,
                            "space_name": self.book_space_name(edition, k.space),
                            "property_name": self.book_property_name(edition, k.property),
                            "marks": [(self.chart_label(edition, c, k.space, k.property), m) for c, m in sorted(k.marks.items())],
                            "cell": cell if cell is not None and cell.value in ("true", "false") else None})
        return out

    def errata_open(self) -> list[tuple[int, list[dict]]]:
        """Pinned book--π-Base disagreements outside our grid, grouped by example number."""
        groups: dict[int, list[dict]] = {}
        for e in self.src.pibase_disagreements:
            if self.grid_cell_for_book(e["example"], e["property"]) is not None:
                continue  # inside our grid: section 1 covers it
            groups.setdefault(e["example"], []).append(e)
        return sorted(groups.items())

    def errata_open_counts(self) -> dict:
        from collections import Counter

        entries = [e for _, es in self.errata_open() for e in es]
        return {"total": len(entries), "examples": len(self.errata_open()),
                "by_status": dict(sorted(Counter(e.get("status", "unadjudicated") for e in entries).items()))}

    # ----- uses

    @functools.cached_property
    def _theorem_witnessed_index(self) -> dict[str, list[tuple[str, list[OccurringView]]]]:
        """For each theorem, the examples of each study whose properties it works out. (The
        native table of the examples, ``views.example_table``, makes this index of its own for
        the pages it lists them on: this one is its reference.)"""
        wit_by_tid: dict[str, list[tuple[str, list[OccurringView]]]] = {}
        for sid, st in self.studies.items():
            # (a few thousand examples, each using a few hundred theorems: millions of pairs)
            study_wit: dict[str, list[OccurringView]] = collections.defaultdict(list)
            for o in st.occurring:
                for tid in o.used_theorems:
                    study_wit[tid].append(o)
            for tid, used in study_wit.items():
                wit_by_tid.setdefault(tid, []).append((sid, used))
        return wit_by_tid

    def _warm_theorem_subset(self, tids: Iterable[str]) -> None:
        """Precompute ``theorem_witnessed`` and ``theorem_uses`` entries for ``tids`` only,
        in a single pass, so parity checks over a subset of theorems avoid building the full
        ~3.7M-entry indexes across every forked worker."""
        want = set(tids)
        if not want:
            return
        if "_theorem_witnessed_index" not in self.__dict__:
            sub_wit: dict[str, list[tuple[str, list[OccurringView]]]] = self.__dict__.setdefault(
                "_theorem_witnessed_subset", {}
            )
            missing_wit = want - sub_wit.keys()
            if missing_wit:
                for tid in missing_wit:
                    sub_wit[tid] = []
                for sid, st in self.studies.items():
                    study_wit: dict[str, list[OccurringView]] = {}
                    for o in st.occurring:
                        hits = missing_wit.intersection(o.used_theorems)
                        if hits:
                            for tid in hits:
                                lst = study_wit.get(tid)
                                if lst is None:
                                    study_wit[tid] = [o]
                                else:
                                    lst.append(o)
                    for tid, used in study_wit.items():
                        sub_wit[tid].append((sid, used))
        if "_theorem_uses_index" not in self.__dict__:
            sub_uses: dict[str, list[Cell]] = self.__dict__.setdefault("_theorem_uses_subset", {})
            missing_uses = want - sub_uses.keys()
            if missing_uses:
                for tid in missing_uses:
                    sub_uses[tid] = []
                n_main = len(self.property_order)
                c_spaces = list(self.c.spaces)
                if (
                    n_main
                    and len(self.cells) == len(c_spaces) * n_main
                    and len(self.space_order) == len(c_spaces)
                    and tuple(self.property_order) == tuple(self.c.main_properties)
                ):
                    space_pos = {sid: i * n_main for i, sid in enumerate(c_spaces)}
                    cells = self.cells
                    shown = self.shown_facts
                    sec_rank = {p: i for i, p in enumerate(self.c.secondary_properties)}
                    for sid in self.space_order:
                        base = space_pos[sid]
                        for x in cells[base : base + n_main]:
                            d = x.derivation
                            if d is not None:
                                tid = d.theorem
                                if tid in missing_uses:
                                    sub_uses[tid].append(x)
                        xs = shown.get(sid)
                        if xs:
                            if len(xs) > 1:
                                xs = sorted(xs, key=lambda x: sec_rank[x.property])
                            for x in xs:
                                d = x.derivation
                                if d is not None:
                                    tid = d.theorem
                                    if tid in missing_uses:
                                        sub_uses[tid].append(x)
                else:
                    for x in self.cells:
                        if x.derivation is not None and x.derivation.theorem in missing_uses:
                            sub_uses[x.derivation.theorem].append(x)
                    for xs in self.shown_facts.values():
                        for x in xs:
                            if x.derivation is not None and x.derivation.theorem in missing_uses:
                                sub_uses[x.derivation.theorem].append(x)
                    prop_rank = {p: i for i, p in enumerate(self.property_order + list(self.c.secondary_properties))}
                    width = len(prop_rank)
                    space_rank = {s: i * width for i, s in enumerate(self.space_order)}
                    for tid in missing_uses:
                        xs = sub_uses[tid]
                        if len(xs) > 1:
                            ranks = [space_rank[x.space] + prop_rank[x.property] for x in xs]
                            if sorted(ranks) != ranks:
                                xs[:] = [xs[i] for i in sorted(range(len(xs)), key=ranks.__getitem__)]

    def theorem_witnessed(self, tid: str) -> list[tuple[str, list[OccurringView]]]:
        """The examples of combinations that occur whose properties a theorem works out, by study."""
        if "_theorem_witnessed_index" not in self.__dict__:
            sub = self.__dict__.get("_theorem_witnessed_subset")
            if sub is not None and tid in sub:
                return sub[tid]
        return self._theorem_witnessed_index.get(tid, [])

    @functools.cached_property
    def _theorem_impossible_index(self) -> dict[str, list[tuple[str, list[ImpossibleView]]]]:
        imp_by_tid: dict[str, list[tuple[str, list[ImpossibleView]]]] = {}
        for sid, st in self.studies.items():
            study_imp: dict[str, list[ImpossibleView]] = {}
            for x in st.impossible + st.conditional:
                if x.verified or self.drafts:
                    for tid in dict.fromkeys(x.theorems):
                        study_imp.setdefault(tid, []).append(x)
            for tid, hits in study_imp.items():
                imp_by_tid.setdefault(tid, []).append((sid, hits))
        return imp_by_tid

    def theorem_impossible(self, tid: str) -> list[tuple[str, list[ImpossibleView]]]:
        """The minimal impossible combinations a theorem rules out (alone or as a step of a
        chain), by study."""
        return self._theorem_impossible_index.get(tid, [])

    @functools.cached_property
    def _theorem_uses_index(self) -> dict[str, list[Cell]]:
        """For each theorem, the values of spaces it gives. (The native cell table,
        ``views.cell_table``, has this index of its own: this one is its reference.)"""
        der_by_tid: dict[str, list[Cell]] = {}
        n_main = len(self.property_order)
        c_spaces = list(self.c.spaces)
        if (
            n_main
            and len(self.cells) == len(c_spaces) * n_main
            and len(self.space_order) == len(c_spaces)
            and tuple(self.property_order) == tuple(self.c.main_properties)
        ):
            # Walk spaces in `space_order` and properties in `property_order` + `secondary_properties`
            # so every list is built directly in canonical order without sorting 600k cells.
            space_pos = {sid: i * n_main for i, sid in enumerate(c_spaces)}
            cells = self.cells
            shown = self.shown_facts
            sec_rank = {p: i for i, p in enumerate(self.c.secondary_properties)}
            get = der_by_tid.get
            for sid in self.space_order:
                base = space_pos[sid]
                for x in cells[base : base + n_main]:
                    d = x.derivation
                    if d is not None:
                        tid = d.theorem
                        if tid is not None:
                            lst = get(tid)
                            if lst is None:
                                der_by_tid[tid] = [x]
                            else:
                                lst.append(x)
                xs = shown.get(sid)
                if xs:
                    if len(xs) > 1:
                        xs = sorted(xs, key=lambda x: sec_rank[x.property])
                    for x in xs:
                        d = x.derivation
                        if d is not None:
                            tid = d.theorem
                            if tid is not None:
                                lst = get(tid)
                                if lst is None:
                                    der_by_tid[tid] = [x]
                                else:
                                    lst.append(x)
            return der_by_tid
        for x in self.cells:
            if x.derivation is not None and x.derivation.theorem is not None:
                der_by_tid.setdefault(x.derivation.theorem, []).append(x)
        for xs in self.shown_facts.values():
            for x in xs:
                if x.derivation is not None and x.derivation.theorem is not None:
                    der_by_tid.setdefault(x.derivation.theorem, []).append(x)
        # by space, then by property (in the grid's order), those of one cell as they came: one
        # number for a value, and a list is sorted only where its numbers are out of order
        prop_rank = {p: i for i, p in enumerate(self.property_order + list(self.c.secondary_properties))}
        width = len(prop_rank)
        space_rank = {s: i * width for i, s in enumerate(self.space_order)}
        for xs in der_by_tid.values():
            if len(xs) > 1:
                ranks = [space_rank[x.space] + prop_rank[x.property] for x in xs]
                if sorted(ranks) != ranks:
                    xs[:] = [xs[i] for i in sorted(range(len(xs)), key=ranks.__getitem__)]
        return der_by_tid

    def theorem_cited(self, tid: str) -> bool:
        """Whether the prose of the shown pages cites the theorem."""
        return bool(self._citations.get(("theorem", tid)))

    def theorem_uses(self, tid: str) -> dict:
        """Where a theorem is used: the minimal impossible combinations it rules out
        (:meth:`theorem_impossible`) and the values of spaces it gives. (The examples of
        combinations that occur whose properties it works out are :meth:`theorem_witnessed`.)"""
        if "_theorem_uses_index" not in self.__dict__:
            sub = self.__dict__.get("_theorem_uses_subset")
            if sub is not None and tid in sub:
                derived = sub[tid]
            else:
                derived = self._theorem_uses_index.get(tid, [])
        else:
            derived = self._theorem_uses_index.get(tid, [])
        # (where the values it gives are, for the places that cite it to leave out: asked of a
        # theorem that is cited only)
        derived_hrefs = ([self.href("space", x.space, f"p-{x.property}") for x in derived]
                         if self.theorem_cited(tid) else [])
        return {"impossible": self.theorem_impossible(tid), "derived": derived, "derived_hrefs": derived_hrefs}

    @property
    def grid_totals(self) -> dict:
        return grid_totals(self.cells)

    def cells_for_space(self, sid: str) -> list[Cell]:
        return [self.cell[(sid, p)] for p in self.property_order]

    def spaces_built_with(self, oid: str) -> list[str]:
        """The listed spaces built with a construction, in the order of the spaces list."""
        return self._spaces_by_operator.get(oid, [])

    @functools.cached_property
    def _spaces_by_operator(self) -> dict[str, list[str]]:
        out: dict[str, list[str]] = {}
        for s in self.space_order:
            op = self.c.spaces[s].operator
            if op is not None:
                out.setdefault(op, []).append(s)
        return out

    def theorems_of_operator(self, oid: str) -> list[Theorem]:
        """The theorems about a construction, in the order of :meth:`sorted_theorems`."""
        return self._theorems_of_operator.get(oid, [])

    @functools.cached_property
    def _theorems_of_operator(self) -> dict[str, list[Theorem]]:
        out: dict[str, list[Theorem]] = {}
        for t in self.sorted_theorems():
            if t.operator is not None:
                out.setdefault(t.operator, []).append(t)
        return out

    @functools.cached_property
    def _space_examples_index(self) -> dict[str, list[tuple[str, list[OccurringView]]]]:
        by_space: dict[str, list[tuple[str, list[OccurringView]]]] = {}
        for x, st in self.studies.items():
            study_hits: dict[str, list[OccurringView]] = {}
            for o in st.occurring:
                if not (o.kind == "witness" or self.drafts):
                    continue
                for leaf in dict.fromkeys(_expr_leaves_list(o.expression)):
                    if not (o.basic and o.expression == leaf):
                        study_hits.setdefault(leaf, []).append(o)
            for sid, used in study_hits.items():
                by_space.setdefault(sid, []).append((x, used))
        return by_space

    @functools.cached_property
    def _space_uses_index(self) -> tuple[dict[str, list[str]], dict[str, list[str]]]:
        """For each space, the studies it is a basic example of and the listed spaces built from
        it, each in the order the site lists them."""
        slices: dict[str, list[str]] = {}
        for x in sorted(self.c.slices):
            for sid in dict.fromkeys(self.c.slices[x].base_spaces):
                slices.setdefault(sid, []).append(x)
        built: dict[str, list[str]] = {}
        for s in self.space_order:
            for sid in dict.fromkeys(self.c.spaces[s].args):
                built.setdefault(sid, []).append(s)
        return slices, built

    def space_uses(self, sid: str) -> dict:
        slices, built = self._space_uses_index
        examples = self._space_examples_index.get(sid, [])
        return {"slices": list(slices.get(sid, ())), "built": list(built.get(sid, ())), "examples": examples}

    # ----- navigation, the front page, and leading on from a page

    def _table(self, kind: str) -> dict:
        return {"property": self.c.properties, "space": self.c.spaces, "theorem": self.c.theorems,
                "operator": self.c.operators, "axiom": self.c.axioms, "slice": self.c.slices,
                "problem": self.c.open_problems, "family": self.c.families,
                "glossary": self.c.glossary}[kind]

    @staticmethod
    def nav_is_here(item: dict[str, Any], page_path: str) -> bool:
        """True when ``page_path`` belongs to sidebar item ``item``."""
        path = item["path"]
        kind = item.get("kind")
        if kind in ("bounds", "leaderboard", "faq"):
            return page_path == path
        if kind == "resolved":
            return page_path.startswith("problems/resolved/")
        if kind == "problem":
            if not page_path.startswith("problems/"):
                return False
            if page_path in ("problems/bounds.html", "problems/leaderboard.html", "problems/faq.html"):
                return False
            return not page_path.startswith("problems/resolved/")
        return page_path.split("/")[0] == item["section"]

    @functools.cached_property
    def nav_groups(self) -> list[tuple[str, list[dict]]]:
        """The sidebar (``NAV_GROUPS``): per group, its destinations, each with its page, label,
        section (the first component of the pages that belong to it), count and, for the studies,
        each study as a child (page, name)."""
        out = []
        catalogue_only = {"bounds", "leaderboard", "resolved", "faq"}
        for heading, items in NAV_GROUPS:
            xs = []
            for path, label, kind in items:
                if path.startswith("cardinals/") and not self.cardinals:
                    continue
                if path.startswith("lean/") and not self.lean_modules:
                    continue
                if kind == "journal" and not self.journal_papers:
                    continue
                if kind in catalogue_only and self.catalogue is None:
                    continue
                if kind == "journal":
                    children = [(p.page_href, f"{p.id}: {p.short_title}") for p in self.journal_papers_newest_first]
                elif kind == "slice":
                    if self.monographs:
                        children = [(m.page_href, m.short_title) for m in self.monographs if m.page_href]
                    else:
                        children = [(self.href("slice", s), self.name("slice", s))
                                    for s in self.study_order(self.c.slices)]
                elif path == "query-guide/index.html":
                    children = [
                        ("query-guide/tutorial.html", "1. Tutorial"),
                        ("query-guide/syntax.html", "2. Language reference"),
                        ("query-guide/axioms-and-models.html", "3. Axioms & models"),
                        ("query-guide/examples.html", "4. Worked examples"),
                    ]
                else:
                    children = []
                if kind == "journal":
                    count = len(self.journal_papers)
                elif kind == "slice":
                    count = len(self.monographs) if self.monographs else len(self.c.slices)
                elif kind == "glossary":
                    c = self.c
                    count = (len(c.glossary) + len(c.properties) + len(c.families)
                             + len(self.space_order) + len(c.operators)
                             + (len(self.cardinals.functions) if self.cardinals is not None else 0)
                             + len(c.axioms))
                elif kind == "problem":
                    count = self.catalogue.open_count if self.catalogue is not None else len(self._table(kind))
                elif kind == "resolved":
                    count = self.catalogue.solved_count if self.catalogue is not None else None
                elif kind in ("bounds", "leaderboard", "faq"):
                    count = None
                elif kind == "bibliography":
                    count = len(self.src.bibliography) if self.src.bibliography else None
                elif kind:
                    count = len(self._table(kind))
                else:
                    count = None
                xs.append({"path": path, "label": label, "kind": kind, "section": path.split("/")[0],
                           "count": count, "children": children})
            if xs:
                out.append((heading, xs))
        return out

    @functools.cached_property
    def counts(self) -> dict[str, int]:
        """What the front page counts."""
        members = sum(1 for sp in self.c.spaces.values() if sp.family is not None)
        return {"spaces": len(self.c.spaces), "properties": len(self.c.properties),
                # the spaces with a page of their own, and the families (one page each, a row for
                # each of their members)
                "single_spaces": len(self.c.spaces) - members, "families": len(self.c.families),
                "members": members, "space_pages": len(self.c.spaces) - members + len(self.c.families),
                "main_properties": len(self.c.main_properties),
                "supporting_properties": len(self.c.properties) - len(self.c.main_properties),
                "theorems": len(self.c.theorems),
                "studies": len(self.c.slices),
                "monographs": len(self.monographs) if self.monographs else len(self.c.slices),
                "journal_papers": len(self.journal_papers),
                "constructions": len(self.c.operators),
                "axioms": len(self.c.axioms),
                "open_problems": (self.catalogue.open_count if self.catalogue is not None
                                  else sum(1 for p in self.c.open_problems.values() if p.status == "open")),
                "solved_problems": self.catalogue.solved_count if self.catalogue is not None else 0,
                "catalogue_problems": self.catalogue.total if self.catalogue is not None else 0,
                "problems": len(self.c.open_problems)}

    def home_body(self, root: str) -> Markup:
        """The front page's introduction (``content/home.md``), or nothing."""
        home = self.all.home
        return self.body(home.body, home.path, root) if home is not None else Markup("")

    def home_featured(self) -> list[dict]:
        """The front page's featured items (``content/home.md``) that this build shows: each with its
        ``href`` (from the site root), ``title`` and ``blurb`` (markup). An item whose page this build
        does not show (in a publishing build: not yet verified in Lean) is left out, and listed in
        the exclusions."""
        home = self.all.home
        if home is None:
            return []
        out = []
        for f in home.featured:
            self._current_body = HOME_FILE
            links = len(self.exclusions.links)
            href = self.content_url(f.link)
            del self.exclusions.links[links:]  # an excluded featured item is reported as such, below
            if href is None:
                raise SiteError(f"{HOME_FILE}: featured link {f.link!r} has no page")
            if href is EXCLUDED:
                self.exclusions.featured.append(f.link)
                continue
            out.append({"href": href, "title": self.renderer.inline(f.title, f"{HOME_FILE} {f.link}"),
                        "blurb": self.renderer.inline(f.blurb, f"{HOME_FILE} {f.link}")})
        if self.monographs:
            # The published volumes have their own section. Give the remaining places to
            # one example of each kind, preserving the editor's order.
            first = {}
            for item in out:
                kind = item["href"].split("/")[0]
                if kind != "monographs":
                    first.setdefault(kind, item)
            return list(first.values())[:4]
        return out

    @functools.cached_property
    def spaces_built(self) -> list[str]:
        """The listed spaces built from others by a construction, in the order of the spaces list."""
        return [s for s in self.space_order if self.c.spaces[s].operator]

    @functools.cached_property
    def _near_spaces(self) -> dict[str, list[tuple[int, str]]]:
        """For each listed space with every main value known, the listed spaces (as (position in
        the spaces list, id)) whose main values differ from its in at most ``SIMILAR_MAX_DIFF``
        properties: the candidates :meth:`similar_spaces` examines."""
        order = self.space_order
        props = self.property_order
        cell_map = self.cell
        codes: dict[str, int] = {"true": 0, "false": 1, "independent": 2, "inapplicable": 3}
        codes_get = codes.get
        rows: list[bytes | None] = []
        n_props = len(props)
        for s in order:
            buf = bytearray(n_props)
            complete = True
            for pi, p in enumerate(props):
                v = cell_map[(s, p)].value
                if v == "unknown":
                    complete = False
                    break
                code = codes_get(v)
                if code is None:
                    code = codes[v] = len(codes)
                buf[pi] = code
            rows.append(bytes(buf) if complete else None)
        near = _query.near_rows(rows, SIMILAR_MAX_DIFF)
        return {
            s: sorted(((d, j, order[j]) for j, d in near[i]), key=lambda x: (x[0], x[1]))
            for i, s in enumerate(order)
            if rows[i] is not None
        }

    @_memo
    def _main_values(self, sid: str) -> tuple[str, ...]:
        """A space's values of the main properties, in their order."""
        return tuple([self.cell[(sid, p)].value for p in self.property_order])

    def similar_spaces(self, sid: str) -> list[tuple[str, list[tuple[str, str]]]]:
        """The spaces most like ``sid``: those whose values of the main properties differ from its
        values in at most ``SIMILAR_MAX_DIFF`` properties, fewest differences first (then in the
        order of the spaces list), at most one member of each family, at most ``SIMILAR_MAX``; each
        with the differences, as (property,
        the other space's value)."""
        props = self.property_order
        row = self._main_values
        mine = row(sid)
        if "unknown" in mine:
            return []
        siblings = set(self.siblings(sid))  # compared on the family's page already
        near = self._near_spaces.get(sid)
        if near is not None:
            # _near_spaces already computed and sorted diff counts in Rust; select top SIMILAR_MAX
            # before materialising per-property diff lists.
            seen: set[str] = set()
            picked = []
            spaces = self.c.spaces
            for _, _, o in near:
                if o == sid or o in siblings:
                    continue
                fam = spaces[o].family
                if fam is not None:
                    if fam in seen:
                        continue
                    seen.add(fam)
                theirs = row(o)
                picked.append((o, [(p, v) for p, v, m in zip(props, theirs, mine) if v != m]))
                if len(picked) >= SIMILAR_MAX:
                    break
            return picked
        out = []
        for i, o in enumerate(self.space_order):
            if o == sid or o in siblings:
                continue
            theirs = row(o)
            if "unknown" in theirs:
                continue
            diff = [(p, v) for p, v, m in zip(props, theirs, mine) if v != m]
            if len(diff) <= SIMILAR_MAX_DIFF:
                out.append((len(diff), i, o, diff))
        out.sort(key=lambda x: (x[0], x[1]))
        seen = set()
        picked = []
        for _, _, o, d in out:
            fam = self.c.spaces[o].family
            if fam is not None:
                if fam in seen:
                    continue
                seen.add(fam)
            picked.append((o, d))
        return picked[:SIMILAR_MAX]

    def difference_html(self, diff: list[tuple[str, str]], root: str) -> Markup:
        """How a space like another differs from it, from :meth:`similar_spaces`."""
        if not diff:
            return Markup("the same value of every property in the table")
        cache = self.__dict__.get("_diff_html_cache")
        if cache is None:
            cache = self.__dict__["_diff_html_cache"] = {}
        key = (tuple(diff), root)
        hit = cache.get(key)
        if hit is not None:
            return hit
        if all(v in ("true", "false") for _, v in diff):
            res = Markup("the same except that it {}").format(
                self.predicates([self._item("property", p, v == "true") for p, v in diff], root=root))
        else:
            res = Markup("the same except in {}").format(
                _and_list([self.link("property", p, root, text=self.renderer.inline(self.prop_phrase(p), f"property {p}"))
                           for p, _ in diff]))
        cache[key] = res
        return res

    def property_examples(self, pid: str, value: bool) -> tuple[list[Cell], int]:
        """A few listed spaces with this value of a main property, those whose page proves it
        directly first (at most ``EXAMPLES_MAX``), and how many there are in all."""
        want = "true" if value else "false"
        cell = self.cell
        cells = [x for x in [cell[(s, pid)] for s in self.space_order] if x.value == want]
        # (the first few only: the rest are counted, not compared)
        direct = [x for x in cells if x.derivation is not None and x.derivation.asserted][:EXAMPLES_MAX]
        rest: list[Cell] = []
        if len(direct) < EXAMPLES_MAX:
            for x in cells:
                if not (x.derivation is not None and x.derivation.asserted):
                    rest.append(x)
                    if len(direct) + len(rest) == EXAMPLES_MAX:
                        break
        return direct + rest, len(cells)

    def study_neighbours(self, sid: str) -> tuple[str | None, str | None]:
        """The studies before and after ``sid`` in :meth:`study_order`."""
        order = self.study_order(self.c.slices)
        i = order.index(sid)
        return (order[i - 1] if i > 0 else None, order[i + 1] if i + 1 < len(order) else None)

    @_memo
    def filter_text(self, kind: str, rid: str) -> str:
        """What a listing's filter box matches an item against: its name and aliases, as text."""
        rec = self.record(kind, rid)
        names = [self.plain(kind, rid)] + [plain_text(a, f"{kind} {rid}") for a in getattr(rec, "aliases", ()) or ()]
        return " | ".join(names)

    def family_filter_text(self, fid: str) -> str:
        """A family's entry in the spaces list is matched by its names and its members'."""
        return " | ".join([self.filter_text("family", fid)] + [self.filter_text("space", s) for s in self.members(fid)])

    @functools.cached_property
    def glossary_items(self) -> list[GlossaryItem]:
        """Unified glossary entries across concepts, properties, spaces, families, constructions,
        cardinal functions and axioms."""
        return build_glossary_items(self)

    @property
    def glossary_kinds(self) -> tuple[tuple[str, str], ...]:
        return GLOSSARY_KINDS

    @property
    def glossary_topics(self) -> tuple[tuple[str, str], ...]:
        return GLOSSARY_TOPICS

    @staticmethod
    def glossary_topic_label(slug: str) -> str:
        return GLOSSARY_TOPIC_LABELS.get(slug, slug)

    def glossary_kind_counts(self) -> dict[str, int]:
        counts = {k: 0 for k, _ in GLOSSARY_KINDS}
        for item in self.glossary_items:
            counts[item.kind] = counts.get(item.kind, 0) + 1
        return counts

    def glossary_topic_counts(self) -> dict[str, int]:
        counts = {slug: 0 for slug, _ in GLOSSARY_TOPICS}
        for item in self.glossary_items:
            for t in item.topics:
                counts[t] = counts.get(t, 0) + 1
        return counts

    def glossary_by_letter(self) -> list[tuple[str, list[GlossaryItem]]]:
        buckets: dict[str, list[GlossaryItem]] = {}
        for item in self.glossary_items:
            buckets.setdefault(item.letter, []).append(item)
        letters = sorted((k for k in buckets if k != "#")) + (["#"] if "#" in buckets else [])
        return [(letter, buckets[letter]) for letter in letters]

    def glossary_client_data(self) -> dict[str, Any]:
        return glossary_client_data(self.glossary_items)

    @functools.cached_property
    def glossary_has_math(self) -> bool:
        return any(
            bool(_HAS_MATH.search(str(item.name_html))) or bool(_HAS_MATH.search(str(item.summary_html)))
            for item in self.glossary_items
        )

    def search_index(self) -> list[dict]:
        """The pages the sidebar's "find a page" box looks through: kind, name, aliases, href (from
        the site root)."""
        out = []
        fam_label_cache: dict[str, str] = {}
        for kind, label in (("glossary", "Concept"), ("space", "Space"), ("family", "Family of spaces"),
                            ("property", "Property"), ("slice", "Monograph"), ("theorem", "Theorem"),
                            ("operator", "Construction"), ("problem", "Open problem"), ("axiom", "Axiom")):
            table = self._table(kind)
            monos = self.monograph_by_slice if kind == "slice" else None
            if kind == "space":
                items = [(rid, table[rid], plain_text(table[rid].name, f"space {rid}")) for rid in self.space_order]
            elif kind == "family":
                items = [(rid, table[rid], plain_text(table[rid].name, f"family {rid}")) for rid in self.family_order]
            elif monos is not None:
                items = [
                    (rid, rec, monos[rid].short_title if rid in monos else plain_text(rec.name, f"slice {rid}"))
                    for rid, rec in table.items()
                ]
                items.sort(key=lambda x: x[2].lower())
            else:
                items = [(rid, rec, plain_text(rec.name, f"{kind} {rid}")) for rid, rec in table.items()]
                items.sort(key=lambda x: x[2].lower())
            kind_dir = OUT_DIRS[kind] if kind not in ("space", "slice") else None
            for rid, rec, plain_name in items:
                fam = getattr(rec, "family", None) if kind == "space" else None
                if fam:
                    k_label = fam_label_cache.get(fam)
                    if k_label is None:
                        k_label = fam_label_cache[fam] = f"Space, in the family “{self.plain('family', fam)}”"
                else:
                    k_label = label
                href = f"{kind_dir}/{rid}.html" if kind_dir is not None else self.href(kind, rid)
                aliases = getattr(rec, "aliases", ()) or ()
                out.append({"k": k_label,
                            "n": plain_name, "h": href,
                            "a": [plain_text(a, f"{kind} {rid}") for a in aliases] if aliases else []})
        for mono in self.standalone_monographs:
            if mono.page_href:
                out.append({"k": "Monograph", "n": mono.full_title, "h": mono.page_href,
                            "a": [mono.title, mono.short_title, mono.id]})
        for paper in self.journal_papers:
            out.append({"k": f"Journal ({paper.id})", "n": paper.title, "h": paper.page_href,
                        "a": [paper.id, paper.short_title, paper.slug, paper.domain,
                              *paper.open_problems, *(c.name for c in paper.contributors)]})
        if self.catalogue is not None:
            out.append({"k": "Progress", "n": "Leaderboard",
                        "h": "problems/leaderboard.html", "a": ["leaderboard", "credits", "standings", "points"]})
            out.append({"k": "Progress", "n": "Combinatorial bounds",
                        "h": "problems/bounds.html",
                        "a": ["bounds", "bounties", "progress", "obstructions", "row scoring", "dag"]})
            out.append({"k": "Progress", "n": "Verified resolutions log",
                        "h": "problems/resolved/index.html",
                        "a": ["resolved", "resolutions", "solved", "log", "proofs"]})
            out.append({"k": "Progress", "n": "Agent FAQ: contributing proofs & closing bounds",
                        "h": "problems/faq.html", "a": ["faq", "agent", "how to prove", "pick problem", "bounds"]})
            for dom, label, _, _, _, _ in self.catalogue_domains():
                out.append({"k": "Open problems domain", "n": notation_text(label),
                            "h": f"problems/domain/{dom}.html", "a": [dom]})
            for p in self.catalogue.problems:
                if p.tier == "S":
                    out.append({"k": f"Open problem (Tier S · {p.id})", "n": notation_text(p.title, p.id),
                                "h": p.page_path,
                                "a": [p.id, p.title, p.short_lean_name, *p.origin_authors]})
        out.append({"k": "Page", "n": "Glossary", "h": "glossary/index.html",
                    "a": ["concepts", "definitions", "terms", "index"]})
        out.append({"k": "Page", "n": "Bibliography", "h": "bibliography.html",
                    "a": ["references", "sources", "books", "papers", "citations"]})
        return out

    @functools.cached_property
    def _axiom_derived_values(self) -> dict[str, list[tuple[str, str]]]:
        from ..content import derived_case_table
        by_axiom: dict[str, list[tuple[str, str]]] = {}
        table = derived_case_table(self.c, self.space_order)
        if not table:
            return by_axiom
        by_space: dict[str, dict[str, Any]] = {}
        for (sid, pid), cases in table.items():
            if cases:
                by_space.setdefault(sid, {})[pid] = cases
        for sid in self.space_order:
            per_prop = by_space.get(sid)
            if not per_prop:
                continue
            for pid in self.c.properties:
                cases = per_prop.get(pid)
                if not cases:
                    continue
                for aid in {a.lstrip("~") for cs in cases for a in cs.axioms}:
                    by_axiom.setdefault(aid, []).append((sid, pid))
        return by_axiom

    @functools.cached_property
    def _spaces_requiring(self) -> dict[str, list[str]]:
        """For each axiom, the listed spaces whose construction assumes it or its negation, in the
        order of the spaces list."""
        out: dict[str, list[str]] = {}
        for s in self.space_order:
            for aid in dict.fromkeys(a.lstrip("~") for a in space_requirements(self.c, s)):
                out.setdefault(aid, []).append(s)
        return out

    @functools.cached_property
    def _axiom_mentions(self) -> dict[str, dict[str, list]]:
        """For each axiom, what names it or its negation (:meth:`axiom_uses`, but the values that
        are derived and the places that cite it): the model read once, for all the axioms."""
        c = self.c
        out: dict[str, dict[str, list]] = {}

        def note(lits: Any, key: str, item: Any) -> None:
            for aid in dict.fromkeys([a.lstrip("~") for a in lits]):
                out.setdefault(aid, {}).setdefault(key, []).append(item)

        for t in c.theorems.values():
            note(t.axioms, "theorems", t.id)
            if t.axiom_implication:
                note(t.axiom_implication, "relations", t.id)
        for s in self.space_order:
            sp = c.spaces[s]
            for p, v in sp.values.items():
                note([a for cs in v.cases for a in cs.axioms], "values", (s, p))
            for x in sp.results.values():
                note(x.axioms, "results", x)
        for p, pr in c.open_problems.items():
            note(pr.axioms, "problems", p)
        for x, sl in c.slices.items():
            note([a for cr in sl.conditional for a in cr.axioms], "slices", x)
        for r in c.consistency:
            note(r.axioms, "consistency", r)
        return out

    def axiom_uses(self, aid: str) -> dict:
        found = self._axiom_mentions.get(aid, {})
        out = {
            "theorems": sorted(found.get("theorems", ())),
            "spaces": self._spaces_requiring.get(aid, []),
            "values": list(found.get("values", ())),
            "results": list(found.get("results", ())),
            "problems": sorted(found.get("problems", ())),
            "slices": self.study_order(list(found.get("slices", ()))),
            "relations": sorted(found.get("relations", ())),
            "consistency": list(found.get("consistency", ())),
        }
        # the places listed above, so that the prose citations of the axiom do not repeat them
        out["values"] += self._axiom_derived_values.get(aid, [])
        listed = ([self.href("problem", p) for p in out["problems"]] + [self.href("theorem", t) for t in out["theorems"]]
                  + [self.href("slice", x) for x in out["slices"]]
                  + [self.href("theorem", t) for t in out["relations"]]
                  + [self.href("space", s) for s in out["spaces"]]
                  + [self.href("space", s, f"p-{p}") for s, p in out["values"]]
                  + [self.href("space", r.space, self.result_anchor(r.id)) for r in out["results"]])
        out["cited"] = self.citations("axiom", aid, skip=listed)
        return out

    def problems_sorted(self) -> list:
        order = {"open": 0, "solved-here": 1, "solved-elsewhere": 2}
        return sorted(self.c.open_problems.values(), key=lambda p: (order[p.status], p.id))

    #: The groups of the open problems list page, by origin, in order.
    PROBLEM_GROUPS = (("literature", "From the literature",
                       "Problems posed in the published literature, as cited on each page."),
                      ("here", "Questions of our own",
                       "Questions that arose here, in settling the values of the grid or the combinations of a study. "
                       "Each page says what we know of the question in the literature."))

    def problem_groups(self) -> list[tuple[str, str, str, list]]:
        """The open problems list page's groups that have members: (origin, heading, introduction,
        problems), problems in :meth:`problems_sorted` order."""
        ps = self.problems_sorted()
        out = []
        for origin, heading, intro in self.PROBLEM_GROUPS:
            members = [p for p in ps if p.origin == origin]
            if members:
                out.append((origin, heading, intro, members))
        return out

    def cell_question(self, sid: str, pid: str, root: str, initial: bool = False) -> Markup:
        """A grid cell as a question, "whether the Sorgenfrey plane is normal", the space linked to
        the cell on its page when the build lists the space (else named in plain text)."""
        subject = self.space_subject(sid)
        if sid in self.c.spaces:
            # the cell's own anchor exists only where the page shows the cell: a main property, or a
            # fact the page lists (a publishing build may demote a work-in-progress study's
            # properties to secondary, and an open fact is not listed); otherwise link the page
            shown = self.c.properties[pid].main or any(x.property == pid for x in self.shown_facts.get(sid, []))
            href = self.href("space", sid, f"p-{pid}") if shown else self.href("space", sid)
            subject = Markup('<a href="{}">{}</a>').format(root + href, subject)
        return Markup("{} {}").format("Whether" if initial else "whether", self.predicate(pid, True, subject=subject))

    def problem_cells(self, pid: str) -> list[tuple[str, str]]:
        """The grid cells an open problem asks, as (space, property), in the problem's order (only
        those of the full content's spaces; a build may not list them all)."""
        pr = self.c.open_problems[pid]
        return [(s, q) for s, q in pr.cells if s in self.full.spaces]

    @staticmethod
    def problem_status_text(status: str) -> str:
        return {"open": "Open", "solved-here": "Solved here", "solved-elsewhere": "Solved elsewhere"}[status]

    # ----- formalized open-problems desk (Left to Solve style)

    difficulty_descriptions = DIFFICULTY_DESCRIPTIONS
    tier_descriptions = TIER_DESCRIPTIONS
    problem_points = staticmethod(problem_points)

    @property
    def latest_bounds_snapshot(self):
        return self.bounds_history[-1] if self.bounds_history else None

    @functools.cached_property
    def bounty_by_id(self):
        return {b.id: b for b in self.bounties}

    @property
    def open_bounties(self):
        return [b for b in self.bounties if b.status in ("open", "half_claimed")]

    @property
    def featured_bounties(self):
        """Standalone study-sink bounties plus all open/half-claimed Tier S & Tier A bounties."""
        return [
            b
            for b in self.open_bounties
            if b.is_standalone or b.tier in ("S", "A")
        ]

    @property
    def bounty_summary_by_study(self):
        """Aggregate open/half-claimed bounties by study slice (plus main-68 / other)."""
        groups: dict[str, dict[str, Any]] = {}
        for b in self.open_bounties:
            valid_study = b.study if (b.study and b.study in self.c.slices) else None
            key = valid_study if valid_study else ("__main__" if b.in_main else "__other__")
            g = groups.setdefault(
                key,
                {
                    "key": key,
                    "study": valid_study,
                    "priority": b.priority_study if valid_study else False,
                    "count": 0,
                    "points": 0,
                    "tier_sa": 0,
                    "standalone": 0,
                    "bounties": [],
                },
            )
            g["count"] += 1
            g["points"] += b.remaining_points
            if b.tier in ("S", "A"):
                g["tier_sa"] += 1
            if b.is_standalone:
                g["standalone"] += 1
            g["bounties"].append(b)
        return sorted(groups.values(), key=lambda g: (-g["points"], -g["count"], g["key"]))

    @property
    def total_open_bounty_points(self) -> int:
        return sum(b.remaining_points for b in self.open_bounties)

    @property
    def scoring_points_per_bit(self) -> int:
        from ..scoring import POINTS_PER_BIT
        return POINTS_PER_BIT

    def unified_leaderboard(self):
        from ..scoring import compute_unified_leaderboard
        return compute_unified_leaderboard(self.catalogue, self.row_awards, self.bounties)

    def unified_model_leaderboard(self):
        from ..scoring import compute_unified_model_leaderboard
        return compute_unified_model_leaderboard(self.catalogue, self.row_awards, self.bounties)

    def bounties_for_study(self, sid: str):
        return [b for b in self.bounties if b.study == sid and b.status in ("open", "half_claimed")]

    @property
    def open_problem_bounty_pool(self) -> int:
        if self.catalogue is None:
            return 0
        return sum(p.remaining_points for p in self.catalogue.problems if not p.is_solved)

    def study_progress_rows(self) -> list[dict[str, Any]]:
        """Per-study combinatorial bounds summary for the Bounds page."""
        latest = self.latest_bounds_snapshot
        if latest is None:
            return []
        out: list[dict[str, Any]] = []
        for sid in self.study_order(self.c.slices):
            sb = latest.studies.get(sid)
            if sb is None:
                continue
            pct = (
                100.0
                if sb.log2_u_zfc_eff <= 0
                else min(100.0, max(0.0, 100.0 * sb.log2_l_zfc / sb.log2_u_zfc_eff))
            )
            out.append(
                {
                    "sid": sid,
                    "sb": sb,
                    "progress_pct": round(pct, 1),
                }
            )
        return out

    @staticmethod
    def compact_num(n: float | int) -> Markup:
        val = float(n)
        if val >= 1e12:
            mant, exp = f"{val:.2e}".split("e")
            return Markup(f"{mant} × 10<sup>{int(exp)}</sup>")
        if val >= 1e9:
            return Markup(f"{val / 1e9:.2f}B")
        if val >= 1e6:
            return Markup(f"{val / 1e6:.2f}M")
        if val >= 1e4:
            return Markup(f"{val:,.0f}")
        return Markup(f"{int(round(val)):,}")

    @staticmethod
    def _compact_plain(n: float | int) -> str:
        val = float(n)
        if val >= 1e12:
            mant, exp = f"{val:.2e}".split("e")
            return f"{mant} × 10^{int(exp)}"
        if val >= 1e9:
            return f"{val / 1e9:.2f}B"
        if val >= 1e6:
            return f"{val / 1e6:.2f}M"
        if val >= 1e4:
            return f"{val:,.0f}"
        return f"{int(round(val)):,}"

    def bounds_svg(self, scope: str = "all", title: str | None = None) -> Markup:
        from ..scoring import render_bounds_svg
        snaps_sb: list[tuple[Any, Any]] = []
        for snap in self.bounds_history:
            if scope == "main":
                sb = snap.main
            elif scope == "all":
                sb = snap.all_props
            else:
                sb = snap.studies.get(scope)
            if sb is not None:
                snaps_sb.append((snap, sb))
        if not snaps_sb:
            return Markup("")
        pts = [(snap.date, f"{snap.date} ({snap.label})", sb) for snap, sb in snaps_sb]
        chart_title = title or (
            "All tracked properties — combinatorial bounds over time"
            if scope == "all"
            else ("Core property subset (main) — combinatorial bounds over time" if scope == "main"
                  else f"{self.plain('slice', scope)} — bounds over time")
        )
        h = 330 if scope in ("main", "all") else 260
        svg_html = render_bounds_svg(pts, title=chart_title, width=820, height=h)
        if len(snaps_sb) < 2:
            return Markup(svg_html)

        target_n_props = max(sb.n_props for _, sb in snaps_sb)
        js_points = []
        # History is in integration order. A branch can bring in snapshots
        # captured before the latest main snapshot. Draw these as a vertical
        # step, retaining their capture times and every measured value.
        plot_ts = ""
        for snap, sb in snaps_sb:
            plot_ts = max(plot_ts, snap.effective_timestamp)
            pad = max(0, target_n_props - sb.n_props)
            js_points.append(
                {
                    "ts": plot_ts,
                    "captured": snap.effective_timestamp,
                    "label": snap.label,
                    "n": sb.n_props,
                    "pad": pad,
                    "uZfc": round(sb.log2_u_zfc + pad, 4),
                    "uEff": round(sb.log2_u_zfc_eff + pad, 4),
                    "uCons": round(sb.log2_u_cons_eff + pad, 4),
                    "lZfc": round(sb.log2_l_zfc, 4),
                    "uRaw": self._compact_plain(sb.u_zfc_eff),
                    "lRaw": self._compact_plain(sb.l_zfc_eff),
                    "gap": round(max(0.0, (sb.log2_u_zfc_eff + pad) - sb.log2_l_zfc), 4),
                }
            )
        payload = {
            "title": chart_title,
            "width": 820,
            "height": h,
            "targetN": target_n_props,
            "points": js_points,
        }
        json_str = json.dumps(payload, separators=(",", ":")).replace("</", "<\\/")
        return Markup(
            '<div class="bounds-interactive" data-bounds-chart>'
            '<div class="bounds-toolbar" hidden>'
            '<div class="bounds-presets" role="group" aria-label="Time range">'
            '<button type="button" data-range="all" class="is-active">All</button>'
            '<button type="button" data-range="7d">7d</button>'
            '<button type="button" data-range="48h">48h</button>'
            '<button type="button" data-range="24h">24h</button>'
            '</div>'
            '<span class="bounds-range-label">Drag on chart to zoom · UTC</span>'
            '<button type="button" class="bounds-reset" hidden>Reset zoom</button>'
            '</div>'
            '<div class="bounds-stage">'
            f'{svg_html}'
            '<div class="bounds-tooltip" hidden></div>'
            '</div>'
            f'<script type="application/json" class="bounds-chart-data">{json_str}</script>'
            '</div>'
        )

    def catalogue_domains(self) -> list[tuple[str, str, int, int, int, int]]:
        """Each domain in ``self.catalogue`` as ``(slug, label, total, open, solved, tier_s)``,
        sorted by total problem count descending."""
        if self.catalogue is None:
            return []
        rows = []
        for dom, items in self.catalogue.by_domain.items():
            total = len(items)
            solved = sum(1 for x in items if x.is_solved)
            tier_s = sum(1 for x in items if x.tier == "S")
            rows.append((dom, self.catalogue.domain_labels[dom], total, total - solved, solved, tier_s))
        rows.sort(key=lambda r: (-r[2], r[1].lower()))
        return rows

    def catalogue_tier_s(self) -> list[OpenProblemEntry]:
        if self.catalogue is None:
            return []
        return [p for p in self.catalogue.problems if p.tier == "S"]

    def catalogue_history(self, entry: OpenProblemEntry) -> dict[str, str]:
        assert self.catalogue is not None
        return describe_history_and_significance(entry, self.catalogue.source_citation(entry.source_id))

    def catalogue_citation(self, entry: OpenProblemEntry) -> str:
        assert self.catalogue is not None
        return self.catalogue.source_citation(entry.source_id).formatted(entry.locator)

    def catalogue_citation_html(self, entry: OpenProblemEntry, root: str) -> Markup:
        assert self.catalogue is not None
        # (a source's part of the citation is the same for each of its problems)
        heads = self._memo_table("catalogue_citation_head")
        head = heads.get((entry.source_id, root))
        if head is None:
            cit = self.catalogue.source_citation(entry.source_id)
            base = cit.formatted("")
            if self.bib_entry(entry.source_id) is not None:
                head = Markup(f'<a href="{escape(root)}bibliography.html#bib-{escape(entry.source_id)}">'
                              f'{notation_html(base, entry.id)}</a>')
            else:
                head = notation_html(base, entry.id)
            heads[entry.source_id, root] = head
        if entry.locator:
            return Markup(f"{head}, {notation_html(entry.locator, entry.id)}")
        return head

    def catalogue_consequences(self, pid, root):
        """Group by the assumed answer. Each step links to the exact theorem used."""
        groups = []
        for seed in (pid, negate(pid)):
            targets = []
            for end, path in self.answer_paths.get(seed, {}).items():
                steps = []
                for a, b in zip(path, path[1:]):
                    module, decl = self.lean_decl[self.answer_proofs[a, b]]
                    steps.append((a, b, root + module.page + '#' + fragment(decl.anchor)))
                targets.append((self.catalogue.by_id[end.lstrip('~')], end.startswith('~'),
                                seed in self.answer_paths.get(end, {}), steps))
            if targets:
                groups.append((seed == pid, targets))
        return groups

    def catalogue_lean_href(self, entry: OpenProblemEntry, root: str) -> str | None:
        target = self.lean_decl.get(entry.lean_name)
        if target is None:
            return None
        m, d = target
        return root + m.page + "#" + fragment(d.anchor)

    def catalogue_solution_lean_href(self, sol: SolutionRecord, root: str) -> str | None:
        target = self.lean_decl.get(sol.lean_declaration)
        if target is None:
            return None
        m, d = target
        return root + m.page + "#" + fragment(d.anchor)

    def catalogue_lean_html(self, entry: OpenProblemEntry, root: str) -> Markup:
        """Syntax-highlighted Lean 4 statement for ``entry`` with clickable definition links."""
        target = self.lean_decl.get(entry.lean_name)
        if target is not None:
            m, d = target
            code = d.statement + (d.proof or "")
            return self.lean_code(code, root, d.namespace, d.opens,
                                  self_href=root + m.page + "#" + fragment(d.anchor))
        raw = extract_lean_declaration_source(entry, self.repo_root)
        return self.lean_code(raw, root, entry.lean_module, ())

    def catalogue_lean_code(self, entry: OpenProblemEntry, root: str) -> views.LeanCode:
        """Lazy syntax-highlighted Lean 4 statement for ``entry`` (highlighted directly in Rust
        by the native view renderer with a vouched HTML scan region, or via :meth:`lean_code` for Jinja)."""
        target = self.lean_decl.get(entry.lean_name)
        if target is not None:
            m, d = target
            code = d.statement + (d.proof or "")
            return views.LeanCode(self, code, root, d.namespace, d.opens,
                                  root + m.page + "#" + fragment(d.anchor))
        raw = extract_lean_declaration_source(entry, self.repo_root)
        return views.LeanCode(self, raw, root, entry.lean_module, (), None)

    def catalogue_prompt(self, entry: OpenProblemEntry) -> str:
        assert self.catalogue is not None
        cit = self.catalogue.source_citation(entry.source_id)
        target = self.lean_decl.get(entry.lean_name)
        if target is not None:
            _, d = target
            src = d.statement + (d.proof or "")
        else:
            src = extract_lean_declaration_source(entry, self.repo_root)
        return format_agent_prompt(
            entry,
            cit,
            src,
            follow_up_parent=self.catalogue.follow_up_parent(entry),
        )

    @_memo
    def catalogue_boards(self) -> tuple[dict[str, int], list, list]:
        """The catalogue's resolution counts and its leaderboards of contributors and of agents:
        the same on every page of the log of resolved problems (``problems_resolved.html``)."""
        cat = self.catalogue
        return cat.resolution_counts(), cat.contributor_leaderboard(), cat.agent_leaderboard()

    def catalogue_neighbours(self, entry: OpenProblemEntry) -> tuple[OpenProblemEntry | None, OpenProblemEntry | None]:
        if self.catalogue is None:
            return (None, None)
        probs = self.catalogue.problems
        idx = self.catalogue.index_by_id.get(entry.id)
        if idx is None:
            return (None, None)
        prev_e = probs[idx - 1] if idx > 0 else None
        next_e = probs[idx + 1] if idx + 1 < len(probs) else None
        return (prev_e, next_e)

    def catalogue_client_index(self) -> list[dict[str, Any]]:
        """Compact index written to ``static/problems-index.js`` for browser filtering and
        biased random problem selection (works offline and from ``file://``)."""
        if self.catalogue is None:
            return []
        return [
            {
                "i": p.id,
                "r": p.rank,
                "s": p.slug,
                "t": p.title,
                # the title and domain as HTML, their informal notation rendered (render.notation_html)
                "th": str(notation_html(p.title, p.id)),
                "d": p.domain,
                "dl": p.domain_label,
                "dlh": str(notation_html(p.domain_label, p.id)),
                "g": p.tier,
                "difficulty": p.difficulty,
                "points": p.points,
                "accessible": ACCESSIBLE_WEIGHTS[p.difficulty],
                "flagship": TIER_POINTS[p.tier],
                "ty": p.type_slug,
                "tyl": p.logical_type,
                "p": p.provenance,
                "pl": p.provenance_label,
                # filters treat half-solved problems as open and merged ones as closed
                "st": "solved" if p.is_solved else "open",
                "state": p.state,
                "stl": p.status_label,
                "au": ", ".join(p.origin_authors),
                "src": p.source_id,
                "ln": p.short_lean_name,
            }
            for p in self.catalogue.problems
        ]

    @staticmethod
    def resolved_log_page_path(page: int) -> str:
        """Site-root-relative path of page ``page`` (1-indexed) of the verified resolutions log."""
        return "problems/resolved/index.html" if page <= 1 else f"problems/resolved/page-{page}.html"

    @staticmethod
    def resolved_log_pagination(page: int, total_pages: int) -> list[int | None]:
        """Compact 1-indexed page numbers for a pagination bar, with ``None`` for ellipsis gaps."""
        if total_pages <= 9:
            return list(range(1, total_pages + 1))
        wanted = {1, total_pages}
        for p in range(max(1, page - 2), min(total_pages, page + 2) + 1):
            wanted.add(p)
        ordered = sorted(wanted)
        out: list[int | None] = []
        for p in ordered:
            if out and isinstance(out[-1], int):
                gap = p - out[-1]
                if gap == 2:
                    out.append(out[-1] + 1)
                elif gap > 2:
                    out.append(None)
            out.append(p)
        return out

    def resolved_log_pages(self) -> list[tuple[int, str, list[OpenProblemEntry], int]]:
        """Pages of the chronological verified resolutions log:
        ``(page_num, path, entries, start_index)``. Always returns at least one page."""
        if self.catalogue is None:
            return []
        solved = self.catalogue.solved_entries_chronological()
        page_size = max(1, self.config.resolved_log_page_size)
        if not solved:
            return [(1, self.resolved_log_page_path(1), [], 0)]
        pages = []
        for idx in range(0, len(solved), page_size):
            page_num = idx // page_size + 1
            pages.append((page_num, self.resolved_log_page_path(page_num), solved[idx:idx + page_size], idx))
        return pages

    def catalogue_resolved_index(self) -> list[dict[str, Any]]:
        """Compact index written to ``static/resolved-index.js`` for client-side filtering of the
        verified resolutions log across all pages (works offline and from ``file://``)."""
        if self.catalogue is None:
            return []
        out = []
        for p in self.catalogue.solved_entries_chronological():
            sol = p.solution
            if sol is None:
                continue
            out.append({
                "i": p.id,
                "s": p.slug,
                "t": p.title,
                "th": str(notation_html(p.title, p.id)),
                "dt": sol.date,
                "res": sol.resolution,
                "rl": sol.resolution_label,
                "c": sol.contributor,
                "gh": sol.github,
                "a": sol.agent_label,
                "ld": sol.lean_declaration,
                "lh": self.catalogue_solution_lean_href(sol, "") or "",
                "pr": sol.pr_url,
            })
        return out

    def slices_with_property(self, pid: str) -> list:
        return [s for s in sorted(self.c.slices.values(), key=lambda s: s.id) if pid in s.properties]

    def theorems_for_property(self, pid: str) -> list[Theorem]:
        return self._theorems_by_property.get(pid, [])

    @functools.cached_property
    def _theorems_by_property(self) -> dict[str, list[Theorem]]:
        out: dict[str, list[Theorem]] = {}
        for t in self.sorted_theorems():
            for p in t.properties():
                out.setdefault(p, []).append(t)
        return out

    def sorted_theorems(self) -> list[Theorem]:
        """Every theorem: the implications first, then by operator and id (one list, shared:
        not to be changed)."""
        return self._sorted_theorems

    @functools.cached_property
    def _sorted_theorems(self) -> list[Theorem]:
        return sorted(self.c.theorems.values(), key=lambda t: (t.kind != "implication", t.operator or "", t.id))

    @functools.cached_property
    def _canonical_rank(self) -> dict[str, int]:
        """Each property's position: the main properties in the order of
        ``content/property-order.yaml`` (any it misses after them, in the grid's order), then the
        secondary ones by id."""
        order = list(self.all.property_order) + list(self.property_order) + sorted(self.c.secondary_properties)
        out: dict[str, int] = {}
        for p in order:
            out.setdefault(p, len(out))
        return out

    def theorem_subject_property(self, t: Theorem) -> str | None:
        """The property a theorem is filed under in a list by property: for a transfer theorem the
        property it says of the result, for a general theorem the properties it concerns, for an
        implication its conclusion's (else its hypotheses'); the earliest in the canonical order
        (:attr:`_canonical_rank`). None if it names no property."""
        if t.kind == "transfer":
            ps = [p for cl in t.clauses for r, p, _ in cl if r == "result"] or sorted(t.properties())
        elif t.kind == "general":
            ps = list(t.concerns.get("properties", ()))
        elif t.kind == "implication" and t.conclusion is not None:
            ps = [t.conclusion[0]]
        else:
            ps = sorted(t.properties())
        rank = self._canonical_rank
        ps = [p for p in ps if p in self.c.properties]
        return min(ps, key=lambda p: (rank.get(p, len(rank)), p)) if ps else None

    def theorems_by_property_group(self, ts: Iterable[Theorem], root: str) -> list[tuple[str, Markup, list[Theorem]]]:
        """Theorems filed by property (:meth:`theorem_subject_property`), in the groups of the
        properties index (by study, then by subject), then "Properties used in proofs" (the
        secondary ones), then "Other results" (no property): each group as (anchor key, heading,
        theorems), the theorems ordered by their property in the canonical order, then by id."""
        group_of: dict[str, tuple[int, str, Markup]] = {}
        for i, (g, ps) in enumerate(self.property_groups):
            for p in ps:
                group_of[p] = (i, g.anchor.removeprefix("pg-"), self.group_label(g, root))
        n = len(self.property_groups)
        secondary = (n, "secondary", Markup("Properties used in proofs"))
        other = (n + 1, "other-results", Markup("Other results"))
        rank = self._canonical_rank
        buckets: dict[int, tuple[str, Markup, list[tuple[tuple, Theorem]]]] = {}
        for t in ts:
            p = self.theorem_subject_property(t)
            gi, key, label = other if p is None else group_of.get(p, secondary)
            buckets.setdefault(gi, (key, label, []))[2].append(((rank.get(p, len(rank)) if p else 0, t.id), t))
        return [(key, label, [t for _, t in sorted(items, key=lambda x: x[0])])
                for _, (key, label, items) in sorted(buckets.items())]

    def implications_by_conclusion(self, ts: Iterable[Theorem]) -> list[tuple[str | None, list[Theorem]]]:
        """Implications grouped by the property their conclusion is about (in the order of the
        grid's columns, then the secondary properties by id), those concluding a contradiction (a
        combination that never occurs) last as ``None``; each group in the given order."""
        groups: dict[str | None, list[Theorem]] = {}
        for t in ts:
            if t.kind == "implication":
                groups.setdefault(t.conclusion[0] if t.conclusion else None, []).append(t)
        order = {p: i for i, p in enumerate(self.property_order + sorted(self.c.secondary_properties))}
        return sorted(groups.items(), key=lambda kv: (kv[0] is None, order.get(kv[0], len(order)), kv[0] or ""))

    def space_list_entries(self, ids: Iterable[str]) -> list[tuple[str, str]]:
        """The entries of the spaces list for the spaces ``ids``: ``("space", id)`` for a space in no
        family, and ``("family", id)`` once for each family, where its first member is."""
        out: list[tuple[str, str]] = []
        seen: set[str] = set()
        for sid in ids:
            fam = self.c.spaces[sid].family
            if fam is None:
                out.append(("space", sid))
            elif fam not in seen:
                seen.add(fam)
                out.append(("family", fam))
        return out

    def alpha_sections_entries(self, entries: Iterable[tuple[str, str]]) -> list[tuple[str, list[tuple[str, str]]]]:
        """As :meth:`alpha_sections`, for entries ``(kind, id)`` of mixed kinds."""
        import unicodedata

        def key(e: tuple[str, str]) -> str:
            t = unicodedata.normalize("NFD", self.plain(*e)).encode("ascii", "ignore").decode().strip().lower()
            return t[4:] if t.startswith("the ") else t

        out: dict[str, list[tuple[str, str]]] = {}
        for e in sorted(entries, key=lambda e: (key(e), e[1])):
            k = key(e)[:1].upper()
            out.setdefault(k if k.isalpha() else "#", []).append(e)
        return sorted(out.items(), key=lambda kv: (kv[0] == "#", kv[0]))

    def alpha_sections(self, kind: str, ids: Iterable[str]) -> list[tuple[str, list[str]]]:
        """Items in alphabetical sections by the first letter of their plain name (accents and a
        leading "the" ignored; anything else not a letter under "#"), for long listings."""
        import unicodedata

        def key(rid: str) -> str:
            t = unicodedata.normalize("NFD", self.plain(kind, rid)).encode("ascii", "ignore").decode().strip().lower()
            return t[4:] if t.startswith("the ") else t

        out: dict[str, list[str]] = {}
        for rid in sorted(ids, key=lambda r: (key(r), r)):
            k = key(rid)[:1].upper()
            out.setdefault(k if k.isalpha() else "#", []).append(rid)
        return sorted(out.items(), key=lambda kv: (kv[0] == "#", kv[0]))

    def slice_transfers(self, sid: str) -> list[Theorem]:
        s = self.c.slices[sid]
        props = set(s.properties)
        ops = {self.c.spaces[x].operator for x in self.slice_spaces(sid) if self.c.spaces[x].operator} | ({s.combine} if s.sparse is None else set())
        return [t for t in self.sorted_theorems()
                if t.kind == "transfer" and t.operator in ops and t.properties() <= props]

    def slice_made(self, sid: str, root: str) -> dict[str, Any] | None:
        """The long lists of a study's page, made at once (``views_slice.made``); None where the
        template's loops make them."""
        from . import views_slice

        return views_slice.made(self, sid, root)

    @_memo
    def slice_spaces(self, sid: str) -> list[str]:
        """The listed base spaces of a slice and the spaces they are built from, in order (one
        list, shared: not to be changed)."""
        s = self.c.slices[sid]
        need: set[str] = set()

        def add(x: str) -> None:
            if x in self.c.spaces and x not in need:
                need.add(x)
                for a in self.c.spaces[x].args:
                    add(a)

        if s.sparse is not None:
            from ..sparse_studies import sparse_spaces
            seeds = sparse_spaces(self.full, s)
        else:
            seeds = s.base_spaces
        for b in seeds:
            add(b)
        return [x for x in self.space_order if x in need]

    def slice_theorem_count(self, sid: str) -> int:
        return len(self.slice_implications(sid)) + len(self.slice_transfers(sid))

    def conditional_sentence(self, sid: str, k: int, root: str) -> Markup:
        """One conditional result in words: "Assuming 𝔱 = ℵ₁, both open combinations occur, so
        exactly the 88 combinations that contain none of the impossible combinations occur." """
        s = self.c.slices[sid]
        cr = s.conditional[k - 1]
        ss = self.study_summary(sid)
        assuming = _and_list([self.axiom_literal_html(a, root) for a in cr.axioms])
        n_open = ss["open"]
        allowed = ss["occurring_all"] + n_open + ss["independent"]
        if not cr.except_combinations:
            which = ("the open combination occurs" if n_open == 1 else
                     "both open combinations occur" if n_open == 2 else f"all {n_open} open combinations occur")
            return Markup("Assuming {}, {}, so exactly the {} combinations that contain none of the impossible "
                          "combinations occur.").format(assuming, which, allowed)
        # "Assuming 𝔱 = ℵ₁, the two normal open combinations occur; the other two remain open, so
        # between 120 and 122 combinations occur."
        opened = sorted({sum(1 << i for i, b in enumerate(v.values) if b) for g in self.studies[sid].open
                         for v in g.rows})
        excepted = except_rows(s, cr, opened)
        settled = [r for r in opened if r not in excepted]
        occur, rest = self._exception_phrases(s, settled, excepted, cr, root)
        return Markup("Assuming {}, {}; {}, so between {} and {} combinations occur.").format(
            assuming, occur, rest, allowed - len(excepted), allowed)

    def _exception_phrases(self, s, settled: list[int], excepted: list[int], cr, root: str) -> tuple[Markup, Markup]:
        """The two halves of a conditional result with exceptions: which open combinations occur
        and which remain open. When one property separates them (every settled row has one value
        and every excepted row the other; preferring the properties of the ``except`` combinations,
        in their order), they are named by it ("the two normal open combinations occur; the other
        two remain open", or "the open combination that is not normal occurs; the one that is
        normal remains open"); otherwise by number ("two of the four open combinations occur; the
        other two remain open")."""
        words = lambda k: _NUMBER_WORDS.get(k, str(k))  # noqa: E731
        k_occ, k_exc = len(settled), len(excepted)
        order = [p for cl in cr.except_combinations for p, _ in cl] + list(s.properties)
        idx = {p: i for i, p in enumerate(s.properties)}
        sep = None
        for p in dict.fromkeys(order):
            vals_occ = {bool(r >> idx[p] & 1) for r in settled}
            vals_exc = {bool(r >> idx[p] & 1) for r in excepted}
            if len(vals_occ) == 1 and len(vals_exc) == 1 and vals_occ != vals_exc:
                sep = (p, vals_occ.pop())
                break
        other = Markup("the other remains open") if k_exc == 1 else Markup("the other {} remain open").format(words(k_exc))
        if sep is None:
            occur = Markup("{} of the {} open combinations {}").format(
                words(k_occ), words(k_occ + k_exc), "occurs" if k_occ == 1 else "occur")
            return occur, other
        p, v = sep
        f = self.forms(p)
        if v and f.copular_for(True) and f.adjective:
            adj = self._form_html(self._item("property", p, True), f.adjective, root)
            occur = (Markup("the {} open combination occurs").format(adj) if k_occ == 1 else
                     Markup("the {} {} open combinations occur").format(words(k_occ), adj))
            return occur, other
        has = lambda value, plural: self.predicates([self._item("property", p, value)], plural=plural, root=root)  # noqa: E731
        occur = (Markup("the open combination that {} occurs").format(has(v, False)) if k_occ == 1 else
                 Markup("the {} open combinations that {} occur").format(words(k_occ), has(v, True)))
        rest = (Markup("the one that {} remains open").format(has(not v, False)) if k_exc == 1 else
                Markup("the {} that {} remain open").format(words(k_exc), has(not v, True)))
        return occur, rest

    def combine_words(self, sid: str) -> dict:
        """How a study's pages name the operation that combines its basic examples into the other
        examples (the study's ``combine``), from the operator's record: ``name`` its name with a
        lower-case initial ("disjoint sum", "binary product") and ``names`` its plural; ``noun`` the
        last word of the name ("sum", "product") and ``nouns`` its plural; ``part`` what an argument
        is called ("summand", "factor"); ``symbol`` the infix symbol of the formulas."""
        op = self.full.slices[sid].combine
        rec = self.all.operators.get(op)
        name = rec.name if rec is not None else op
        name = name[:1].lower() + name[1:]
        noun = name.split()[-1]
        return {"id": op, "name": name, "names": name + "s", "noun": noun, "nouns": noun + "s",
                "part": PART_NOUN.get(op, "argument"), "symbol": INFIX.get(op, op)}

    def combine_groups(self) -> list[dict]:
        """The operations that combine the shown studies' basic examples, with the studies that use
        each (in study order): a list of ``{"words": combine_words(...), "studies": [...]}``, the
        operation most studies use first."""
        groups: dict[str, list[str]] = {}
        for sid in self.study_order(self.c.slices):
            if self.c.slices[sid].sparse is None:
                groups.setdefault(self.c.slices[sid].combine, []).append(sid)
        ordered = sorted(groups.items(), key=lambda kv: -len(kv[1]))
        return [{"words": self.combine_words(sids[0]), "studies": sids} for _, sids in ordered]

    def slice_algorithm(self, sid: str) -> dict | None:
        """The Lean theorems about the slice's algorithm, when the slice record names them."""
        lean = getattr(self.c.slices[sid], "lean", None)
        return lean if isinstance(lean, dict) and lean.get("correctness") else None

    def slice_implications(self, sid: str) -> list[Theorem]:
        """The theorems of the study's basis: its implications and the steps of its chains."""
        s = self.c.slices[sid]
        return sorted(clause_theorems(self.c, s), key=lambda t: t.id)

    def study_summary(self, sid: str) -> dict:
        """The numbers a page shows about a study: how many combinations occur out of 2^n, how many
        minimal impossible combinations rule out the rest, how many basic examples generate the
        others (by the study's ``combine``), and how many are open, independent or not yet formalised."""
        st = self.studies[sid]
        occurring = st.occurring
        s = self.full.slices[sid]
        sparse = s.sparse
        summary = {
            "sparse": sparse is not None,
            "candidates": len(sparse.candidates) if sparse is not None else 0,
            "outside": st.total - len(sparse.candidates) if sparse is not None else 0,
            "coverage_verified": bool(s.lean or (s.sparse and s.sparse.manifest.get("external_sat"))),
            "unresolved": sum(isinstance(r, Unresolved) for r in self._results[sid].values()),
            "researched_open": sum(isinstance(r, Open) for r in self._results[sid].values()),
            "n": st.n, "total": st.total,
            "occurring": sum(1 for o in occurring if o.kind == "witness"),
            "occurring_expected": sum(1 for o in occurring if o.kind != "witness"),
            "occurring_all": len(occurring),
            "impossible": sum(1 for x in st.impossible if x.verified),
            "impossible_expected": sum(1 for x in st.impossible if not x.verified),
            "impossible_all": len(st.impossible),
            "ruled_out": sum(1 for v in self.rows[sid] if v.entry is not None),
            "basic": len(st.basic), "sums": len(st.sums),
            "open": len({v.row for g in st.open for v in g.rows}),
            "independent": len(st.independent),
        }
        if sparse is not None:
            status = self._sparse_status[sid]
            # Site verification can be stricter than the recipe report: omitted
            # unformalised ingredients must never contribute displayed results.
            conditional = {r for r, cds in st.sparse_conditionals.items()
                           if any(cd.witness_kind == 'witness' for cd in cds)}
            refuted = {r for r, cds in st.sparse_conditionals.items()
                       if any(cd.refutation_kind == 'refuted' for cd in cds)}
            unconditional = {o.rv.row for o in occurring if o.kind == 'witness'}
            independent = {v.row for v in st.independent if v.kind == 'independent'}
            checked = status['resolution_counts_checked']
            resolved = unconditional | independent | conditional | refuted if checked else set()
            additional = conditional - unconditional - independent if checked else set()
            refuted_only = refuted - unconditional - independent - conditional if checked else set()
            summary.update(conditional_only=len(additional), conditional_refuted_only=len(refuted_only),
                           checked_resolved=len(resolved),
                           without_checked_resolution=len(sparse.candidates) - len(resolved),
                           conditional_contexts=status['conditional_contexts'],
                           incomplete=len(resolved) < len(sparse.candidates),
                           realised=status['realised'])
        return summary

    def sparse_conditional_rows(self, sid: str) -> list[RowView]:
        """Additional conditional examples, one entry per pattern across contexts."""
        st = self.studies[sid]
        return [v for v in self.rows[sid] if v.kind == 'open' and
                any(cd.witness_kind == 'witness' for cd in st.sparse_conditionals.get(v.row, []))]

    def sparse_unresolved_rows(self, sid: str) -> list[RowView]:
        """Candidates without either an unconditional or verified conditional result."""
        conditional = {v.row for v in self.sparse_conditional_rows(sid)
                       + self.sparse_conditionally_refuted_rows(sid)}
        return [v for v in self.rows[sid] if v.kind == 'open' and v.row not in conditional]

    def sparse_conditionally_refuted_rows(self, sid: str) -> list[RowView]:
        """Additional conditional impossibilities without an example or independence proof."""
        st = self.studies[sid]
        witnesses = {v.row for v in self.sparse_conditional_rows(sid)}
        return [v for v in self.rows[sid] if v.kind == 'open' and v.row not in witnesses and
                any(cd.refutation_kind == 'refuted' for cd in st.sparse_conditionals.get(v.row, []))]

    def full_name(self, kind: str, rid: str) -> Markup:
        """The name of any item of the full content, as text (for items this build may not list)."""
        if kind == "value":
            sid, pid = rid.split("/", 1)
            return Markup("{} for {}").format(
                self.renderer.inline(self.full.properties[pid].name, f"property {pid}"),
                self.full_name("space", sid))
        table = {"space": self.full.spaces, "theorem": self.full.theorems, "problem": self.full.open_problems}[kind]
        return self.renderer.inline(table[rid].name, f"{kind} {rid}")

    # ----- combinations, as the pages write them

    def combination_phrase(self, literals, initial: bool = True) -> Markup:
        """A (partial) combination in words, from the recorded adjectives: "Lindelöf and
        metrizable but not separable", "Compact but neither σ-compact nor Lindelöf", "Not
        Hausdorff". A property without a copular adjective makes it a predicate in full ("Is
        separable but does not have countable extent")."""
        if literals and not all(self.forms(p).copular for p, _ in literals):
            out = self.predicates([self._item("property", p, v) for p, v in literals])
            return _cap_html(out) if initial else out
        names = lambda lits: [self.renderer.inline(self.forms(p).adjective, f"property {p}") for p, _ in lits]  # noqa: E731
        pos = names([x for x in literals if x[1]])
        neg = names([x for x in literals if not x[1]])
        if not neg:
            neg_text = Markup("")
        elif len(neg) == 1:
            neg_text = Markup(f"not {neg[0]}")
        elif len(neg) == 2:
            neg_text = Markup(f"neither {neg[0]} nor {neg[1]}")
        else:
            neg_text = Markup(f"none of {_and_list(neg)}")
        if pos and neg:
            out = Markup(f"{_and_list(pos)} but {neg_text}")
        elif pos:
            out = _and_list(pos)
        elif neg:
            out = neg_text
        else:
            out = Markup("any space")
        return _cap_html(out) if initial else out

    def theorem_ref(self, tid: str, root: str, lean: bool = True) -> Markup:
        """A theorem by its name: linked if this build lists it, else as plain text; with its
        "See it in Lean" link."""
        if tid in self.c.theorems:
            out = self.link("theorem", tid, root) + self.draft_html(self.c.theorems[tid].status)
        else:
            out = self.full_name("theorem", tid)
        if lean and self.lean_href("theorem", tid, root):
            out += Markup(" ") + self.see_lean("theorem", tid, root)
        return out

    def clause_ref(self, key: str, root: str) -> Markup:
        """A clause of a study's basis by its key: the theorem (as :meth:`theorem_ref`), or the
        theorems of a chain, in order."""
        steps = key.split("--")
        if len(steps) == 1:
            return self.theorem_ref(key, root)
        return Markup("{} together").format(_and_list([self.theorem_ref(t, root) for t in steps]))

    def justification_html(self, x: ImpossibleView, root: str) -> Markup:
        """Why an impossible combination does not occur: its theorem, or the chain of theorems
        that rules it out, each linked."""
        if len(x.theorems) == 1:
            return Markup("ruled out by {}").format(self.theorem_ref(x.theorems[0], root))
        steps = Markup("").join(Markup("<li>{}</li>").format(self.theorem_ref(t, root)) for t in x.theorems)
        return Markup('ruled out by {} theorems together:<ol class="chain">{}</ol>').format(
            _NUMBER_WORDS.get(len(x.theorems), str(len(x.theorems))), steps)

    def hierarchy(self, sid: str, root: str):
        """The study's implications between single properties (its diagram) and its other minimal
        impossible combinations (:mod:`.hierarchy`)."""
        cache = self.__dict__.setdefault("_hierarchies", {})
        if (sid, root) not in cache:
            cache[(sid, root)] = study_hierarchy(self, sid, root)
        return cache[(sid, root)]

    @functools.cached_property
    def implications(self):
        """Shared by the implications index and the links on individual property pages."""
        return property_overview(self, "../")

    def clause_statement_html(self, literals, root: str | None = None) -> Markup:
        """A minimal impossible combination as the statement ruling it out ("Every space that is A
        is B")."""
        return hierarchy_statement(self, literals, root)

    def consequence_html(self, literals) -> Markup:
        """"no space is A but not B"."""
        return hierarchy_consequence(self, literals)

    def awaiting_html(self, awaiting) -> Markup:
        if not awaiting:
            return Markup("")
        names = Markup(", ").join(Markup("{} “{}”").format(k, self.full_name(k, i)) for k, i in awaiting)
        return Markup(' <span class="awaiting">(awaiting {})</span>').format(names)

    def values_html(self, sid: str, values: list[bool]) -> Markup:
        """A full combination as two short lists: the properties it has and those it lacks."""
        phrases_cache = self.__dict__.get("_value_phrases_fast")
        if phrases_cache is None:
            phrases_cache = self.__dict__["_value_phrases_fast"] = {}
        phrases = phrases_cache.get(sid)
        if phrases is None:
            phrases = phrases_cache[sid] = tuple(self._value_phrases(sid))
        has = [x for x, v in zip(phrases, values) if v == True]  # noqa: E712
        lacks = [x for x, v in zip(phrases, values) if v == False]  # noqa: E712
        if has and lacks:
            return Markup(
                '<span class="has"><span class="sign" aria-hidden="true">✓</span>'
                f'<span class="sr-only">Has: </span>{", ".join(has)}</span> '
                '<span class="lacks"><span class="sign" aria-hidden="true">✗</span>'
                f'<span class="sr-only">Lacks: </span>{", ".join(lacks)}</span>'
            )
        if has:
            return Markup(
                '<span class="has"><span class="sign" aria-hidden="true">✓</span>'
                f'<span class="sr-only">Has: </span>{", ".join(has)}</span>'
            )
        if lacks:
            return Markup(
                '<span class="lacks"><span class="sign" aria-hidden="true">✗</span>'
                f'<span class="sr-only">Lacks: </span>{", ".join(lacks)}</span>'
            )
        return Markup("")

    @_memo
    def _value_phrases(self, sid: str) -> list[str]:
        """Each property of a study as :meth:`values_html` names it (markup), in the study's order."""
        return [str(self.renderer.inline(self.prop_phrase(p), f"property {p}")) for p in self.c.slices[sid].properties]

    def conditional_html(self, cd: Conditional, root: str) -> Markup:
        """What is known about an open combination under extra axioms."""
        out = []
        if cd.witness is not None:
            axioms = Markup(" and ").join(self.axiom_literal_html(a, root) for a in cd.witness_requires)
            if cd.witness_kind == "witness" or self.drafts:
                example = (self.space_subject_link(cd.witness, root) if isinstance(cd.witness, str)
                           else self.expr_html(cd.witness, root))
                out.append(Markup("It occurs assuming {}: for example {}.{}").format(
                    axioms, example,
                    Markup(" ") + self.mark_html("expected") if cd.witness_kind != "witness" else Markup("")))
                if cd.proof_key and cd.witness_kind == 'witness':
                    out.append(self.see_lean('slice-conditional-witness', cd.proof_key, root, 'Proof'))
            else:
                out.append(Markup("It is expected to occur assuming {}. {}").format(axioms, self.mark_html("expected")))
        if cd.refutation is not None:
            axioms = Markup(" and ").join(self.axiom_literal_html(a, root) for a in cd.refutation_axioms)
            out.append(Markup("It is impossible assuming {}, by {}.{}").format(
                axioms, self.clause_ref(cd.refutation, root),
                Markup(" ") + self.mark_html("expected") if cd.refutation_kind != "refuted" else Markup("")))
        return Markup(" ").join(out)

    def problem_open_combinations(self, pid: str) -> list[tuple[str, int]]:
        """Count matching combinations displayed in each study's open section."""
        out = []
        for sid in self.study_order(self.c.slices):
            rows = {v.row for g in self.studies[sid].open if g.problem == pid for v in g.rows}
            if rows and self.c.slices[sid].sparse:
                # Sparse studies display one-sided results in separate sections.
                # The open section may even be absent.
                rows.intersection_update(v.row for v in self.sparse_unresolved_rows(sid))
            if rows:
                out.append((sid, len(rows)))
        return out

    # ----- the "decide a combination" control

    def decide_mode(self, sid: str) -> str:
        if self.full.slices[sid].sparse is not None:
            return "sparse"
        return "lookup" if self.studies[sid].n <= self.config.decide_lookup_max else "computed"

    def decide_model(self, sid: str, root: str, mode: str | None = None) -> dict:
        """The data the decide control needs. Both modes embed the study's minimal impossible
        combinations, basic examples and open problems (with their names and links, rendered here);
        ``lookup`` adds the package's answer for every combination, ``computed`` leaves the browser
        to work it out (``decideCombination`` in ``static/site.js``, which must agree with
        :meth:`decision` on every combination; tested). Answers link to the lists on the same page
        (the study's page)."""
        s = self.full.slices[sid]
        st = self.studies[sid]
        if s.sparse is not None:
            return self.sparse_decide_model(sid, root)
        mode = mode or self.decide_mode(sid)
        idx = {p: i for i, p in enumerate(s.properties)}
        names: dict[str, str] = {}

        def name_key(kind: str, rid: str) -> str:
            key = f"{kind}:{rid}"
            names.setdefault(key, str(self.full_name(kind, rid)))
            return key

        def entry(x: ImpossibleView) -> dict:
            return {"lits": [[idx[p], 1 if v else 0] for p, v in x.literals], "key": x.key, "verified": x.verified,
                    "phrase": str(self.combination_phrase(x.literals, initial=False)),
                    "why": str(self.justification_html(x, root)) if (x.verified or self.drafts) else "",
                    "axioms": [str(self.axiom_literal_html(a, root)) for a in x.entry.axioms],
                    "awaiting": [name_key(k, i) for k, i in _normal_awaiting(x.awaiting)]}

        rows = {b: space_row(self.full, b) for b in list(s.base_spaces) + list(s.conditional_spaces)}
        bases = []
        for b in list(s.base_spaces) + list(s.conditional_spaces):
            vals = [rows[b].get(p) for p in s.properties]
            code = None if any(v is None for v in vals) else "".join("1" if v else "0" for v in vals)
            requires = space_requirements(self.full, b)
            verified = code is not None and witness_verified(
                self.pub, self.lean_listed, s.properties, code, b, requires)
            awaiting = [] if verified else witness_awaiting(self.full, self.lean_listed, b, requires)
            name_key("space", b)
            entry_b = {"id": b, "top": b == s.top_space,
                       "row": code, "requires": list(requires), "verified": verified,
                       "awaiting": [name_key(k, i) for k, i in _normal_awaiting(awaiting)],
                       "html": str(self.expr_html(b, root)),
                       "subject": str(self.space_subject_link(b, root))}
            if self._example_name(b) is not None:
                # in a sum or product of several basic examples, a member is named by its example
                entry_b["arg"] = str(self.expr_html(b, root, arg=True))
            if b in s.conditional_spaces:
                entry_b["conditional"] = True  # used only by conditional witnesses (never in a ZFC sum)
            bases.append(entry_b)
        base_index = {b["id"]: i for i, b in enumerate(bases)}
        # the theorems about sums not yet formalised that a sum of basic examples waits on (the
        # same for every sum; the browser adds them to any sum it computes)
        sum_unverified = sorted({i for v in self.rows[sid] if v.direction == "witness" and not isinstance(v.expression, str)
                                 for k, i in v.awaiting if k == "theorem"})
        # A verified negative value in one summand can absorb a missing value in
        # another. Keep only exceptions to composing the bases' verification
        # metadata; the browser still computes the structural witness itself.
        witness_verification = {}
        for rv in self.rows[sid]:
            result = self._results[sid][int(rv.row[::-1], 2)]
            witness = result.witness if isinstance(result, Independent) else result
            if not isinstance(witness, Witness):
                continue
            indices = [base_index[x] for x in _expr_leaves_list(witness.expression)]
            verified = witness_verified(self.pub, self.lean_listed, s.properties, rv.row,
                                        witness.expression, witness.requires)
            awaiting = ([] if verified else
                        witness_awaiting(self.full, self.lean_listed, witness.expression, witness.requires))
            actual = [name_key(k, i) for k, i in _normal_awaiting(awaiting)]
            composed = [tuple(key.split(":", 1)) for i in indices for key in bases[i]["awaiting"]]
            if len(indices) > 1:
                composed += [("theorem", tid) for tid in sum_unverified]
            expected = [f"{k}:{i}" for k, i in _normal_awaiting(composed)]
            if actual != expected or verified != (not expected):
                witness_verification[",".join(map(str, indices))] = {"verified": verified, "awaiting": actual}
        problems = []
        for g in st.open:
            if g.problem and all(p in idx for p, _ in g.literals) and g.key not in {x["key"] for x in problems}:
                problems.append({"key": g.key, "lits": [[idx[p], 1 if v else 0] for p, v in g.literals],
                                 "html": str(self.link("problem", g.problem, root))})
        axioms = {a: str(self.axiom_literal_html(a, root)) for b in s.base_spaces for a in space_requirements(self.full, b)}
        # conditional witnesses from the conditional spaces under an open problem's axioms: the
        # browser cannot derive their rows, so they are embedded for the open combinations
        cond_witnesses = {}
        cond_verified = {}
        for code, cd in st.conditionals.items():
            if cd.witness is not None:
                # Verification uses this combination and its stated axioms; a
                # base may have no complete unconditional profile at all.
                cond_verified[code] = cd.witness_kind == "witness"
            if cd.witness is not None and cd.extended:
                cond_witnesses[code] = {"bases": [base_index[x] for x in _expr_leaves_list(cd.witness)],
                                        "axioms": list(cd.witness_requires)}
                axioms.update({a: str(self.axiom_literal_html(a, root)) for a in cd.witness_requires})
        model = {
            "mode": mode, "study": sid, "n": st.n, "drafts": self.drafts,
            "marks": {"open": OPEN_MARK, "expected": EXPECTED_MARK},
            "impossible": [entry(x) for x in st.impossible],
            "conditional": [entry(x) for x in st.conditional],
            "bases": bases,
            "sumUnverified": [name_key("theorem", t) for t in sum_unverified],
            "problems": problems,
            "axioms": axioms,
            "names": names,
        }
        if cond_witnesses:
            model["conditionalWitnesses"] = cond_witnesses
        if cond_verified:
            model["conditionalWitnessVerified"] = cond_verified
        if witness_verification:
            model["witnessVerification"] = witness_verification
        if s.combine != "sum":
            # how the browser writes a witness combining several basic examples (default: the
            # disjoint sum, ⊔; the model of a sum study is left as it was)
            model["combine"] = {"operator": s.combine, "symbol": INFIX.get(s.combine, s.combine)}
        if mode == "lookup":
            model["answers"] = {v.row: self.decision(sid, v, model) for v in self.rows[sid]}
        return model

    def sparse_proofs(self, sid: str, rv: RowView, root: str) -> Markup:
        """Link matching signed catalogue proofs, including independently derivable facts."""
        held = self._memo_table("sparse_proofs")
        ckey = (sid, rv.row, root)
        hit = held.get(ckey)
        if hit is not None:
            return hit
        from ..reuse_evidence import named_support

        links = [self.see_lean("slice-witness", f"{sid}/{rv.row}", root, "Proof")]
        if isinstance(rv.expression, str) and self.catalogue:
            study = self.full.slices[sid]
            prop_sets = self._memo_table("sparse_prop_sets")
            prop_set = prop_sets.get(sid)
            if prop_set is None:
                prop_set = prop_sets[sid] = set(study.properties) | set(study.ambient)
            sup_cache = self._memo_table("sparse_named_support")
            sup_key = (sid, rv.expression)
            sup = sup_cache.get(sup_key)
            if sup is None:
                sup = sup_cache[sup_key] = named_support(self.pub, rv.expression, prop_set)
            if sup:
                signs = dict(zip(study.properties, rv.values, strict=True))
                signs.update(dict.fromkeys(study.ambient, True))
                by_id = self.catalogue.by_id
                for key, prop, truth in sup:
                    if signs[prop] != truth:
                        continue
                    entry = by_id[key]
                    links.append(Markup(f'<a href="{escape(root + entry.page_path)}">{self.name("property", prop)} ({escape(key)})</a>'))
        out = held[ckey] = Markup(" · ").join(link for link in links if link)
        return out

    def sparse_decision(self, sid: str, rv: RowView, root: str) -> dict:
        """A checked candidate outcome; unmatched candidates are not literature claims. (One
        dictionary for a combination, shared by the page's lists and its decide control: not to
        be changed.)"""
        held = self._memo_table("sparse_decision")
        key = (sid, rv.row, root)
        out = held.get(key)
        if out is None:
            out = held[key] = self._sparse_decision(sid, rv, root)
        return out

    def _sparse_decision(self, sid: str, rv: RowView, root: str) -> dict:
        res = self._results[sid][int(rv.row[::-1], 2)]
        kind = "unresolved" if isinstance(res, Unresolved) else rv.kind
        if isinstance(res, Witness):
            text = f"Occurs: for example {self.expr_html(res.expression, root)}. {self.sparse_proofs(sid, rv, root)}"
        elif isinstance(res, Independent):
            cds = self.studies[sid].sparse_conditionals.get(rv.row, [])
            text = "Independent of ZFC. " + " ".join(
                str(self.conditional_html(cd, root)) for cd in cds
                if cd.witness_kind == 'witness' or cd.refutation_kind == 'refuted')
        elif isinstance(res, Open):
            text = f"Open: whether this combination occurs is {self.link('problem', res.problem, root)}."
        else:
            text = "Unresolved: no example or refutation is recorded here. Its status in the literature has not been established."
        if rv.kind == "expected":
            text = f"{self.mark_html('expected')}{self.awaiting_html(rv.awaiting)}"
        elif isinstance(res, (Open, Unresolved)):
            cds = self.studies[sid].sparse_conditionals.get(rv.row, [])
            if cds:
                verified = [cd for cd in cds if cd.witness_kind == 'witness' or cd.refutation_kind == 'refuted']
                if verified:
                    kind = ('conditional' if any(cd.witness_kind == 'witness' for cd in verified)
                            else 'conditional-refuted')
                    text = " ".join(str(self.conditional_html(cd, root)) for cd in verified)
                    text += (' Existence in ZFC is not established here.' if kind == 'conditional'
                             else ' Its status in ZFC is not established here.')
                    if isinstance(res, Open):
                        text += f" See {self.link('problem', res.problem, root)}."
                else:
                    for cd in cds:
                        text += f" {self.conditional_html(cd, root)}"
        return {"kind": kind, "direction": rv.direction, "html": text}

    def sparse_decide_model(self, sid: str, root: str) -> dict:
        s = self.full.slices[sid]
        covered = bool(s.lean or (s.sparse and s.sparse.manifest.get("external_sat")))
        if not covered:
            text = Markup("Unresolved: the candidate cover is not yet verified.")
        elif s.sparse.manifest.get("external_sat"):
            text = Markup("This combination contradicts the proved implications used in the SAT enumeration.")
        else:
            text = (Markup("Impossible: every space has one of the candidate combinations in this study. ")
                    + self.see_lean("slice-coverage", sid, root, "Coverage proof"))
        return {"mode": "sparse", "study": sid, "n": len(s.properties),
                "answers": {v.row: self.sparse_decision(sid, v, root) for v in self.rows[sid]},
                "outside": {"kind": "refuted" if covered else "unresolved", "html": str(text)}}

    def decision(self, sid: str, rv: RowView, model: dict) -> dict:
        """The package's answer for one combination, in the decide control's terms: indices into the
        model's impossible combinations, conditional implications, basic examples and problems."""
        if model.get("mode") == "sparse":
            return model["answers"][rv.row]
        s = self.full.slices[sid]
        r = sum(1 << i for i, b in enumerate(rv.values) if b)
        res = self._results[sid][r]
        base_index = {b["id"]: i for i, b in enumerate(model["bases"])}
        d: dict[str, Any] = {"kind": rv.kind, "direction": rv.direction, "imp": rv.entry, "cimp": None,
                             "bases": None, "cbases": None, "problems": [],
                             "awaiting": [f"{k}:{i}" for k, i in _normal_awaiting(rv.awaiting)]}
        st = self.studies[sid]

        def first_cond() -> int | None:
            return next((i for i, x in enumerate(st.conditional) if x.entry.violated_by(s, r)), None)

        if isinstance(res, Witness):
            d["bases"] = [base_index[x] for x in _expr_leaves_list(res.expression)]
        elif isinstance(res, Independent):
            d["bases"] = [base_index[x] for x in _expr_leaves_list(res.witness.expression)]
            d["cimp"] = first_cond()
        elif isinstance(res, (Open, Unresolved)):
            cd = st.conditionals.get(rv.row)
            if cd is not None and cd.witness is not None:
                d["cbases"] = [base_index[x] for x in _expr_leaves_list(cd.witness)]
                if cd.extended:
                    d["caxioms"] = list(cd.witness_requires)
            d["cimp"] = first_cond()
            keys = [k for k, _, _ in self.problem_combinations(s, rv.row)]
            d["problems"] = [i for i, p in enumerate(model["problems"]) if p["key"] in keys]
        return d

    def _axiom_literal_source(self, lit: str) -> str:
        """An axiom literal as written in the content (inline TeX allowed): its abbreviation (or
        name); a negation in the axiom's recorded wording of it (``negation``), else with ¬."""
        a = self.record("axiom", lit.lstrip("~"))
        label = a.abbreviation or a.name
        if not lit.startswith("~"):
            return label
        return a.negation or "¬" + label

    def axiom_literal_plain(self, lit: str) -> str:
        """An axiom literal as plain text (no TeX delimiters)."""
        return plain_text(self._axiom_literal_source(lit), f"axiom {lit}")

    def axiom_literal_markup(self, lit: str) -> Markup:
        """An axiom literal with its mathematics typeset, unlinked."""
        return self.renderer.inline(self._axiom_literal_source(lit), f"axiom {lit}")

    def axiom_literal_html(self, lit: str, root: str) -> Markup:
        """An axiom literal as :meth:`axiom_literal_markup`, linked to the axiom's page."""
        return self.link("axiom", lit.lstrip("~"), root, text=self.axiom_literal_markup(lit))

    # ----- rendering

    def body(self, text: str, path: Path, root: str, shift: int = 0) -> Markup:
        if not text or not text.strip():
            return Markup("")
        # (the name of a file is asked for with each of its bodies, at every depth)
        # (by its text: most bodies are files of their own, and a path is slow to hash and to
        # compare by its parts)
        names = self._memo_table("body_names")
        where = str(path)
        name = names.get(where)
        if name is None:
            inside = self.__dict__.get("_body_root")
            if inside is None:
                inside = self.__dict__["_body_root"] = str(self.full.root) + os.sep
            if where.startswith(inside) and len(inside) > 2:
                name = where[len(inside):]
            else:
                base = self.full.root
                name = str(path.relative_to(base)) if path.is_relative_to(base) else where
            names[where] = name
        self._current_body = name
        return self.renderer.body(text, path, root, shift)

    def render_html(self, path: str, template: str, **ctx: Any) -> str:
        """The HTML of the page at ``path``: the native renderer's, reading this builder as Jinja
        would (``native.live_html``), or Jinja's (:meth:`render_html_jinja`, the reference)."""
        if not NATIVE_LIVE_PAGES or template in native.JINJA_TEMPLATES:
            return self.render_html_jinja(path, template, **ctx)
        root = "../" * path.count("/")
        html = native.live_html(self, path, template, ctx)
        return self._mathjax(
            html, root,
            force=(path == "grid.html" and self.grid_has_math)
            or (path == "glossary/index.html" and self.glossary_has_math),
        )

    def render_html_jinja(self, path: str, template: str, **ctx: Any) -> str:
        """The HTML of the page at ``path`` as Jinja renders it."""
        root = "../" * path.count("/")
        module = ctx.get("module") if template == "lean_module.html" else None
        try:
            with module.proofs() if module is not None else contextlib.nullcontext():
                html = self.env.get_template(template).render(root=root, page_path=path, **ctx)
        except TemplateError as exc:
            raise SiteError(f"{path}: template {template}: {exc.__class__.__name__}: {exc}") from exc
        return self._mathjax(
            html, root,
            force=(path == "grid.html" and self.grid_has_math)
            or (path == "glossary/index.html" and self.glossary_has_math),
        )

    def write_page(self, path: str, html: str) -> PageScan:
        """Write a rendered page into the output being built and return its scan for the site check."""
        assert self._staging is not None, "prepare_output() comes before rendering"
        with open(self._page_file(path), "w", encoding="utf-8") as f:
            f.write(html)
        return scan_text(html, self._scan_resources)

    def _page_file(self, path: str) -> str:
        """The file of a page in the output being built, its directory made."""
        directory, _, name = path.rpartition("/")
        made = self.__dict__.setdefault("_made_dirs", {})
        base = made.get((self._staging, directory))
        if base is None:
            (self._staging / directory).mkdir(parents=True, exist_ok=True)
            base = made[self._staging, directory] = os.path.join(self._staging, directory)
        return os.path.join(base, name)

    def render_and_write(self, path: str, template: str, ctx: dict[str, Any]) -> PageScan:
        """Render, write, and scan a non-view page, using the single-call Rust live writer when available."""
        if NATIVE_LIVE_PAGES and template not in native.JINJA_TEMPLATES and self._staging is not None:
            force = ((path == "grid.html" and self.grid_has_math)
                     or (path == "glossary/index.html" and self.glossary_has_math))
            scan = native.write_live_page(self, path, template, ctx, self._staging, self._scan_resources, force)
            if scan is not None:
                return scan
            return scan_file(self._staging / path, self._scan_resources)
        return self.write_page(path, self.render_html(path, template, **ctx))

    def render(self, path: str, template: str, **ctx: Any) -> None:
        if path in self.scans:
            raise SiteError(f"two pages at {path}")
        self.scans[path] = self.render_and_write(path, template, ctx)

    def _mathjax(self, html: str, root: str, *, force: bool = False) -> str:
        """Load MathJax on a page that has mathematics (including in data a script inserts)."""
        has = force or _has_math(html)
        head, note = "", ""
        if has:
            src, integrity = self.config.mathjax
            sri = f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""
            vendored = not _is_url(src)
            if vendored:
                # relative to this page; MathJax resolves "[mathjax]" (and so the font path) from
                # the script's own URL, whatever the page's depth
                src = root + src
            head = (f"<script>{mathjax_config(vendored)}</script>\n"
                    f'<script defer src="{escape(src)}"{sri}></script>')
            note = ('<noscript><p class="noscript-note">The mathematics on this page is shown as TeX source; '
                    "it is typeset by MathJax, which needs JavaScript.</p></noscript>")
        # one copy of the page (they are large): the markers come in this order
        a, b = "<!--MATHJAX-->", "<!--MATHJAX-NOSCRIPT-->"
        i = html.find(a)
        j = html.find(b, i + len(a)) if i >= 0 else -1
        if i < 0 or j < 0 or html.find(a, i + len(a)) >= 0 or html.find(b, j + len(b)) >= 0 or html.find(b, 0, i) >= 0:
            for marker in (a, b):
                if html.count(marker) != 1:
                    raise SiteError(f"template marker {marker} must occur exactly once")
            return html.replace(a, head).replace(b, note)
        return "".join((html[:i], head, html[i + len(a):j], note, html[j + len(b):]))

    def query_space_shorthands(self) -> list[dict[str, Any]]:
        """Built-in shorthand space aliases accepted by the query engine, for the language reference."""
        entries = [
            (("R", "ℝ", "reals"), "real-line"),
            (("I",), "unit-interval"),
            (("Q", "ℚ", "rationals"), "rationals"),
            (("N", "ℕ", "nat"), "discrete-naturals"),
            (("R2",), "plane"),
            (("S1",), "circle"),
            (("S2",), "sphere"),
            (("S3",), "three-sphere"),
            (("RP2",), "real-projective-plane"),
            (("cantor",), "cantor-set"),
            (("sierpinski",), "sierpinski-space"),
            (("sorgenfrey",), "sorgenfrey-line"),
            (("beta-nat", "beta-n", "betan"), "stone-cech-naturals"),
            (("omega_1", "omega1", "w1"), "omega-one"),
            (("omega_1_plus_1",), "omega-one-plus-one"),
            (("long-line", "alexandroff-line"), "long-line"),
            (("point", "singleton"), "one-point-space"),
            (("empty-space",), "empty-space"),
        ]
        out: list[dict[str, Any]] = []
        for aliases, sid in entries:
            if sid in self.c.spaces:
                out.append({"aliases": aliases, "id": sid})
        return out

    def page_specs(self) -> list[tuple[str, str, Any]]:
        """Every page, in the order the build renders them: (path, template, a function giving the
        template's arguments). The arguments are computed when the page is rendered (the front
        page's featured items record exclusions as they are computed)."""
        c = self.c
        specs: list[tuple[str, str, Any]] = [
            ("index.html", "index.html",
             lambda: {"study_ids": self.front_studies, "featured": self.home_featured()}),
            ("about.html", "about.html", dict),
            ("bibliography.html", "bibliography.html", functools.partial(self._view_args, views.bibliography_view, "")),
            ("grid.html", "grid.html", dict),
            ("implications/index.html", "implications.html", dict),
            ("find.html", "find.html", dict),
            ("query.html", "query.html", dict),
            ("query-guide/index.html", "query_guide_index.html", dict),
            ("query-guide/tutorial.html", "query_guide_tutorial.html", dict),
            ("query-guide/syntax.html", "query_guide_syntax.html",
             lambda: {
                 "space_shorthands": self.query_space_shorthands(),
                 "named_space_ids": sorted(self.c.spaces),
             }),
            ("query-guide/axioms-and-models.html", "query_guide_axioms.html", dict),
            ("query-guide/examples.html", "query_guide_examples.html", dict),
            ("errata.html", "errata.html", dict),
        ]
        if self.cardinals:
            # (the rows of its table of every function on every space are made as a view's are)
            specs.append(("cardinals/index.html", "cardinals.html",
                          lambda: {"rows": views.cardinal_rows(self, "../")}))
            specs.append(("cardinals/classic-six.html", "classic_six.html", dict))
            for key in self.cardinals.functions:
                specs.append((f"cardinals/{key}.html", "cardinal.html",
                              functools.partial(self._view_args, views.cardinal_view, key, "../")))
        for fid in c.families:
            specs.append((self.page_path("family", fid), "family.html",
                          functools.partial(self._record_args, "family", fid)))
        for kind, table, tmpl in (("glossary", c.glossary, "glossary.html"),
                                  ("property", c.properties, "property.html"), ("space", c.spaces, "space.html"),
                                  ("theorem", c.theorems, "theorem.html"), ("operator", c.operators, "operator.html"),
                                  ("axiom", c.axioms, "axiom.html"), ("slice", c.slices, "slice.html"),
                                  ("problem", c.open_problems, "problem.html")):
            specs.append((self.page_path(kind), f"list_{KIND_DIRS[kind]}.html", dict))
            for rid in table:
                if kind == "space" and table[rid].family is not None:
                    continue  # a member of a family is a section of the family's page
                if kind == "theorem":
                    specs.append((self.page_path(kind, rid), tmpl, functools.partial(self._theorem_args, rid)))
                    continue
                if kind == "space":
                    specs.append((self.page_path(kind, rid), tmpl, functools.partial(self._space_args, rid)))
                    continue
                if kind in views.RECORD_VIEWS:
                    specs.append((self.page_path(kind, rid), tmpl, functools.partial(self._record_args, kind, rid)))
                    continue
                specs.append((self.page_path(kind, rid), tmpl, functools.partial(dict, rid=rid, rec=table[rid])))
        if self.journal_papers:
            specs.append(("journal/index.html", "list_journal.html", dict))
            for paper in self.journal_papers:
                specs.append((paper.page_href, "journal_paper.html", functools.partial(dict, paper=paper)))
        for mono in self.standalone_monographs:
            if mono.page_href:
                specs.append((mono.page_href, "monograph.html", functools.partial(dict, mono=mono)))
                if mono.id == "04-cardinal-functions":
                    specs.append(("monographs/cardinal-invariants.html", "moved_monograph.html",
                                  functools.partial(dict, mono=mono)))
        if self.catalogue is not None:
            specs.append(("problems/leaderboard.html", "problems_leaderboard.html", dict))
            specs.append(("problems/bounds.html", "problems_bounds.html", dict))
            specs.append(("problems/faq.html", "problems_faq.html", dict))
            res_pages = self.resolved_log_pages()
            total_res_pages = len(res_pages)
            total_solved = self.catalogue.solved_count
            page_size = max(1, self.config.resolved_log_page_size)
            for page_num, page_path, entries, start_idx in res_pages:
                specs.append((
                    page_path,
                    "problems_resolved.html",
                    functools.partial(
                        dict,
                        page_num=page_num,
                        total_pages=total_res_pages,
                        page_entries=entries,
                        start_index=start_idx,
                        total_solved=total_solved,
                        page_size=page_size,
                    ),
                ))
            for dom in self.catalogue.by_domain:
                specs.append((f"problems/domain/{dom}.html", "problems_domain.html",
                              functools.partial(self._view_args, views.problems_domain_view, dom, "../../")))
            for entry in self.catalogue.problems:
                specs.append((entry.page_path, "catalogue_problem.html",
                              functools.partial(self._catalogue_problem_args, entry)))
        if self.lean_modules:
            specs.append(("lean/index.html", "lean_index.html", dict))
            for path, terms in self.terms.items():
                specs.append((path, "lean_terms.html", functools.partial(dict, terms=terms)))
            for mod in self.lean_modules:
                specs.append((mod.page, "lean_module.html", functools.partial(dict, module=mod)))
        return specs

    def _view_args(self, make: Callable[..., dict[str, Any]], *args: Any) -> dict[str, Any]:
        """The arguments of a page that reads the view ``make`` gives of ``args``."""
        return {"view": make(self, *args)}

    def _theorem_args(self, rid: str) -> dict[str, Any]:
        root = "../" * self.page_path("theorem", rid).count("/")
        return {"view": views.theorem_view(self, rid, root)}

    def _space_args(self, rid: str) -> dict[str, Any]:
        root = "../" * self.page_path("space", rid).count("/")
        return {"v": views.space_view(self, rid, root)}

    def _record_args(self, kind: str, rid: str) -> dict[str, Any]:
        """The view of the page of a record of ``kind`` (``views.RECORD_VIEWS``)."""
        root = "../" * self.page_path(kind, rid).count("/")
        return {"view": views.RECORD_VIEWS[kind](self, rid, root)}

    @property
    def view_strings(self) -> views.StringTable:
        """The strings the long lists of this process's views are made of (``views.Pieces``)."""
        table = self.__dict__.get("_view_strings")
        if table is None:
            table = self.__dict__["_view_strings"] = views.StringTable()
        return table

    def _catalogue_problem_args(self, entry: OpenProblemEntry) -> dict[str, Any]:
        root = "../" * entry.page_path.count("/")
        return {"view": views.catalogue_problem_view(self, entry, root)}

    def _use_native_catalogue(self) -> bool:
        return (
            NATIVE_VIEW_PAGES
            and NATIVE_CATALOGUE_PAGES
            and self.catalogue is not None
            and bool(self.catalogue.problems)
        )

    def _use_native_theorems(self) -> bool:
        return (
            NATIVE_VIEW_PAGES
            and NATIVE_THEOREM_PAGES
            and views.NATIVE_CELLS
            and views.NATIVE_EXAMPLES
            and len(self.c.theorems) >= 64
        )

    def _use_native_spaces(self) -> bool:
        return (
            NATIVE_VIEW_PAGES
            and NATIVE_SPACE_PAGES
            and views.NATIVE_CELLS
            and views.NATIVE_EXAMPLES
            and sum(1 for sp in self.c.spaces.values() if sp.family is None) >= 64
        )

    def _use_native_properties(self) -> bool:
        return (
            NATIVE_VIEW_PAGES
            and NATIVE_PROPERTY_PAGES
            and views.NATIVE_CELLS
            and len(self.c.properties) >= 32
        )

    def _use_native_families(self) -> bool:
        return (
            NATIVE_VIEW_PAGES
            and NATIVE_FAMILY_PAGES
            and views.NATIVE_CELLS
            and views.NATIVE_EXAMPLES
            and len(self.c.families) >= 8
        )

    def _has_native_pages(self) -> bool:
        return (
            self.__dict__.get("_native_lean_proofs") is not None
            or self._use_native_catalogue()
            or self._use_native_theorems()
            or self._use_native_spaces()
            or self._use_native_properties()
            or self._use_native_families()
        )

    def python_page_specs(self) -> list[tuple[str, str, Any]]:
        """The pages Jinja renders here: :meth:`page_specs` but those of :meth:`build_native_pages`."""
        specs = self.page_specs()
        skip: set[str] = set()
        if self.__dict__.get("_native_lean_proofs") is not None:
            skip.add("lean_module.html")
        if self._use_native_catalogue():
            skip.add("catalogue_problem.html")
        if self._use_native_theorems():
            skip.add("theorem.html")
        if self._use_native_spaces():
            skip.add("space.html")
        if self._use_native_properties():
            skip.add("property.html")
        if self._use_native_families():
            skip.add("family.html")
        if skip:
            specs = [s for s in specs if s[1] not in skip]
        return specs

    def is_view_page(self, template: str) -> bool:
        """Whether pages of ``template`` are rendered natively from their views."""
        return NATIVE_VIEW_PAGES and template in native.VIEW_TEMPLATES

    def write_view_pages(self, pages: list[tuple[str, str, dict[str, Any]]], parallel: bool) -> list[PageScan]:
        """Render natively, write and scan ``pages`` (path, template, arguments); their scans."""
        assert self._staging is not None, "prepare_output() comes before rendering"
        out = []
        for path, scan in native.render_view_pages(self, pages, self._staging, self._scan_resources, parallel):
            if scan is None:
                scan = scan_text((self._staging / path).read_text(encoding="utf-8"), self._scan_resources)
            out.append(scan)
        return out

    def start_native_pages(self) -> Callable[[], None]:
        """Start rendering, writing and scanning the pages the Rust renderer renders
        (:mod:`.native`), in another thread; what is returned waits for them and records their
        scans."""
        assert self._staging is not None, "prepare_output() comes before rendering"
        include_lean = self.__dict__.get("_native_lean_proofs") is not None
        include_catalogue = self._use_native_catalogue()
        include_theorems = self._use_native_theorems()
        include_spaces = self._use_native_spaces()
        include_properties = self._use_native_properties()
        include_families = self._use_native_families()
        if not include_lean and not include_catalogue and not include_theorems and not include_spaces and not include_properties and not include_families:
            return lambda: None
        rendered = native.start_native_pages(
            self,
            self._staging,
            self._scan_resources,
            include_lean=include_lean,
            include_catalogue=include_catalogue,
            include_theorems=include_theorems,
            include_spaces=include_spaces,
            include_properties=include_properties,
            include_families=include_families,
        )

        def finish() -> None:
            scans, excluded_links = rendered()
            for path, scan in scans.items():
                if path in self.scans:
                    raise SiteError(f"two pages at {path}")
                if scan is None:
                    scan = scan_text((self._staging / path).read_text(encoding="utf-8"), self._scan_resources)
                self.scans[path] = scan
            for item in excluded_links:
                if item not in self.exclusions.links:
                    self.exclusions.links.append(item)

        return finish

    def build_native_pages(self) -> None:
        """Render, write and scan the pages the Rust renderer renders (:mod:`.native`)."""
        self.start_native_pages()()

    def build_pages(self) -> None:
        specs = self.python_page_specs()
        ex = self.exclusions
        # Small/synthetic builds (< 64 pages) run synchronously without spawning OS threads
        # (ThreadPoolExecutor + PageSink) whose startup/teardown exceeds rendering time.
        if len(specs) < 64 and not self._has_native_pages():
            fields = [f.name for f in dataclasses.fields(ex)]
            views_buf: list[tuple[str, str, dict[str, Any]]] = []
            recorded: dict[str, dict[str, list]] = {}
            for path, _, _ in specs:
                if path in self.scans:
                    raise SiteError(f"two pages at {path}")
                self.scans[path] = None  # type: ignore[assignment]
            for path, template, args in specs:
                if self.is_view_page(template):
                    before = [len(getattr(ex, name)) for name in fields]
                    views_buf.append((path, template, args()))
                    for name, n in zip(fields, before):
                        current = getattr(ex, name)
                        if len(current) > n:
                            recorded.setdefault(path, {})[name] = current[n:]
                            del current[n:]
            if views_buf:
                for path, scan in native.render_view_pages(self, views_buf, self._staging, self._scan_resources, False):
                    if scan is None:
                        scan = scan_text((self._staging / path).read_text(encoding="utf-8"), self._scan_resources)
                    self.scans[path] = scan
            for path, template, args in specs:
                if self.is_view_page(template):
                    for name, items in recorded.pop(path, {}).items():
                        current = getattr(ex, name)
                        for x in items:
                            if name != "links" or x not in current:
                                current.append(x)
                else:
                    self.scans[path] = self.render_and_write(path, template, args())
            return
        # the native renderer's threads render the Lean library's pages while this one renders
        # the rest (each page under the lock the native renderer's questions wait for)
        finish_native = self.start_native_pages()
        # a thread of the extension writes and scans each page while the next is rendered
        sink = _query.PageSink(self._scan_resources) if PAGE_SINK and _check.NATIVE_SCAN else None
        sunk: list[str] = []
        # the pages rendered from views are rendered by the native renderer, a batch at a time,
        # on a thread that takes the batches in order
        views: list[tuple[str, str, dict[str, Any]]] = []
        batches: list[Future] = []
        view_thread = ThreadPoolExecutor(1, thread_name_prefix="view-pages")

        def send_views() -> None:
            if views:
                with native.HOST_LOCK:
                    render = native.start_view_pages(self, list(views), self._staging, self._scan_resources, True)
                views.clear()
                batches.append(view_thread.submit(render))

        fields = [f.name for f in dataclasses.fields(ex)]
        recorded: dict[str, dict[str, list]] = {}  # what making a view appended to the exclusions
        try:
            for path, _, _ in specs:
                if path in self.scans:
                    raise SiteError(f"two pages at {path}")
                self.scans[path] = None  # type: ignore[assignment]  # filled below
            # The views first, so that the native renderer has their pages while this thread
            # renders the others. What a view records in the exclusions is taken out again and
            # put back where the page stands among the others, as ``parallel.render_pages`` does.
            for path, template, args in specs:
                if self.is_view_page(template):
                    before = [len(getattr(ex, name)) for name in fields]
                    with native.HOST_LOCK:
                        views.append((path, template, args()))
                    for name, n in zip(fields, before):
                        current = getattr(ex, name)
                        if len(current) > n:
                            recorded.setdefault(path, {})[name] = current[n:]
                            del current[n:]
                    if len(views) >= VIEW_BATCH:
                        send_views()
            send_views()
            for path, template, args in specs:
                if self.is_view_page(template):
                    for name, items in recorded.pop(path, {}).items():
                        current = getattr(ex, name)
                        for x in items:
                            if name != "links" or x not in current:  # (a link is recorded once)
                                current.append(x)
                elif sink is None:
                    with native.HOST_LOCK:
                        self.scans[path] = self.write_page(path, self.render_html(path, template, **args()))
                else:
                    with native.HOST_LOCK:
                        html = self.render_html(path, template, **args())
                    sink.submit(self._page_file(path), html)
                    sunk.append(path)
            for batch in batches:
                for path, scan in batch.result():
                    if scan is None:  # one the native scanner leaves to Python
                        scan = scan_text((self._staging / path).read_text(encoding="utf-8"), self._scan_resources)
                    self.scans[path] = scan
        except BaseException:
            for finish in (finish_native, *([sink.finish] if sink is not None else []),
                           lambda: view_thread.shutdown(wait=True, cancel_futures=True)):
                try:
                    finish()  # (not left writing into a directory that is being removed)
                except BaseException:
                    pass
            raise
        if sink is not None:
            for path, scan in zip(sunk, sink.finish(), strict=True):
                if scan is None:  # one the native scanner leaves to Python
                    self.scans[path] = scan_text((self._staging / path).read_text(encoding="utf-8"),
                                                 self._scan_resources)
                else:
                    self.scans[path] = PageScan.of(native_page(scan))
        view_thread.shutdown()
        finish_native()

    def prepare_output(self, scan_resources: bool = False) -> None:
        """Check that the output directory may be replaced, and start a fresh staging directory
        beside it for the pages (:meth:`write` moves it into place, so a build that fails leaves
        the previous output as it was)."""
        out = self.out
        if out.exists():
            if not out.is_dir():
                raise SiteError(f"{out} exists and is not a directory")
            if any(out.iterdir()) and not (out / MARKER).is_file():
                raise SiteError(f"{out} is not empty and was not made by this generator (no {MARKER}); refusing to clear it")
        staging = out.with_name(f".{out.name}.building")
        if staging.exists():
            shutil.rmtree(staging)
        staging.mkdir(parents=True)
        self._staging = staging
        self._scan_resources = scan_resources
        self._data_written = False
        self.scans = {}

    def discard_output(self) -> None:
        """Remove the staging directory of a build that failed."""
        if self._staging is not None:
            shutil.rmtree(self._staging, ignore_errors=True)
            self._staging = None

    def write_data(self) -> None:
        """Add everything but the pages to the staged output (once: :meth:`write` does it if the
        build has not, as the parallel build does while its workers render)."""
        assert self._staging is not None, "prepare_output() comes before write_data()"
        if self._data_written:
            return
        self._data_written = True
        out = self._staging
        (out / MARKER).write_text("Generated by python -m topology_by_example.site build; cleared on rebuild.\n")
        static = Path(__file__).parent / "static"
        static_out = out / "static"
        copy_files = getattr(_query, "copy_files", None)
        copy_pairs: list[tuple[str, str]] = []
        if os.environ.get("TBX_SITE_SYMLINK_VENDOR") == "1" and (static / "vendor").is_dir():
            static_out.mkdir(parents=True, exist_ok=True)
            for entry in static.iterdir():
                dst = static_out / entry.name
                if entry.name == "vendor":
                    dst.symlink_to(entry.resolve(), target_is_directory=True)
                elif entry.is_dir():
                    copy_tree = getattr(_query, "copy_tree", None)
                    if copy_tree is not None:
                        copy_tree(str(entry), str(dst))
                    else:
                        shutil.copytree(entry, dst)
                else:
                    dst.symlink_to(entry.resolve())
        else:
            copy_tree = getattr(_query, "copy_tree", None)
            if copy_tree is not None:
                copy_tree(str(static), str(static_out))
            else:
                shutil.copytree(static, static_out)
        # the index the sidebar's "find a page" box loads when first used (a script, not JSON, so
        # that it loads from file:// too)
        # (each file is :func:`json_script` of its data: the same text, written by the kernel
        # where it is there and the data is of the kinds it writes)
        from ..content_lean import kb_reference

        dumps = None if kb_reference() else getattr(_query, "json_dumps", None)

        def script(data: Any) -> str:
            text = dumps(data, sort_keys=True, ensure_ascii=False, script=True) if dumps is not None else None
            return str(json_script(data)) if text is None else text

        (out / SEARCH_INDEX).write_text("window.TBX_SEARCH = " + script(self.search_index()) + ";\n",
                                        encoding="utf-8")
        (out / GRID_DATA).write_text("window.TBX_GRID = " + script(self.grid_client_data()) + ";\n",
                                     encoding="utf-8")
        from ..query_kb import compile_kb_json

        (out / QUERY_KB).write_text(
            compile_kb_json(
                self.c,
                lean_only=not self.drafts,
                include_open_problems=self.catalogue is not None,
                lean_dir=self.lean_dir,
            ),
            encoding="utf-8",
        )
        (out / GLOSSARY_INDEX).write_text("window.TBX_GLOSSARY = " + script(self.glossary_client_data()) + ";\n",
                                          encoding="utf-8")
        if self.catalogue is not None:
            (out / PROBLEMS_INDEX).write_text(
                "window.TBX_PROBLEMS = " + script(self.catalogue_client_index()) + ";\n",
                encoding="utf-8",
            )
            (out / RESOLVED_INDEX).write_text(
                "window.TBX_RESOLVED = " + script(self.catalogue_resolved_index()) + ";\n",
                encoding="utf-8",
            )
        write_certificate_sources(self.lean_modules, out)
        if any(m.pdf_src is not None for m in self.monographs):
            mono_out = out / "monographs"
            mono_out.mkdir(parents=True, exist_ok=True)
            for m in self.monographs:
                if m.pdf_src is not None and m.pdf_href is not None:
                    copy_pairs.append((str(m.pdf_src), str(out / m.pdf_href)))
                    if m.id == "04-cardinal-functions":
                        copy_pairs.append((str(m.pdf_src), str(mono_out / "cardinal-invariants.pdf")))
        if self.journal_papers:
            all_bib_parts: list[str] = []
            for paper in self.journal_papers:
                bib_dst = out / paper.bib_href
                bib_dst.parent.mkdir(parents=True, exist_ok=True)
                latest_bib = paper.bibtex()
                bib_dst.write_text(latest_bib, encoding="utf-8")
                all_bib_parts.append(latest_bib)
                for rel in paper.versions:
                    rel_bib_dst = out / rel.bib_href
                    rel_bib_dst.parent.mkdir(parents=True, exist_ok=True)
                    rel_bib_dst.write_text(
                        paper.bibtex(version=rel.version, date=rel.date),
                        encoding="utf-8",
                    )
                    if rel.pdf_src is not None:
                        copy_pairs.append((str(rel.pdf_src), str(out / rel.pdf_href)))
            (out / "journal" / "topology-by-example.bib").write_text(
                "\n".join(all_bib_parts), encoding="utf-8"
            )
        if copy_pairs:
            if copy_files is not None:
                copy_files(copy_pairs)
            else:
                for src_p, dst_p in copy_pairs:
                    dst_path = Path(dst_p)
                    dst_path.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copy2(src_p, dst_path)

    def write(self) -> list[Path]:
        """Add everything but the pages to the staged output, and move it into place."""
        assert self._staging is not None, "prepare_output() comes before write()"
        self.write_data()
        final, out = self.out, self._staging
        written = [final / rel for rel in sorted(self.scans)]
        if final.exists():
            # the previous output is moved aside and deleted while the build goes on (its check):
            # :meth:`finish_cleanup` waits for that
            previous = final.with_name(f".{final.name}.previous")
            if previous.exists():
                shutil.rmtree(previous)
            final.rename(previous)
            out.rename(final)
            self._cleanup = threading.Thread(target=shutil.rmtree, args=(previous,), kwargs={"ignore_errors": True})
            self._cleanup.start()
        else:
            out.rename(final)
        self._staging = None
        return written

    def finish_cleanup(self) -> None:
        """Wait for the previous output, which :meth:`write` replaced, to be deleted."""
        t = self.__dict__.pop("_cleanup", None)
        if t is not None:
            t.join()


SEARCH_INDEX = "static/search-index.js"
GRID_DATA = "static/grid-data.js"
QUERY_KB = "static/query-kb.json"
GLOSSARY_INDEX = "static/glossary-index.js"
PROBLEMS_INDEX = "static/problems-index.js"
RESOLVED_INDEX = "static/resolved-index.js"

#: identifiers (with their dotted parts) in Lean code, generously: those of compact modules'
#: declarations that shown code may name (:meth:`Site._compact_lean_modules`)
_LEAN_IDENT = re.compile(r"[^\W\d][\w'!?\u2080-\u209c]*(?:\.[^\W\d][\w'!?\u2080-\u209c]*)*")

_NUMBER_WORDS = {1: "one", 2: "two", 3: "three", 4: "four", 5: "five", 6: "six", 7: "seven", 8: "eight", 9: "nine"}

_KIND_WORD = {"theorem": "theorem", "lemma": "lemma", "def": "definition", "abbrev": "definition",
              "instance": "instance", "structure": "structure", "class": "class", "inductive": "inductive type",
              "opaque": "definition", "axiom": "axiom", "example": "check"}


def html_unescape(s: str) -> str:
    import html as _html

    return _html.unescape(s)


def json_script(data: Any) -> Markup:
    """JSON safe to embed in a ``<script type="application/json">`` element."""
    text = json.dumps(data, ensure_ascii=False, sort_keys=True)
    return Markup(text.replace("<", "\\u003c").replace(">", "\\u003e").replace("&", "\\u0026"))


_ARG_SPLIT = re.compile(r"(\{arg\d+\})")
_ARG_NUM = re.compile(r"\{arg(\d+)\}")
_STRIP_WS = re.compile(r"(\s*)(.*?)(\s*)", re.S)
_OP_NOUN = re.compile(r"((?:[Tt]he|[Aa]n?) )?(.+?)( of .*)", re.S)
_STRIP_ANCHOR_RE = re.compile(r"</?a\b[^>]*>")
_CAP_HTML_RE = re.compile(r"^((?:<[^>]+>)*)([a-z])")


#: a key no bibliography entry has (``Site.bib_entry``)
_NO_ENTRY = object()


def _and_list(items: list[Markup]) -> Markup:
    n = len(items)
    if n == 0:
        return Markup("")
    if n == 1:
        return items[0]
    if n == 2:
        return Markup(f"{escape(items[0])} and {escape(items[1])}")
    return Markup(", ".join(str(escape(x)) for x in items[:-1]) + f" and {escape(items[-1])}")


def _mf(template: str, *args: Any) -> Markup:
    """``Markup(template).format(*args)``, which escapes each argument that is not markup: made
    as plain text where every argument is markup already (the statements of the theorems, of
    phrases that are)."""
    for a in args:
        if type(a) is not Markup:
            return Markup(template).format(*args)
    return Markup(template.format(*args))


def _or_to_list(items: list[Markup]) -> Markup:
    """Spaces a space is homeomorphic to: "A", "A or to B", "A, to B or to C"."""
    n = len(items)
    if n == 0:
        return Markup("")
    if n == 1:
        return items[0]
    rest = [f"to {escape(x)}" for x in items[1:]]
    return Markup(", ".join([str(escape(items[0])), *rest[:-1]]) + f" or {rest[-1]}")


def _not_list(items: list[Markup]) -> Markup:
    """Adjectives a subject lacks: "not A", "neither A nor B", "not A, B or C"."""
    n = len(items)
    if n == 1:
        return Markup(f"not {escape(items[0])}")
    if n == 2:
        return Markup(f"neither {escape(items[0])} nor {escape(items[1])}")
    return Markup("not " + ", ".join(str(escape(x)) for x in items[:-1]) + f" or {escape(items[-1])}")


def _cap(text: str) -> str:
    """Capitalise a leading Latin letter (so "σ-compact" keeps its σ)."""
    return text[0].upper() + text[1:] if text and "a" <= text[0] <= "z" else text


_IT_MARKUP = Markup("it")


def _cap_html(text: Markup) -> Markup:
    """Capitalise the first Latin letter of HTML text, after any leading tags."""
    s = str(text)
    if s and "a" <= s[0] <= "z":
        return Markup(s[0].upper() + s[1:])
    m = _CAP_HTML_RE.match(s)
    return Markup(s[:m.start(2)] + m.group(2).upper() + s[m.end(2):]) if m else Markup(s)


def _var(v: str) -> Markup:
    return Markup(math_html(v, False, "variable"))


def _variables(n: int) -> list[str]:
    names = ["X", "Y", "Z", "W"]
    return names[:n] if n <= len(names) else [f"X{i}" for i in range(1, n + 1)]


def _normal_awaiting(awaiting) -> list[tuple[str, str]]:
    """Canonical order: spaces as they occur, then values and theorems by id,
    so that the browser's decision procedure can reproduce it exactly."""
    spaces = list(dict.fromkeys(i for k, i in awaiting if k == "space"))
    values = sorted({i for k, i in awaiting if k == "value"})
    theorems = sorted({i for k, i in awaiting if k == "theorem"})
    return [("space", i) for i in spaces] + [("value", i) for i in values] + [("theorem", i) for i in theorems]


def _expr_leaves_list(e: Expr) -> list[str]:
    return list(_expr_leaves(e))


def _expr_leaves(e: Expr) -> Iterable[str]:
    if isinstance(e, SolutionExpression):
        return
    if isinstance(e, str):
        yield e
    else:
        for a in e[1]:
            yield from _expr_leaves(a)


@dataclass
class BuildResult:
    out: Path
    pages: list[Path]
    #: the site model; None for a build whose output was current, which loads the cached model
    #: when :attr:`site` is first read
    _site: Site | None
    #: the HTML pages the check of the output scanned and whose links it resolved (``check.check_output``)
    checked_pages: int = 0
    #: with ``scan_resources``: what the output would load from another host
    #: (``check.external_resources``, from the same parse of each page as the check)
    external_resources: tuple[str, ...] | None = None
    site_loader: Callable[[], Site] | None = field(default=None, repr=False)
    cached_exclusions: list[str] | None = field(default=None, repr=False)

    @property
    def site(self) -> Site:
        if self._site is None:
            assert self.site_loader is not None
            self._site = self.site_loader()
        return self._site

    def exclusion_lines(self) -> list[str]:
        """What was left out as not yet verified in Lean (``Exclusions.lines``)."""
        if self._site is None and self.cached_exclusions is not None:
            return self.cached_exclusions
        return self.site.exclusions.lines()

    @property
    def exclusions(self) -> Exclusions:
        return self.site.exclusions


#: the processes that derive the rows under each axiom for a model computed with ``aside``
CASE_PROCESSES = 2

#: a content of at least this many spaces is validated in a process of its own (:func:`build_site`)
VALIDATE_ASIDE_MIN_SPACES = 200


#: the collector's first threshold while a build in one process renders (Python's own is 2000)
RENDER_GC_THRESHOLD = 100_000
#: how long the rendering thread runs before it gives way to a waiting thread (seconds)
RENDER_SWITCH_INTERVAL = 0.0005

#: how long a forked process of the model may take before it is given up (seconds); the tasks
#: take a few seconds each
ASIDE_TIMEOUT = 600.0


def _aside(task: Callable[[], Any]) -> Callable[[], tuple[Any] | None]:
    """Start ``task()`` in a forked process, which shares this one's memory as it is now. The
    function returned waits for it and gives ``(its result,)``; it raises the :class:`SiteError`
    the task raised, and gives None if the process failed in any other way (the caller then runs
    the task itself, which raises what it raised). Whatever the task changes is lost with its
    process: only the result comes back."""
    import pickle

    r, w = os.pipe()
    with warnings.catch_warnings():
        # (CPython warns of a fork while other threads run: see parallel.start_method)
        warnings.simplefilter("ignore", DeprecationWarning)
        pid = os.fork()
    if pid == 0:
        import gc
        gc.disable()
        code = 1
        try:
            from .parallel import die_with_parent

            die_with_parent()
            os.close(r)
            try:
                out: tuple = (True, task())
            except SiteError as exc:
                out = (False, str(exc))
            with os.fdopen(w, "wb") as f:
                pickle.dump(out, f, protocol=pickle.HIGHEST_PROTOCOL)
            code = 0
        finally:
            os._exit(code)
    os.close(w)
    done: list = []

    def finish():
        if not done:
            chunks: list[bytes] = []
            deadline = time.monotonic() + ASIDE_TIMEOUT
            with os.fdopen(r, "rb", buffering=0) as f:
                while True:
                    left = deadline - time.monotonic()
                    if left <= 0 or not select.select([f], [], [], left)[0]:
                        os.kill(pid, signal.SIGKILL)  # stuck: the caller does the task itself
                        chunks = []
                        break
                    chunk = f.read(1 << 20)
                    if not chunk:
                        break
                    chunks.append(chunk)
            _, status = os.waitpid(pid, 0)
            data = b"".join(chunks)
            done.append(pickle.loads(data) if status == 0 and data else None)
        if done[0] is None:
            return None
        ok, value = done[0]
        if not ok:
            raise SiteError(value)
        return (value,)

    return finish


def _data_aside(site: Site) -> Callable[..., None]:
    """Start :meth:`Site.write_data` in a forked process; the function returned waits for it
    (and that is all it does, called with False: for a build that has failed). What it appended
    to the exclusions is appended then, after what was recorded meanwhile, as if it had run then
    (so :func:`.parallel.render_pages` does with its ``meanwhile``)."""
    ex = site.exclusions
    names = [f.name for f in dataclasses.fields(ex) if isinstance(getattr(ex, f.name), list)]

    def task() -> dict[str, list]:
        before = {name: len(getattr(ex, name)) for name in names}
        site.write_data()
        return {name: getattr(ex, name)[n:] for name, n in before.items() if len(getattr(ex, name)) > n}

    wait = _aside(task)

    def finish(adopt: bool = True) -> None:
        if not adopt:
            try:
                wait()
            except SiteError:
                pass
            return
        done = wait()
        if done is None:  # the process failed: here it fails with its error
            if site._staging is not None:
                shutil.rmtree(site._staging / "static", ignore_errors=True)
            site.write_data()
            return
        site._data_written = True
        for name, items in done[0].items():
            current = getattr(ex, name)
            current.extend(x for x in items if name != "links" or x not in current)

    return finish


def _prose(c: Content) -> Iterator[str]:
    """The bodies of the content's records, of their results and of their values."""
    for records in (c.spaces, c.theorems, c.properties, c.families, c.operators, c.axioms, c.slices):
        for r in records.values():
            if getattr(r, "body", None):
                yield r.body
            for res in getattr(r, "results", {}).values():
                if getattr(res, "body", None):
                    yield res.body
            values = getattr(r, "values", None)  # (a space's values, a family's)
            for v in (values.values() if isinstance(values, dict) else values or ()):
                if getattr(v, "body", None):
                    yield v.body


def _laps() -> Callable[[str], None]:
    """With ``TBX_SITE_TIMING`` set, a function that prints the time since its last call (or since
    this one) under a name, to stderr: where a build's time goes."""
    import sys

    if not os.environ.get("TBX_SITE_TIMING"):
        return lambda name: None
    last = [time.perf_counter()]

    def lap(name: str) -> None:
        now = time.perf_counter()
        print(f"[site] {name}: {now - last[0]:.1f}s", file=sys.stderr, flush=True)
        last[0] = now

    return lap


def build_site(out_dir: Path | str, content_dir: Path | str = CONTENT_DIR, config: SiteConfig | None = None,
               sources: Sources | None = None, with_sources: bool = True, jobs: int | None = None,
               scan_resources: bool = False, *, incremental: bool = False,
               cache_dir: Path | str | None = None, content: Content | None = None) -> BuildResult:
    """Build the site into ``out_dir``. ``sources`` defaults to the real source layers (or none,
    with ``with_sources=False``, e.g. for a synthetic fixture). The result's ``exclusions`` says
    what was left out as not yet verified in Lean.

    ``jobs`` processes render and check the pages (:mod:`.parallel`; the output is the same for
    any number). By default, :func:`.parallel.default_jobs`, for a site of at least
    :data:`.parallel.PARALLEL_MIN_PAGES` pages; ``jobs=1`` renders in this process. With
    ``scan_resources``, the result also has ``external_resources`` of the output.

    When ``incremental`` is true and ``sources`` is not overridden, the build caches the computed
    :class:`Site` model, per-page link-check scans, and input fingerprints under ``cache_dir``
    (defaulting to ``work/site-cache/<key>/``) so edits to journal articles, templates, or static
    assets re-render only the affected pages."""
    from . import incremental as inc_mod
    from . import parallel

    if jobs is not None and jobs < 1:
        raise SiteError(f"jobs must be at least 1 (got {jobs})")
    config = config or SiteConfig()
    out_path = Path(out_dir)
    content_path = Path(content_dir)
    use_cache = incremental and sources is None
    resolved_cache: Path | None = None
    fingerprints: dict[str, Any] | None = None
    if use_cache:
        resolved_cache = (
            Path(cache_dir).resolve() if cache_dir is not None
            else inc_mod.default_cache_dir(out_path, content_path, config, with_sources)
        )
        hit = inc_mod.try_incremental_build(
            out_path, content_path, config, with_sources, jobs, scan_resources,
            cache_dir=resolved_cache,
        )
        if hit is not None:
            return hit
        # taken before the build reads its inputs: an edit made while it runs is seen by the next
        fingerprints = inc_mod.compute_fingerprints(content_path, config, with_sources,
                                                    stat_cache=inc_mod._stat_cache(resolved_cache))
    lap = _laps()
    # (loading, validating and the model make objects that are kept: see _no_collection)
    with _no_collection():
        c = content if content is not None else load_content(content_path)
        if sources is None:
            sources = load_sources() if with_sources else Sources()
        lap("load")
        def invalid(problems: list[str]) -> SiteError:
            return SiteError("content is invalid; run `python -m topology_by_example.content check`:\n  "
                             + "\n  ".join(problems))

        if jobs != 1 and len(c.spaces) >= VALIDATE_ASIDE_MIN_SPACES and parallel.start_method() == "fork":
            # Warm the solutions and reconstruction catalogue-target caches concurrently with
            # prefetch_space_rows (whose Rust propagation releases the GIL) once before forking so
            # validate_content, _studies_aside, and catalogue() share parsed awards, mined targets,
            # and ZFC rows via copy-on-write instead of each re-reading thousands of files.
            def _warm_solutions_and_targets() -> None:
                try:
                    from ..open_problems import DEFAULT_SOLUTIONS_PATH, load_solutions
                    if DEFAULT_SOLUTIONS_PATH.is_dir():
                        load_solutions(DEFAULT_SOLUTIONS_PATH)
                    from ..reconstruction import catalogue_targets
                    catalogue_targets(c)
                except Exception:  # noqa: BLE001
                    pass

            warm_t = threading.Thread(target=_warm_solutions_and_targets, name="warm-sols")
            warm_t.start()
            try:
                from ..content import prefetch_space_rows
                prefetch_space_rows(c, c.spaces)
                for sid in c.spaces:
                    space_row(c, sid)
            except Exception:  # noqa: BLE001
                pass
            finally:
                warm_t.join()
            # a large content is validated by another process while this one computes the model
            wait = _aside(lambda: validate_content(c, sources.refs))
            validated = lambda: validate_content(c, sources.refs) if (done := wait()) is None else done[0]  # noqa: E731
            # ... and another parses every formula of the prose once, for all the rendering processes
            formulas = _aside(lambda: valid_formulas(_prose(c)))
        else:
            problems = validate_content(c, sources.refs)
            if problems:
                raise invalid(problems)
            validated = None
        try:
            site = Site(c, out_path, config, sources, aside=validated is not None, validated=True)
        except BaseException:
            problems = validated() if validated is not None else []
            if problems:  # the model of an invalid content may well fail: say what is invalid
                raise invalid(problems) from None
            raise
        # The content and the model are read from here on, never freed: they are set aside (as
        # for rendering, below) while the collector is still off, whose first collection would
        # otherwise walk all of them (seconds, with millions of objects made since the last).
        import gc

        gc.freeze()
    lap("model")
    try:
        if validated is not None:
            problems = validated()
            if problems:
                raise invalid(problems)
            linted = formulas()
            if linted is not None:
                accept_formulas(linted[0])
        if config.strict and site.exclusions.unverified:
            raise SiteError("--strict: rows or cells are not verified in Lean:\n  "
                            + "\n  ".join(site.exclusions.lines()))
        use_parallel = False
        if jobs is None:
            if len(site.page_specs()) >= parallel.PARALLEL_MIN_PAGES:
                jobs = parallel.default_jobs()
                n_py = len(site.python_page_specs())
                if not os.environ.get(parallel.JOBS_ENV, "").strip():
                    if n_py <= 800 and parallel.start_method() == "fork" and site._has_native_pages():
                        jobs = 1
                        use_parallel = True
                    elif n_py <= 1500:
                        jobs = min(jobs, 2)
                use_parallel = use_parallel or jobs != 1
            else:
                jobs = 1
        else:
            use_parallel = jobs != 1
    except BaseException:
        gc.unfreeze()
        raise
    import contextlib

    with contextlib.ExitStack() as frozen:
        frozen.callback(gc.unfreeze)
        site.prepare_output(scan_resources)
        # Compact duplicate links in Rust before IPC/check_output: mode 2 (per-dir + self-link
        # verification) for non-cached full builds, mode 1 (per-page dedup) for incremental cache.
        site._compact_links_mode = 1 if use_cache else 2
        if use_parallel and parallel.start_method() == "fork":
            # Warm read-only caches once before forking so every rendering worker shares them via
            # copy-on-write instead of rebuilding Lean decl hrefs, near-space rows, implications,
            # the Lean syntax highlighter, and the native cell/example tables separately.
            # Build _native_highlighter on a background thread (its Rust construction releases the
            # GIL) overlapped with glossary/near-spaces/cardinals/cell_table, joining BEFORE fork.
            hl_err: list[BaseException] = []

            def _warm_hl() -> None:
                try:
                    _ = site._native_highlighter
                except BaseException as exc:  # noqa: BLE001
                    hl_err.append(exc)

            hl_t = threading.Thread(target=_warm_hl, name="warm-hl") if site.lean_dir is not None else None
            if hl_t is not None:
                hl_t.start()
            try:
                _ = site.nav_groups
                _ = site.implications
                if not isinstance(site.lean_decl, _LazyDeclMap):
                    _ = site.lean_decl_hrefs
                # Warm _near_spaces (read by both family.html workers and native space_pages) and
                # glossary_items (read by both list_glossary.html/glossary workers and _data_aside).
                _ = site._near_spaces
                _ = site.glossary_items
                _ = site._theorem_impossible_index
                _ = site._induced_by_char
                _ = site._space_examples_index
                _ = site._axiom_derived_values
                if site.cardinals is not None:
                    site.cardinals.warm_matrices()
                ct = views.cell_table(site)
                if ct is None:
                    _ = site._theorem_uses_index
                et = views.example_table(site)
                if et is None:
                    _ = site._theorem_witnessed_index
                else:
                    for sid, st in site.studies.items():
                        if st.occurring:
                            et.items(sid, "../", list(range(len(st.occurring))))
            finally:
                if hl_t is not None:
                    hl_t.join()
            if hl_err:
                raise hl_err[0]
        try:
            # the model is read, never freed: the collector need not walk it for every page, nor
            # (all of it, at once) before the build is over
            gc.freeze()
            frozen.callback(gc.unfreeze)
            # ... and a page makes tens of thousands of short-lived containers, hardly any of
            # them in cycles: the collector looks at them a fraction as often
            frozen.callback(gc.set_threshold, *gc.get_threshold())
            gc.set_threshold(RENDER_GC_THRESHOLD, *gc.get_threshold()[1:])
            # the native renderer's threads ask this process for what they leave to Python
            # (a few thousand short questions): each waits for this thread to give way, which
            # by default it does every 5 ms, so their pages would finish long after its own
            frozen.callback(sys.setswitchinterval, sys.getswitchinterval())
            sys.setswitchinterval(RENDER_SWITCH_INTERVAL)
            # (in the parent of rendering processes too: it renders the native pages meanwhile)
            if not use_parallel:
                # the data files need none of the pages: where the parts of the model had
                # processes of their own, another writes them while this one renders
                data_done = _data_aside(site) if validated is not None and parallel.start_method() == "fork" else None
                try:
                    site.build_pages()
                except BaseException:
                    if data_done is not None:
                        data_done(False)  # (not left writing into a directory that is being removed)
                    raise
                if data_done is not None:
                    data_done()
            else:
                # the workers render while this process renders the native pages; the data files
                # are written by a process of their own where one may be forked (as above), and
                # otherwise by this one after its pages
                data_done = _data_aside(site) if validated is not None and parallel.start_method() == "fork" else None
                try:
                    parallel.render_pages(site, jobs, meanwhile=site.build_native_pages if data_done is not None
                                          else lambda: (site.build_native_pages(), site.write_data()))
                except BaseException:
                    if data_done is not None:
                        data_done(False)
                    raise
                if data_done is not None:
                    data_done()
            lap("render")
            with _no_collection():  # (the data files and the link check make objects, no garbage)
                pages = site.write()
        except BaseException:
            site.discard_output()
            raise
        lap("write")
        # every page was scanned as it was rendered: the check only resolves the links
        try:
            with _no_collection():
                check = check_output(site.out, site.scans, scan_resources)
        finally:
            site.finish_cleanup()
        lap("check")
        if check.problems:
            raise SiteError(f"{len(check.problems)} problem(s) in the built site:\n  " + "\n  ".join(check.problems[:50]))
        resources = None if check.resources is None else tuple(check.resources)
        if use_cache and resolved_cache is not None and fingerprints is not None:
            inc_mod.save_cache(resolved_cache, site, fingerprints, checked_pages=check.pages, resources=resources)
        return BuildResult(site.out, pages, site, check.pages, resources)


__all__ = ["BuildResult", "SiteConfig", "SiteError", "Sources", "build_site", "load_sources", "grid_totals"]
