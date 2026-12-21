"""The pages the Rust renderer (``rust/tbe-site``, through ``_query``) renders for the builder.

The Rust renderer renders the same templates with MiniJinja, byte for byte as Jinja renders them
here. This module hands it what the templates read and a host object that answers what the
native code leaves to Python: Markdown outside its subset, code the fast highlighter leaves to
Pygments, the TeX lint and unusual character references. Three kinds of page:

- the Lean library's module pages (:func:`start_lean_pages`), from the modules themselves, in
  threads, written and scanned as they are rendered (``tests/test_site_data.py`` compares them
  with the pages Jinja renders);
- the pages whose templates read only a view (:data:`VIEW_TEMPLATES`, :func:`start_view_pages`):
  plain data, converted once to the renderer's own values, rendered in threads likewise (what
  has an item for every cell is markup of the native cell table, ``views.cell_table``, which the
  renderer writes where the page prints it);
- every other page (:func:`live_html`): its template reads the builder itself, so the renderer
  asks Python for each attribute, item and call as Jinja would, in the thread that asks for the
  page; and the macros the makers of views call (:class:`Macros`).

So a build renders no page with Jinja, which stays as the reference
(``tests/test_native_site.py``, ``Site.render_html_jinja``).
"""

from __future__ import annotations

import json
import os
import threading
from html import unescape
from pathlib import Path
from typing import TYPE_CHECKING, Any, Callable

from markupsafe import Markup

from .. import _query
from .check import PageScan, _UNESCAPE_ATTR, native_page
from .lean_pages import _FAST_ERR_KWS, _FAST_WORD_KWS, FAST_OPS, fragment
from .render import SiteError, lint_tex
from .views import LeanCode, Pieces

if TYPE_CHECKING:
    from .build import Site

#: the templates directory
TEMPLATES = Path(__file__).parent / "templates"
#: the root of the site, in fragments Python renders for the native renderer
ROOT_SENTINEL = "\x01"
#: Whether the pages the native renderer writes are scanned twice: from what it noted as it
#: wrote them (the links of a block of highlighted Lean, and of the items of a list of examples,
#: which the scan then does not read: what a build does), and whole; it is an error for the two
#: scans of a page to differ (``tests/test_native_site.py``).
CHECK_SCANS = bool(os.environ.get("TBX_SITE_CHECK_SCANS"))


def _text(x: Any) -> dict[str, str]:
    return {"h": str(x)} if isinstance(x, Markup) else {"s": x}


#: Held by whatever uses the builder's state: the native renderer's threads call the host below
#: while this process may be rendering a page of its own (:meth:`.Site.build_pages`), and the
#: builder (its Markdown converter, its memos) serves one caller at a time.
HOST_LOCK = threading.RLock()


class _Host:
    """What the native renderer asks of Python (see the ``Host`` trait of ``tbe-site``)."""

    def __init__(self, site: Site) -> None:
        self.site = site

    def markdown(self, text: str) -> str:
        with HOST_LOCK:
            md = self.site.renderer._md_plain
            md.reset()
            return md.convert(text)

    def highlight(self, code: str, root: str, namespace: str, opens: list[str], self_href: str | None) -> str:
        from .lean_pages import highlight

        with HOST_LOCK:
            return str(highlight(code, self.site.lean_resolver(root), namespace, tuple(opens), self_href))

    def lean_doc(self, text: str, root: str, namespace: str, opens: list[str], top: bool) -> str:
        with HOST_LOCK:
            return str(self.site.lean_doc(text, root, namespace, tuple(opens), top=top))

    @staticmethod
    def lint_tex(latex: str, where: str) -> None:
        with HOST_LOCK:
            lint_tex(latex, where)

    @staticmethod
    def unescape(s: str) -> str:
        return unescape(s)

    @staticmethod
    def unescape_attr(s: str) -> str:
        return _UNESCAPE_ATTR(s)


def lean_proofs(site: Site) -> list[list[str | None]]:
    """Each module's declarations' proofs, before :meth:`.Module.release_proofs` drops them."""
    return [[d.proof for d in m.decls] for m in site.lean_modules]


