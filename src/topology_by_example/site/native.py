"""The pages the Rust renderer (``rust/tbe-site``, through ``_query``) renders for the builder.

The Rust renderer renders the same templates with MiniJinja, byte for byte as Jinja renders them
here, in parallel threads, and writes and scans each page for the site check as it goes. This
module hands it the data the templates read (as JSON) and a host object that answers what the
native code leaves to Python: Markdown outside its subset, code the fast highlighter leaves to
Pygments, the TeX lint and unusual character references. ``tests/test_site_data.py`` compares the
pages with the ones Jinja renders.

Only the Lean library's module pages are rendered natively so far.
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
from .views import Pieces

if TYPE_CHECKING:
    from .build import Site

#: the templates directory
TEMPLATES = Path(__file__).parent / "templates"
#: the root of the site, in fragments Python renders for the native renderer
ROOT_SENTINEL = "\x01"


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


def lean_data(site: Site, proofs: list[list[str | None]]) -> str:
    """What the Lean module pages read, as JSON (see ``tbe_site::lean::LeanSite``)."""
    from .build import _KIND_WORD, _is_url, mathjax_config

    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    decls = {name: m.page + "#" + fragment(d.anchor) for name, (m, d) in site.lean_decl.items()}
    mathlib = {}
    for name, hit in site.mathlib_decls.items():
        url = site.mathlib_module_url(hit.module)
        if url:
            mathlib[name] = url
    modules = []
    for m, mproofs in zip(site.lean_modules, proofs, strict=True):
        index = {id(d): k for k, d in enumerate(m.decls)}
        out_decls = []
        for d, proof in zip(m.decls, mproofs, strict=True):
            # a certificate's page lists the declarations it does not show by name, kind and line
            shown = not m.certificate_mode or m.is_endpoint(d)
            out_decls.append({
                "kind": d.kind, "name": d.name, "anchor": d.anchor, "line": d.line,
                "namespace": d.namespace, "opens": list(d.opens), "doc": d.doc if shown else None,
                "statement": d.statement if shown else "", "proof": proof if shown else None, "label": d.label,
                "heading": None if d.subject is None else str(site.decl_heading(m, d, ROOT_SENTINEL)),
            })
        modules.append({
            "name": m.name, "path": m.path, "page": m.page, "raw_page": m.raw_page, "title": m.title,
            "compact": m.compact, "certificate_mode": m.certificate_mode,
            "endpoint_names": sorted(x for x in m.endpoint_names if x is not None),
            "endpoint_anchors": sorted(m.endpoint_anchors),
            "imports": list(m.imports),
            "items": [{"kind": i.kind, "text": i.text, "namespace": i.namespace, "opens": list(i.opens),
                       "decl": None if i.decl is None else index[id(i.decl)]} for i in m.items],
            "decls": out_decls,
        })
    source_rel = {}
    if not cfg.source_base_url:
        for m in site.lean_modules:
            source_rel[m.path] = Path(os.path.relpath(site.repo_root / m.path, site.out)).as_posix()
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
        "decls": decls, "mathlib_decls": mathlib,
        "uses": [[[page, anchor], [[_text(label), href] for label, href in uses]]
                 for (page, anchor), uses in site.decl_uses.items()],
        "title_plain": {m.title: site.lean_doc_plain(m.title) for m in site.lean_modules},
        "modules": modules,
    }
    # ASCII: Lean's text has characters beyond U+FFFF, which would make the string 4 bytes a
    # character
    return json.dumps(data)


def start_lean_pages(site: Site, out: Path, resources: bool) -> Callable[[], dict[str, PageScan | None]]:
    """Start rendering, writing (below ``out``) and scanning every Lean module page in another
    thread (the pages are rendered by native code, which asks this process only for what
    :class:`_Host` answers); what is returned waits for it and gives the scan of each page, or
    None where the native scanner leaves it to ``html.parser`` (the check reads it back)."""
    proofs = site.__dict__.get("_native_lean_proofs")
    if proofs is None:
        raise SiteError("the Lean modules' proofs were released before the native renderer had them")
    data = lean_data(site, proofs)
    pages = _query.LeanPages(data)
    del data  # parsed: only the native copy is needed while rendering
    host = _Host(site)
    result: dict[str, Any] = {}

    def run() -> None:
        try:
            result["written"] = pages.render(TEMPLATES, out, resources, host, SiteError)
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


_ASCII = bytes(range(128))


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
    renderer = _query.PageRenderer(head, TEMPLATES, _Host(site))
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
    text = json.dumps([{"path": path, "template": template, "context": _jsonable(context)}
                       for path, template, context in pages], ensure_ascii=False)
    # Python's own classification of the characters beyond ASCII
    # (the characters beyond ASCII alone: the bytes of the others are dropped before the text
    # is looked through)
    chars = {c: c.isalnum() + 2 * c.isalpha() for c in set(text.encode().translate(None, _ASCII).decode())}
    batch = '{"chars": ' + json.dumps(chars, ensure_ascii=False) + ', "pages": ' + text + "}"
    renderer = view_renderer(site)
    strings = site.view_strings.strings
    sent = site.__dict__.get("_view_strings_sent", 0)
    if len(strings) > sent:
        renderer.add_strings(strings[sent:])
        site.__dict__["_view_strings_sent"] = len(strings)

    def render() -> list[tuple[str, PageScan | None]]:
        written = renderer.render(batch, out, resources, parallel, SiteError)
        return [(path, None if scan is None else PageScan.of(native_page(scan))) for path, scan in written]

    return render


def render_view_pages(site: Site, pages: list[tuple[str, str, dict[str, Any]]], out: Path, resources: bool,
                      parallel: bool) -> list[tuple[str, PageScan | None]]:
    """:func:`start_view_pages`, and the pages rendered."""
    return start_view_pages(site, pages, out, resources, parallel)()