def lean_data(site: Site) -> str:
    """What the Lean module pages read, as JSON (see ``tbe_site::lean::LeanSite``), but the
    large parts, which the binding reads from the builder's objects (:func:`lean_pages`): each
    module's declarations and items, and each declaration's page."""
    from .build import _KIND_WORD, _is_url, mathjax_config

    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    mathlib = {}
    for name, hit in site.mathlib_decls.items():
        url = site.mathlib_module_url(hit.module)
        if url:
            mathlib[name] = url
    modules = []
    for m in site.lean_modules:
        modules.append({
            "name": m.name, "path": m.path, "page": m.page, "raw_page": m.raw_page, "title": m.title,
            "compact": m.compact, "certificate_mode": m.certificate_mode,
            "endpoint_names": sorted(x for x in m.endpoint_names if x is not None),
            "endpoint_anchors": sorted(m.endpoint_anchors),
            "imports": list(m.imports),
        })
    source_rel = {}
    if not cfg.source_base_url:
        out_str = str(site.out)
        root_dir = site.repo_root
        dir_rel: dict[str, str] = {}
        for m in site.lean_modules:
            p = m.path
            slash = p.rfind("/")
            parent = p[:slash] if slash >= 0 else ""
            base = p[slash + 1:] if slash >= 0 else p
            rel_parent = dir_rel.get(parent)
            if rel_parent is None:
                rel_parent = Path(os.path.relpath(root_dir / parent if parent else root_dir, out_str)).as_posix()
                dir_rel[parent] = rel_parent
            source_rel[p] = base if rel_parent == "." else f"{rel_parent}/{base}"
    title_plain = {}
    for m in site.lean_modules:
        t = m.title
        if t not in title_plain:
            title_plain[t] = t if ("$" not in t and "`" not in t) else site.lean_doc_plain(t)
    data = {
        "title": cfg.title,
        "source_base_url": cfg.source_base_url or None,
        "source_rel": source_rel,
        "drafts": bool(site.drafts),
        "nav_groups": [[heading, [{"path": x["path"], "label": _text(x["label"]), "section": x["section"],
                                   "count": x["count"], "children": [[h, _text(n)] for h, n in x["children"]]}
                                  for x in items]] for heading, items in site.nav_groups],
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "kind_word": _KIND_WORD,
        "mathlib_repo": site.mathlib_repo,
        "mathlib_commit": site.src.mathlib_snapshot.get("commit") or None,
        "module_pages": {name: m.page for name, m in site.lean_module.items()},
        "word_kws": sorted(_FAST_WORD_KWS), "err_kws": sorted(_FAST_ERR_KWS), "ops": list(FAST_OPS),
        "mathlib_decls": mathlib,
        "uses": [[[page, anchor], [[_text(label), href] for label, href in uses]]
                 for (page, anchor), uses in site.decl_uses.items()],
        "title_plain": title_plain,
        "modules": modules,
    }
    dumped = _query.json_dumps(data, sort_keys=False, ensure_ascii=False, compact=True) if hasattr(_query, "json_dumps") else None
    return dumped if dumped is not None else json.dumps(data)


def lean_pages(site: Site, proofs: list[list[str | None]] | bool) -> Any:
    """The native renderer's copy of what the Lean module pages read (``_query.LeanPages``)."""
    def heading(m: Any, d: Any) -> str:
        return str(site.decl_heading(m, d, ROOT_SENTINEL))

    return _query.LeanPages(
        lean_data(site), site.lean_modules, None if proofs is True else proofs, site.lean_decl_hrefs, heading
    )


def start_lean_pages(site: Site, out: Path, resources: bool) -> Callable[[], dict[str, PageScan | None]]:
    """Start rendering, writing (below ``out``) and scanning every Lean module page in another
    thread (the pages are rendered by native code, which asks this process only for what
    :class:`_Host` answers); what is returned waits for it and gives the scan of each page, or
    None where the native scanner leaves it to ``html.parser`` (the check reads it back)."""
    proofs = site.__dict__.get("_native_lean_proofs")
    if proofs is None:
        raise SiteError("the Lean modules' proofs were released before the native renderer had them")
    pages = lean_pages(site, proofs)
    host = _Host(site)
    result: dict[str, Any] = {}

    def run() -> None:
        try:
            compact = getattr(site, "_compact_links_mode", 0)
            result["written"] = pages.render(TEMPLATES, out, resources, host, SiteError, CHECK_SCANS, compact)
        except BaseException as e:  # raised again by ``finish``, in the thread that waits
            result["error"] = e

    thread = threading.Thread(target=run, name="lean-pages")
    thread.start()

    def finish() -> dict[str, PageScan | None]:
        thread.join()
        if "error" in result:
            raise result["error"]
        return {path: None if scan is None else PageScan.of(native_page(scan)) for path, scan in result["written"]}

    return finish


def render_lean_pages(site: Site, out: Path, resources: bool) -> dict[str, PageScan | None]:
    """Render, write (below ``out``) and scan every Lean module page (:func:`start_lean_pages`)."""
    return start_lean_pages(site, out, resources)()


def catalogue_pages(site: Site) -> Any:
    """The native renderer's copy of what the catalogue problem pages read (``_query.CataloguePages``)."""
    from markupsafe import escape as html_escape

    from ..open_problems import (
        PROVENANCE_LABELS,
        SIDE_LABELS,
        STATE_LABELS,
        TIER_DESCRIPTIONS,
        TYPE_SLUGS,
        extract_lean_declaration_source,
    )
    from ..scoring import POINTS_PER_BIT
    from .build import NATIVE_HIGHLIGHT, _is_url, mathjax_config
    from .render import _NOTATION_OPS, _NOTATION_SINGLE, _NOTATION_WORDS, _SUB, _SUP, notation_html, notation_text

    cat = site.catalogue
    assert cat is not None
    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)

    sources_map: dict[str, dict[str, Any]] = {}
    for p in cat.problems:
        sid = p.source_id
        if sid in sources_map:
            continue
        cit = cat.source_citation(sid)
        base_plain = cit.formatted("")
        if site.bib_entry(sid) is not None:
            bib_href = f"../bibliography.html#bib-{sid}"
            head_html = f'<a href="../bibliography.html#bib-{html_escape(sid)}">{notation_html(base_plain, p.id)}</a>'
        else:
            bib_href = None
            head_html = str(notation_html(base_plain, p.id))
        sources_map[sid] = {"base_plain": base_plain, "head_html": head_html, "bib_href": bib_href}

    head = json.dumps({
        "site": _jsonable({"config": {"title": cfg.title}, "drafts": bool(site.drafts),
                           "nav_groups": site.nav_groups}),
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "notation": {"words": _NOTATION_WORDS, "ops": _NOTATION_OPS, "single": "".join(sorted(_NOTATION_SINGLE))},
        "scripts": {"sub": _SUB, "sup": _SUP},
        "points_per_bit": POINTS_PER_BIT,
        "tier_descriptions": TIER_DESCRIPTIONS,
        "side_labels": SIDE_LABELS,
        "state_labels": STATE_LABELS,
        "type_slugs": TYPE_SLUGS,
        "provenance_labels": PROVENANCE_LABELS,
        "sources": sources_map,
    })

    bonuses_by_id: dict[str, list[Any]] = {}
    for b in cat.bonuses:
        for pid in b.problem_ids:
            bonuses_by_id.setdefault(pid, []).append(b)

    consequences_by_id: dict[str, list[Any]] = {}
    if site.answer_paths:
        seen_pids: set[str] = set()
        for seed in site.answer_paths:
            pid = seed.lstrip("~")
            if pid in seen_pids or pid not in cat.by_id:
                continue
            seen_pids.add(pid)
            p = cat.by_id[pid]
            root = "../" * p.page_path.count("/")
            groups = site.catalogue_consequences(pid, root)
            if groups:
                consequences_by_id[pid] = [
                    (positive, [(other.id, negative, equivalent, steps) for other, negative, equivalent, steps in targets])
                    for positive, targets in groups
                ]

    lean_lib = getattr(site.lean_decl, "_lib", None)
    module_pages = [m.page for m in site.lean_decl._modules] if lean_lib is not None else None

    def lean_decl_lookup(lean_name: str, root: str):
        target = site.lean_decl.get(lean_name)
        if target is None:
            return None
        m, d = target
        return (d.statement + (d.proof or ""), d.namespace, list(d.opens), root + m.page + "#" + fragment(d.anchor))

    def sol_href_lookup(sol: Any, root: str):
        return site.catalogue_solution_lean_href(sol, root)

    def fallback_lean_src(entry: Any) -> str:
        return extract_lean_declaration_source(entry, site.repo_root)

    hl = site._native_highlighter if (NATIVE_HIGHLIGHT and site.lean_dir is not None) else None
    return _query.CataloguePages(
        head,
        cat.problems,
        bonuses_by_id,
        consequences_by_id,
        lean_lib,
        module_pages,
        lean_decl_lookup,
        sol_href_lookup,
        fallback_lean_src,
        notation_text,
        hl,
    )


def start_native_pages(site: Site, out: Path, resources: bool, *,
                       include_lean: bool, include_catalogue: bool) -> Callable[[], dict[str, PageScan | None]]:
    """Start rendering, writing (below ``out``) and scanning native Rust page groups (Lean module
    pages and/or open-problem catalogue pages) in one background thread."""
    lean_obj = None
    if include_lean:
        proofs = site.__dict__.get("_native_lean_proofs")
        if proofs is None:
            raise SiteError("the Lean modules' proofs were released before the native renderer had them")
        lean_obj = lean_pages(site, proofs)
    cat_obj = catalogue_pages(site) if include_catalogue else None
    host = _Host(site)
    result: dict[str, Any] = {}

    def run() -> None:
        try:
            compact = getattr(site, "_compact_links_mode", 0)
            written: list[tuple[str, Any]] = []
            if lean_obj is not None:
                written.extend(lean_obj.render(TEMPLATES, out, resources, host, SiteError, CHECK_SCANS, compact))
            if cat_obj is not None:
                written.extend(cat_obj.render(TEMPLATES, out, resources, host, SiteError, CHECK_SCANS, compact))
            result["written"] = written
        except BaseException as e:  # raised again by ``finish``, in the thread that waits
            result["error"] = e

    thread = threading.Thread(target=run, name="native-pages")
    thread.start()

    def finish() -> dict[str, PageScan | None]:
        thread.join()
        if "error" in result:
            raise result["error"]
        return {path: None if scan is None else PageScan.of(native_page(scan)) for path, scan in result["written"]}

    return finish


# ----- pages rendered from views (:mod:`.views`)

#: the templates that read only a view: their pages are rendered natively
VIEW_TEMPLATES = frozenset({"axiom.html", "bibliography.html", "cardinal.html", "catalogue_problem.html",
                            "family.html", "operator.html", "problems_domain.html", "property.html", "space.html",
                            "theorem.html"})
#: the key of a one-entry object that stands for markup (``tbe_site::pages::HTML_KEY``)
_HTML_KEY = "\x01h"
#: the key of a one-entry object that stands for the strings of the view strings with the given
#: numbers (and the strings given as themselves), joined, as markup
#: (``tbe_site::pages::PIECES_KEY``; ``views.Pieces``)
_PIECES_KEY = "\x01c"


def _jsonable(x: Any) -> Any:
    """A view as JSON data: markup marked as such, anything that is not plain data as the text
    a template would print for it."""
    t = type(x)
    if t is str or t is int or x is None or t is bool:
        return x
    if t is Markup:
        return {_HTML_KEY: x}
    if t is dict:
        return {k: _jsonable(v) for k, v in x.items()}
    if t is list or t is tuple:
        return [_jsonable(v) for v in x]
    if t is Pieces:
        return {_PIECES_KEY: x.ids}
    # (subclasses of these)
    if isinstance(x, Markup):
        return {_HTML_KEY: str(x)}
    if isinstance(x, Pieces):
        return {_PIECES_KEY: x.ids}
    if isinstance(x, (str, int)):
        return x
    if isinstance(x, dict):
        return {k: _jsonable(v) for k, v in x.items()}
    if isinstance(x, (list, tuple)):
        return [_jsonable(v) for v in x]
    return str(x)


def view_renderer(site: Site) -> Any:
    """The native renderer of this build's view pages (one for each process that renders)."""
    from .build import _is_url, mathjax_config
    from .render import _NOTATION_OPS, _NOTATION_SINGLE, _NOTATION_WORDS

    key = "_view_renderer"
    held = site.__dict__.get(key)
    if held is not None and held[0] == os.getpid():
        return held[1]
    site.__dict__.pop("_view_strings_sent", None)  # (a new renderer has none of the strings)
    src, integrity = site.config.mathjax
    vendored = not _is_url(src)
    head = json.dumps({
        "site": _jsonable({"config": {"title": site.config.title}, "drafts": bool(site.drafts),
                           "nav_groups": site.nav_groups}),
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "notation": {"words": _NOTATION_WORDS, "ops": _NOTATION_OPS, "single": "".join(sorted(_NOTATION_SINGLE))},
    })
    from .build import NATIVE_HIGHLIGHT
    hl = site._native_highlighter if (NATIVE_HIGHLIGHT and site.lean_dir is not None) else None
    renderer = _query.PageRenderer(head, TEMPLATES, _Host(site), Markup, Pieces, LeanCode if hl is not None else None, hl)
    site.__dict__[key] = (os.getpid(), renderer)
    return renderer


def start_view_pages(site: Site, pages: list[tuple[str, str, dict[str, Any]]], out: Path, resources: bool,
                     parallel: bool) -> Callable[[], list[tuple[str, PageScan | None]]]:
    """Prepare ``pages`` (path, template, the template's arguments: views), whose templates read
    only their arguments, for the native renderer. What is returned renders, writes (below
    ``out``) and scans them, and returns each page's path and its scan (None where the native
    scanner leaves the page to ``html.parser``: the check reads it back), in order; it may be
    called on another thread, the batches of a build in the order they were prepared.
    ``parallel``: in threads (not in a forked process)."""
    if not pages:
        return list
    renderer = view_renderer(site)
    strings = site.view_strings.strings
    sent = site.__dict__.get("_view_strings_sent", 0)
    if len(strings) > sent:
        renderer.add_strings(strings[sent:])
        site.__dict__["_view_strings_sent"] = len(strings)
    # the views as the renderer's own values (and Python's classification of the characters
    # beyond ASCII in them)
    batch = renderer.prepare(pages)

    def render() -> list[tuple[str, PageScan | None]]:
        compact = getattr(site, "_compact_links_mode", 0)
        written = renderer.render(batch, out, resources, parallel, SiteError, CHECK_SCANS, compact)
        return [(path, None if scan is None else PageScan.of(native_page(scan))) for path, scan in written]

    return render


def render_view_pages(site: Site, pages: list[tuple[str, str, dict[str, Any]]], out: Path, resources: bool,
                      parallel: bool) -> list[tuple[str, PageScan | None]]:
    """:func:`start_view_pages`, and the pages rendered."""
    return start_view_pages(site, pages, out, resources, parallel)()


# ----- pages that read the builder itself

#: the templates Jinja renders in a build: every other that is not a view's reads the builder as
#: it is rendered by the native renderer (:func:`live_html`). The page of a Lean module is the
#: native renderer's own (:func:`start_lean_pages`), and Jinja's only where that is turned off.
JINJA_TEMPLATES = frozenset({"lean_module.html"})


def live_html(site: Site, path: str, template: str, context: dict[str, Any]) -> str:
    """The page at ``path`` of ``template``, whose variables are ``context`` and the template
    environment's globals (``site`` among them), rendered by the native renderer: it reads the
    objects, and calls their methods, as Jinja would (``_query``'s ``site_live``). Before
    MathJax's markers are replaced."""
    root = "../" * path.count("/")
    return live_renderer(site).render_live(path, template, {"root": root, "page_path": path, **context}, SiteError)


def write_live_page(site: Site, path: str, template: str, context: dict[str, Any], out: Path,
                    resources: bool, force_math: bool) -> PageScan | None:
    """Render, apply MathJax, write to ``out / path``, and scan a live page in one Rust call."""
    root = "../" * path.count("/")
    scan = live_renderer(site).write_live(
        path, template, {"root": root, "page_path": path, **context}, out, resources, force_math, SiteError
    )
    return None if scan is None else PageScan.of(native_page(scan))


def live_renderer(site: Site) -> Any:
    """The native renderer, with the environment of the templates that read the builder."""
    renderer = view_renderer(site)
    if site.__dict__.get("_live") is not renderer:
        from jinja2.runtime import new_context

        env = site.env
        jinja_context = new_context(env, None, {}, {})
        call_filter = env.call_filter

        def apply(name: str, value: Any, args: tuple, kwargs: dict | None) -> Any:
            return call_filter(name, value, args, kwargs, context=jinja_context)

        renderer.start_live(apply, sorted(env.filters), {k: v for k, v in env.globals.items()
                                                         if k not in _JINJA_GLOBALS})
        site.__dict__["_live"] = renderer
    return renderer


class Macros:
    """The macros of a template for a page at a given depth, called from Python (as the module
    Jinja makes of the template is): each gives its fragment as markup, made by the native
    renderer."""

    def __init__(self, site: Site, template: str, root: str) -> None:
        self._call = live_renderer(site).call_macro
        self._where = (template, root)

    def __getattr__(self, name: str) -> Callable[..., Markup]:
        call, (template, root) = self._call, self._where

        def macro(*args: Any, **kwargs: Any) -> Markup:
            with HOST_LOCK:
                return Markup(call(template, root, name, args, SiteError, kwargs or None))

        self.__dict__[name] = macro
        return macro


def _jinja_globals() -> frozenset[str]:
    from jinja2.defaults import DEFAULT_NAMESPACE

    return frozenset(DEFAULT_NAMESPACE)


#: Jinja's own globals (``range``, ``namespace``...), which the native renderer has as its own
_JINJA_GLOBALS = _jinja_globals()
