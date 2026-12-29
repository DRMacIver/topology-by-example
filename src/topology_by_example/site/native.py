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

from markupsafe import Markup, escape as _markupsafe_escape

from .. import _query
from .check import Ids, Links, PageScan, _UNESCAPE_ATTR, native_page
from .lean_pages import _FAST_ERR_KWS, _FAST_WORD_KWS, FAST_OPS, fragment
from .parallel import return_freed_memory
from .render import SiteError, lint_tex
from .views import LeanCode, Pieces

if TYPE_CHECKING:
    from .build import Site

def _used_in_direct(groups: Any, sid: str, root: str) -> str:
    """Direct equivalent of ``_macros.html`` ``used_in(groups, sid)`` without loading Jinja."""
    if not groups:
        return ""
    parts: list[str] = ['<p class="how used-in">Used in: ']
    root_esc = str(_markupsafe_escape(root))
    last_text: Any = None
    first = True
    for _g, xs in groups:
        for x in xs:
            if not first:
                parts.append("; ")
            first = False
            text = x.local if x.space == sid else x.label
            last_text = text
            parts.append(f'<a href="{root_esc}{_markupsafe_escape(x.href)}">{_markupsafe_escape(text)}</a>')
    end_q = False
    if last_text is not None:
        if isinstance(last_text, str) and "<" not in last_text:
            end_q = " ".join(last_text.split()).endswith("?")
        else:
            end_q = Markup(last_text).striptags().endswith("?")
    parts.append("</p>" if end_q else ".</p>")
    return "".join(parts)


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
_MD_PLAIN_LOCK = threading.Lock()
_TEX_LINT_LOCK = threading.Lock()
_HIGHLIGHT_LOCK = threading.Lock()


class _Host:
    """What the native renderer asks of Python (see the ``Host`` trait of ``tbe-site``)."""

    def __init__(self, site: Site) -> None:
        import markdown

        self.site = site
        # Dedicated Markdown instance for fallback conversions so Rust worker threads never stall
        # behind HOST_LOCK while the main thread prepares space/theorem/catalogue page batches.
        self._md_plain = markdown.Markdown(extensions=["tables", "fenced_code", "sane_lists"])

    def markdown(self, text: str) -> str:
        with _MD_PLAIN_LOCK:
            md = self._md_plain
            md.reset()
            return md.convert(text)

    def highlight(self, code: str, root: str, namespace: str, opens: list[str], self_href: str | None) -> str:
        from .build import NATIVE_HIGHLIGHT
        from .lean_pages import highlight

        with _HIGHLIGHT_LOCK:
            hl = self.site.__dict__.get("_native_highlighter") if NATIVE_HIGHLIGHT else None
            if hl is not None and hasattr(hl, "lookup"):
                lookup = hl.lookup
                resolver = lambda ident, ns, op: lookup(ident, root, ns, list(op))  # noqa: E731
            else:
                resolver = self.site.lean_resolver(root)
            return str(highlight(code, resolver, namespace, tuple(opens), self_href))

    def lean_doc(self, text: str, root: str, namespace: str, opens: list[str], top: bool) -> str:
        with HOST_LOCK:
            return str(self.site.lean_doc(text, root, namespace, tuple(opens), top=top))

    @staticmethod
    def lint_tex(latex: str, where: str) -> None:
        with _TEX_LINT_LOCK:
            lint_tex(latex, where)

    @staticmethod
    def unescape(s: str) -> str:
        return unescape(s)

    @staticmethod
    def unescape_attr(s: str) -> str:
        return _UNESCAPE_ATTR(s)

    def content_body(self, text: str, path: str, root: str, shift: int = 0) -> tuple[str, list[tuple[str, str]]]:
        with HOST_LOCK:
            ex = self.site.exclusions.links
            before = len(ex)
            html = str(self.site.body(text, Path(path), root, shift=shift))
            added = list(ex[before:])
            if len(ex) > before:
                del ex[before:]
            return html, added


def lean_proofs(site: Site) -> list[list[str | None]]:
    """Each module's declarations' proofs, before :meth:`.Module.release_proofs` drops them."""
    return [[d.proof for d in m.decls] for m in site.lean_modules]


def lean_data(site: Site, *, include_uses: bool = True, include_mathlib: bool = True) -> str:
    """What the Lean module pages read, as JSON (see ``tbe_site::lean::LeanSite``), but the
    large parts, which the binding reads from the builder's objects (:func:`lean_pages`): each
    module's declarations and items, and each declaration's page."""
    from .build import _KIND_WORD, _is_url, mathjax_config

    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    mathlib = {}
    if include_mathlib:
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
            title_plain[t] = (
                t.strip()
                if ("$" not in t and "`" not in t and "*" not in t and "_" not in t and "\t" not in t and "  " not in t)
                else site.lean_doc_plain(t)
            )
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
        "uses": (
            [[[page, anchor], [[_text(label), href] for label, href in uses]]
             for (page, anchor), uses in site.decl_uses.items()]
            if include_uses
            else []
        ),
        "title_plain": title_plain,
        "modules": modules,
    }
    dumped = _query.json_dumps(data, sort_keys=False, ensure_ascii=False, compact=True) if hasattr(_query, "json_dumps") else None
    return dumped if dumped is not None else json.dumps(data)


def lean_pages(site: Site, proofs: list[list[str | None]] | bool) -> Any:
    """The native renderer's copy of what the Lean module pages read (``_query.LeanPages``)."""
    from .build import NATIVE_HIGHLIGHT

    def heading(m: Any, d: Any) -> str:
        return str(site.decl_heading(m, d, ROOT_SENTINEL))

    hl = site._native_highlighter if (NATIVE_HIGHLIGHT and site.lean_dir is not None) else None
    return _query.LeanPages(
        lean_data(site, include_uses=False, include_mathlib=hl is None),
        site.lean_modules,
        None if proofs is True else proofs,
        {} if hl is not None else site._native_decls_arg(),
        heading,
        site.decl_uses,
        Markup,
        hl,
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


def _native_content_url(site: Site) -> dict[str, str | None]:
    """Cached content-relative path -> output page URL (or ``None`` if excluded), shared by
    :func:`theorem_pages` and :func:`space_pages`."""
    cached = site.__dict__.get("_native_content_url")
    if cached is not None:
        return cached
    from .build import KIND_DIRS, KIND_INDEX_PAGES

    c = site.c
    content_url: dict[str, str | None] = {
        f"{KIND_DIRS[k]}/index.md": page for k, page in KIND_INDEX_PAGES.items()
    }
    for kind, table_name in (
        ("property", "properties"),
        ("operator", "operators"),
        ("axiom", "axioms"),
        ("slice", "slices"),
        ("problem", "open_problems"),
        ("glossary", "glossary"),
    ):
        kdir = KIND_DIRS[kind]
        listed = getattr(c, table_name)
        for rid in listed:
            content_url[f"{kdir}/{rid}.md"] = site.href(kind, rid)
        for rid in getattr(site.all, table_name):
            if rid not in listed:
                content_url[f"{kdir}/{rid}.md"] = None
    for tid in c.theorems:
        content_url[f"theorems/{tid}.md"] = f"theorems/{tid}.html"
    for tid in site.all.theorems:
        if tid not in c.theorems:
            content_url[f"theorems/{tid}.md"] = None
    for fid, f in c.families.items():
        content_url[f"families/{fid}/index.md"] = site.href("family", fid)
        for vid in f.values:
            content_url[f"families/{fid}/values/{vid}.md"] = site.href("family", fid, site.family_value_anchor(vid))
        for rid in f.results:
            content_url[f"families/{fid}/results/{rid}.md"] = site.href("family", fid, site.result_anchor(rid))
    for sid, sp in c.spaces.items():
        content_url[f"spaces/{sid}/index.md"] = site.href("space", sid)
        for pid in sp.values:
            content_url[f"spaces/{sid}/{pid}.md"] = site.href("space", sid, f"p-{pid}")
        for rid in sp.results:
            content_url[f"spaces/{sid}/results/{rid}.md"] = site.href("space", sid, site.result_anchor(rid))
    for sid, sp in site.all.spaces.items():
        if sid not in c.spaces:
            content_url[f"spaces/{sid}/index.md"] = None
            for pid in sp.values:
                content_url[f"spaces/{sid}/{pid}.md"] = None
            for rid in sp.results:
                content_url[f"spaces/{sid}/results/{rid}.md"] = None
        else:
            listed_sp = c.spaces[sid]
            for pid in sp.values:
                if pid not in listed_sp.values:
                    content_url[f"spaces/{sid}/{pid}.md"] = None
            for rid in sp.results:
                if rid not in listed_sp.results:
                    content_url[f"spaces/{sid}/results/{rid}.md"] = None
    site.__dict__["_native_content_url"] = content_url
    return content_url


def theorem_pages(site: Site, *, content_url_map: Any = None) -> Any:
    """The native renderer's copy of what the theorem pages read (``_query.TheoremPages``)."""
    from markupsafe import escape as html_escape

    from . import views
    from .build import _is_url, _variables, mathjax_config
    from .render import _VALID_TEX

    c = site.c
    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    root = "../"

    def words_for(kind: str, rid: str, link_root: str | None) -> dict[str, Any]:
        item = site._item(kind, rid, True)
        forms = item[0]
        fmt = lambda text: str(site._form_html(item, text, link_root))  # noqa: E731
        return {
            "adjective": "" if forms.adjective is None else fmt(forms.adjective),
            "copular": [forms.copular_for(False), forms.copular_for(True)],
            "verb": [
                [fmt(forms.verb(False, False)), fmt(forms.verb(False, True))],
                [fmt(forms.verb(True, False)), fmt(forms.verb(True, True))],
            ],
            "negative": [
                " not " in f" {forms.verb(False, False)} ",
                " not " in f" {forms.verb(False, True)} ",
            ],
        }

    axiom_keys = set(c.axioms)
    for t in c.theorems.values():
        axiom_keys.update(t.axioms)
    axioms_map = {a: str(site.axiom_literal_html(a, root)) for a in axiom_keys}

    operators_map = {
        oid: {
            "link_html": str(site.link("operator", oid, root)),
            "arity": op.arity,
            "formula_html": str(site.operator_formula(oid, _variables(op.arity))),
        }
        for oid, op in c.operators.items()
    }
    prop_ids = list(c.properties)
    for pid in site.full.properties:
        if pid not in c.properties:
            prop_ids.append(pid)
    properties_list = [
        {
            "id": pid,
            "link_html": str(site.link("property", pid, root)) if pid in c.properties else "",
            "words_linked": words_for("property", pid, root),
            "words_plain": words_for("property", pid, None),
        }
        for pid in prop_ids
    ]
    conditions_list = [
        {"id": cid, "words": words_for("condition", cid, None)}
        for cid in site.full.conditions
    ]
    slices_map = {sid: str(site.link("slice", sid, root)) for sid in c.slices}
    statuses = {t.status for t in c.theorems.values()}
    draft_map = {st: str(site.draft_html(st)) for st in statuses}

    content_url = None if content_url_map is not None else _native_content_url(site)

    head_obj = {
        "site": _jsonable({"config": {"title": cfg.title}, "drafts": bool(site.drafts),
                           "nav_groups": site.nav_groups}),
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "axioms": axioms_map,
        "operators": operators_map,
        "properties": properties_list,
        "conditions": conditions_list,
        "slices": slices_map,
        "draft_html": draft_map,
        "valid_tex": list(_VALID_TEX),
    }
    if content_url is not None:
        head_obj["content_url"] = content_url
    dumped = _query.json_dumps(head_obj, sort_keys=False, ensure_ascii=False, compact=True) if hasattr(_query, "json_dumps") else None
    head = dumped if dumped is not None else json.dumps(head_obj)

    cells = views.cell_table(site)
    examples = views.example_table(site)
    listed_ops = {o for o in c.operators if site.listed("operator", o)}

    see_lean_hrefs: dict[str, str] = {}
    title_overrides: dict[str, str] = {}
    statement_overrides: dict[str, str] = {}
    consequences_by_id: dict[str, str] = {}
    references_by_id: dict[str, list[str]] = {}
    lean_links_get = site.lean_links.get
    for tid, t in c.theorems.items():
        loc = lean_links_get(("theorem", tid))
        if loc is not None:
            page, anchor = loc
            see_lean_hrefs[tid] = root + page + (f"#{fragment(anchor)}" if anchor else "")
        tname = t.name
        if "$" in tname or "*" in tname or "_" in tname:
            title_overrides[tid] = site.plain("theorem", tid)
        tkind = t.kind
        if tkind == "characterisation":
            statement_overrides[tid] = str(site.statement_html(t, root))
            ch = site.characterisation_consequences(tid, root)
            if ch:
                consequences_by_id[tid] = str(ch)
        elif tkind == "transfer" and (t.stated is not None or (t.forward_lean is not None and t.conditions)):
            statement_overrides[tid] = str(site.statement_html(t, root))
        if t.references or getattr(t, "sources", ()) or getattr(t, "cross_ids", None):
            refs = site.references(t)
            if refs:
                references_by_id[tid] = [str(site.reference_html(r, root)) for r in refs]

    impossible_by_id: dict[str, list[tuple[str, list[str]]]] = {}
    axiom_fn = site.axiom_literal_html
    for tid, groups in site._theorem_impossible_index.items():
        if tid not in c.theorems:
            continue
        out_groups: list[tuple[str, list[str]]] = []
        for sid, xs in groups:
            study = site.studies[sid]
            entries: list[str] = []
            for x in xs:
                phrase = site.combination_phrase(x.literals, initial=False)
                if x.entry.axioms:
                    head_s = f'{phrase}, assuming {" and ".join(str(axiom_fn(a, root)) for a in x.entry.axioms)}'
                else:
                    target = html_escape(root) + html_escape(site.href("slice", sid, f"x-{sid}-{x.key}"))
                    head_s = f'<a href="{target}">{phrase}</a>'
                together = ""
                if len(x.theorems) > 1:
                    others = ", ".join(str(site.theorem_ref(u, root, lean=False)) for u in x.theorems if u != tid)
                    together = f" (together with {others})"
                entries.append(
                    f"{head_s}{together}. That rules out {2 ** (study.n - len(x.literals))} of the "
                    f"{study.total} combinations of its properties."
                )
            out_groups.append((str(site.link("slice", sid, root)), entries))
        if out_groups:
            impossible_by_id[tid] = out_groups

    cited_by_id: dict[str, list[tuple[str, list[tuple[str, str]]]]] = {}

    def _esc_str(s: Any) -> str:
        if isinstance(s, Markup):
            return str(s)
        if "&" not in s and "<" not in s and ">" not in s and '"' not in s and "'" not in s:
            return s
        return str(html_escape(s))
    for (kind, tid), _places in site._citations.items():
        if kind != "theorem" or tid not in c.theorems:
            continue
        derived_hrefs = (
            views._derived_cited(site, cells, tid)
            if cells is not None
            else site.theorem_uses(tid)["derived_hrefs"]
        )
        groups = [
            (views._CITED_HEADINGS[g], [(_esc_str(x.href), _esc_str(x.label)) for x in xs])
            for g, xs in site.citations("theorem", tid, skip=derived_hrefs)
        ]
        if groups:
            cited_by_id[tid] = groups

    return _query.TheoremPages(
        head,
        list(c.theorems.values()),
        str(site.full.root),
        listed_ops,
        see_lean_hrefs,
        title_overrides,
        statement_overrides,
        consequences_by_id,
        impossible_by_id,
        cited_by_id,
        references_by_id,
        cells,
        examples,
        content_url_map,
    )


def _legend_html_direct(site: Site, family: bool, members: int, root: str) -> str:
    """Direct equivalent of ``_macros.html::legend(family, members)`` without instantiating a template engine."""
    vt = site.value_html("true")
    vf = site.value_html("false")
    vi = site.value_html("independent")
    if family:
        which = (
            "the family’s space in the grid inherits those that its condition gives"
            if members == 1
            else "each space of the family in the grid inherits those that its own condition gives"
        )
        mid = f"Values are proved once for the whole family, each under the conditions it states, and {which}; further values follow from general theorems; other values may remain unknown."
    else:
        mid = "Each space page proves a few facts about the space directly; further values follow from general theorems; other values may remain unknown."
    if site.drafts:
        tail = " Items labelled “not yet formalised” are not verified in Lean."
    else:
        tail = f' Every known value listed is checked in Lean (<a href="{root}about.html#lean">what that means</a>).'
    return (
        f'<div class="legend" role="note" aria-label="Legend">\n'
        f'  <p><strong>Values:</strong> {vt} · {vf} · {vi}.\n'
        f'{mid}{tail}</p>\n'
        f'</div>\n'
    )


def _filter_box_html_direct(target: str, what: str) -> str:
    """Direct equivalent of ``_macros.html::filter_box(target, what)`` without instantiating a template engine."""
    from markupsafe import escape as html_escape

    t = html_escape(target)
    w = html_escape(what)
    return (
        f'<div class="list-filter js-only" data-filter-target="{t}">\n'
        f'  <label for="filter-{t}">Filter the {w}</label>\n'
        f'  <input id="filter-{t}" type="search" autocomplete="off" spellcheck="false" placeholder="Type part of a name">\n'
        f'  <p class="filter-count" aria-live="polite"></p>\n'
        f'</div>\n'
    )


def space_pages(site: Site, *, content_url_map: Any = None) -> Any:
    """Prepare the native Rust renderer for all standalone space pages (``_query.SpacePages``)."""
    from markupsafe import escape as html_escape

    from . import views
    from .build import SIMILAR_MAX, SIMILAR_MAX_DIFF, _is_url, mathjax_config
    from .render import _VALID_TEX

    c = site.c
    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    root = "../"

    standalone = [sp for sp in c.spaces.values() if sp.family is None]
    standalone_ids = [sp.id for sp in standalone]

    cells = views.cell_table(site)
    examples = views.example_table(site)
    assert cells is not None, "SpacePages requires native CellTable"

    general: Any = None
    legend_html = _legend_html_direct(site, False, 2, root)

    axiom_keys = set(c.axioms)
    for sp in standalone:
        axiom_keys.update(site.space_requirements(sp.id))
        for r in sp.results.values():
            axiom_keys.update(r.axioms)
    axioms_map = {a: str(site.axiom_literal_html(a, root)) for a in axiom_keys}

    content_url = None if content_url_map is not None else _native_content_url(site)

    # Pre-build deduplicated cardinal rows & tails
    ct = site.cardinals
    cardinal_rows: list[str] = []
    cardinal_row_map: dict[Any, int] = {}
    default_cardinal_tail = ""
    if ct is not None:
        card_macros = None

    # Precompute special _how HTML only for the ~145 independent/case cells
    special_by_space: dict[str, dict[str, str]] = {}
    cell_map = site.cell
    last_sc_sid: str | None = None
    last_sc: Any = None
    for sid, pid in cells.special_how_cells(standalone_ids):
        sp = c.spaces[sid]
        if sid != last_sc_sid:
            last_sc_sid = sid
            last_sc = views._SpaceCells(site, sid, root)
        how = last_sc._how(cell_map[(sid, pid)], sp.values.get(pid))
        if how is not None:
            special_by_space.setdefault(sid, {})[pid] = how

    # Map "sid/pid" -> "../lean/...#..." for value Lean links
    value_lean_hrefs = {
        rid: root + page + (f"#{fragment(anchor)}" if anchor else "")
        for (kind, rid), (page, anchor) in site.lean_links.items()
        if kind == "value"
    }

    ex_holder = site.__dict__.get("_example_table")[1] if examples is not None else None
    ex_places: dict[str, dict[int, int]] = {}

    def _html_s(x: Any) -> str:
        if isinstance(x, Markup):
            return str(x)
        if "&" not in x and "<" not in x and ">" not in x and '"' not in x and "'" not in x:
            return x
        return str(html_escape(x))

    link, inline, draft = site.link, site.renderer.inline, site.draft_html
    space_links = {sid: str(link("space", sid, root)) for sid in c.spaces}
    slice_links = {sid: str(link("slice", sid, root)) for sid in c.slices}
    lean_links_get = site.lean_links.get
    diff_html = site.difference_html
    diff_html_cache: dict[Any, str] = {}
    site_plain = site.plain
    site_name = site.name
    site_reqs = site.space_requirements
    site_chars = site.characterisations_of
    site_uses = site.space_uses
    site_see_lean = site.see_lean
    site_refs = site.references
    site_ref_html = site.reference_html
    proof_refs = views._proof_references
    similar_map = site.__dict__.get("_native_similar_batch")
    if similar_map is None and hasattr(cells, "similar_spaces_batch"):
        similar_map = site.__dict__["_native_similar_batch"] = cells.similar_spaces_batch(
            [(sid, sp.family) for sid, sp in c.spaces.items()],
            SIMILAR_MAX_DIFF,
            SIMILAR_MAX,
        )
    if ct is not None:
        ct_unfloored = ct.unfloored
        ct_used = ct.used
        ct_domains = {f.domain for f in ct.functions.values() if f.domain}
        ct_profiles = ct.profiles
        ct_ch = ct.ch
        ct_ch_spaces = {s for s, _ in ct_ch}
        ct_witness = ct.witness
        ct_witness_spaces = {s for s, _ in ct_witness}
        ct_relative = ct.relative
        ct_finite = ct.finite
        ct_questions = ct.questions
        card_tails = views._CARDINAL_TAILS
        card_rows_fast = views.CARDINAL_ROWS
        card_profile_rids: dict[Any, list[int]] = {}
        card_vals_rids: dict[Any, list[int]] = {}
    space_meta: list[tuple[Any, ...]] = []
    for sp in standalone:
        sid = sp.id
        title_text = site_plain("space", sid)
        name_html = _html_s(site_name("space", sid))
        aliases_html = [_html_s(inline(x, sid)) for x in site.shown_aliases(sp.name, sp.aliases)] if sp.aliases else []
        construction_html = (
            _html_s(site.construction_html(sp.operator, sp.args, root, initial=True))
            if sp.operator
            else None
        )
        requirements = list(site_reqs(sid))
        sp_lean = lean_links_get(("space", sid))
        if sp_lean is not None:
            sp_page, sp_anchor = sp_lean
            sp_href = root + sp_page + (f"#{fragment(sp_anchor)}" if sp_anchor else "")
            see_lean_html = f'<a class="see-lean" href="{html_escape(sp_href)}">See it in Lean</a>'
        else:
            see_lean_html = None

        card_tuple: tuple[bool, list[int], str | None] | None = None
        if ct is not None:
            raw = ct_unfloored.get(sid)
            # Identical cardinal values can have different links to proofs of
            # failed separation conditions on their respective space pages.
            domains = frozenset(d for d in ct_domains if (sid, d) in ct_used)
            has_ch = sid in ct_ch_spaces
            has_wit = sid in ct_witness_spaces
            prof = ct_profiles[sid]
            rids: list[int] | None = None
            vkey: Any = None
            if not has_ch and not has_wit:
                pkey = (id(prof), id(raw) if raw is not None else 0, domains)
                rids = card_profile_rids.get(pkey)
                if rids is None and raw is None:
                    vkey = (tuple(prof.values.items()), domains)
                    rids = card_vals_rids.get(vkey)
                    if rids is not None:
                        card_profile_rids[pkey] = rids
            else:
                pkey = None
            if rids is None:
                raw_vals = raw.values if raw is not None else None
                has_raw = raw is not None
                rids = []
                for k, value in prof.values.items():
                    key = (
                        k,
                        value,
                        has_raw,
                        raw_vals.get(k, "—") if has_raw else None,
                        has_ch and (sid, k) in ct_ch,
                        has_wit and (sid, k) in ct_witness,
                        views._cardinal_domain_link(ct, sid, k, value),
                    )
                    idx = cardinal_row_map.get(key)
                    if idx is None:
                        idx = len(cardinal_rows)
                        cardinal_row_map[key] = idx
                        if card_rows_fast:
                            cardinal_rows.append(views._cardinal_row(site, sid, "", k, value, raw, root))
                        else:
                            if card_macros is None:
                                card_macros = views.macros(site, "_cardinal_macros.html", root)
                            cardinal_rows.append(str(card_macros.value_row(sid, "", k, value, raw)))
                    rids.append(idx)
                if pkey is not None:
                    card_profile_rids[pkey] = rids
                    if vkey is not None:
                        card_vals_rids[vkey] = rids
            if card_rows_fast and not (
                ct_relative[sid] or sid in ct_finite or sid in card_tails or ct_questions.get(sid)
            ):
                tail_override = None
            elif card_rows_fast:
                tail_override = views._cardinal_tail_direct(site, sid, False, "", raw, root)
            else:
                if card_macros is None:
                    card_macros = views.macros(site, "_cardinal_macros.html", root)
                tail_override = str(card_macros.values_tail(sid, False, "", raw))
            card_tuple = (raw is not None, rids, tail_override)

        chars_html = [
            f'{sentence} ({link("theorem", tid, root, text="theorem")}'
            + (f'; {site_see_lean("theorem", tid, root)}' if lean_links_get(("theorem", tid)) is not None else "")
            + ")"
            for tid, sentence in site_chars(sid, root)
        ]

        results_meta: list[tuple[Any, ...]] = []
        if sp.results:
            for r in sp.results.values():
                r_sl = str(site_see_lean("result", r.key, root)) if lean_links_get(("result", r.key)) is not None else None
                cits = site.citations("result", r.key)
                used_html = _used_in_direct(cits, sid, root) if cits else ""
                results_meta.append((
                    site.result_anchor(r.id),
                    _html_s(site.result_name(r)),
                    _html_s(draft(r.status)),
                    list(r.axioms),
                    r_sl,
                    used_html,
                    proof_refs(site, r, root),
                ))

        value_refs: dict[str, str] | None = None
        for pid, v in sp.values.items():
            if v.references or v.sources:
                pr = proof_refs(site, v, root)
                if pr:
                    if value_refs is None:
                        value_refs = {}
                    value_refs[pid] = pr

        uses = site_uses(sid)
        uses_tuple: tuple[list[str], list[str], list[tuple[str, int, str, str, list[int]]]] | None = None
        if uses["slices"] or uses["built"] or uses["examples"]:
            u_slices = [slice_links[s] for s in uses["slices"]]
            u_built = [space_links[b] for b in uses["built"]]
            u_examples: list[tuple[str, int, str, str, list[int]]] = []
            for x, os_list in uses["examples"]:
                place = ex_places.get(x)
                if place is None:
                    place = ex_places[x] = ex_holder.place(x)
                u_examples.append((
                    _html_s(site.combine_words(x)["part"]),
                    len(os_list),
                    slice_links[x],
                    x,
                    [place[id(o)] for o in os_list],
                ))
            uses_tuple = (u_slices, u_built, u_examples)

        sim_entries = similar_map.get(sid, ()) if similar_map is not None else site.similar_spaces(sid)
        similar_html = []
        for o, diff in sim_entries:
            dkey = tuple(diff)
            dh = diff_html_cache.get(dkey)
            if dh is None:
                dh = diff_html_cache[dkey] = str(diff_html(diff, root))
            similar_html.append(f"{space_links[o]}: {dh}")
        if sp.references or sp.cross_ids:
            references_html = [str(site_ref_html(r, root)) for r in site_refs(sp)]
        else:
            references_html = []

        space_meta.append((
            title_text,
            name_html,
            aliases_html,
            construction_html,
            requirements,
            see_lean_html,
            card_tuple,
            chars_html,
            results_meta,
            special_by_space.get(sid),
            value_refs,
            uses_tuple,
            similar_html,
            references_html,
        ))

    head_obj = {
        "site": _jsonable({"config": {"title": cfg.title}, "drafts": bool(site.drafts),
                           "nav_groups": site.nav_groups}),
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "legend_html": legend_html,
        "default_cardinal_tail": default_cardinal_tail,
        "axioms": axioms_map,
        "valid_tex": list(_VALID_TEX),
    }
    if content_url is not None:
        head_obj["content_url"] = content_url
    dumped = _query.json_dumps(head_obj, sort_keys=False, ensure_ascii=False, compact=True) if hasattr(_query, "json_dumps") else None
    head = dumped if dumped is not None else json.dumps(head_obj)

    return _query.SpacePages(
        head,
        standalone,
        space_meta,
        cardinal_rows,
        value_lean_hrefs,
        str(site.full.root),
        cells,
        examples,
        content_url_map,
    )


def property_pages(site: Site, *, content_url_map: Any = None) -> Any:
    """Prepare the native Rust renderer for all property pages (``_query.PropertyPages``)."""
    from markupsafe import escape as html_escape

    from . import views
    from .build import EXAMPLES_MAX, LIST_SECTIONS_MIN, _is_url, mathjax_config
    from .render import _VALID_TEX

    c = site.c
    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    root = "../"

    cells = views.cell_table(site)
    assert cells is not None, "PropertyPages requires native CellTable"

    filter_theorems_html = _filter_box_html_direct("prop-theorems", "theorems")
    filter_col_html = _filter_box_html_direct("col-table", "spaces")

    content_url = None if content_url_map is not None else _native_content_url(site)

    # Pre-index implication diagrams per property so each property lookup is O(1).
    diagrams_by_prop: dict[str, list[tuple[str, str, str]]] = {}
    for d in site.implications.diagrams:
        rep = d.representative
        for pid in d.properties:
            diagrams_by_prop.setdefault(pid, []).append((d.key, rep[pid], d.label))

    # Deduplicated theorem list-item HTML across all property pages.
    theorem_items: list[str] = []
    theorem_item_idx: dict[str, int] = {}
    site_link = site.link
    site_draft = site.draft_html
    site_filter_text = site.filter_text
    site_axiom_lit = site.axiom_literal_html

    def _fast_esc(s: str) -> str:
        if "&" not in s and "<" not in s and ">" not in s and '"' not in s and "'" not in s:
            return s
        return str(html_escape(s))

    draft_by_status = {st: str(site_draft(st)) for st in ("lean", "proved", "claimed", "expected")}
    axiom_str_cache: dict[str, str] = {}
    plain_inline_match = site.renderer._PLAIN_INLINE.match

    def _thm_item_ids(ts_list: list[Any]) -> list[int]:
        out_ids: list[int] = []
        append = out_ids.append
        idx_get = theorem_item_idx.get
        for t in ts_list:
            tid = t.id
            idx = idx_get(tid)
            if idx is None:
                axioms = ""
                if t.axioms:
                    ax_parts = []
                    for a in t.axioms:
                        ax_s = axiom_str_cache.get(a)
                        if ax_s is None:
                            ax_s = axiom_str_cache[a] = str(site_axiom_lit(a, root))
                        ax_parts.append(ax_s)
                    axioms = f' <span class="req">(assumes {", ".join(ax_parts)})</span>'
                st = t.status
                dr = draft_by_status.get(st)
                if dr is None:
                    dr = draft_by_status[st] = str(site_draft(st))
                idx = theorem_item_idx[tid] = len(theorem_items)
                tname = t.name
                if (
                    tname
                    and "'" not in tname
                    and "  " not in tname
                    and not tname.endswith(" ")
                    and plain_inline_match(tname) is not None
                ):
                    theorem_items.append(
                        f'<li data-filter="{tname}">'
                        f'<a href="../theorems/{tid}.html">{tname}</a> {dr}{axioms}</li>\n'
                    )
                else:
                    theorem_items.append(
                        f'<li data-filter="{_fast_esc(site_filter_text("theorem", tid))}">'
                        f'{site_link("theorem", tid, root)} {dr}{axioms}</li>\n'
                    )
            append(idx)
        return out_ids

    def _thm_groups_pieces(ts: list[Any]) -> list[Any]:
        pieces: list[Any] = []
        h = 3
        hx, hy = "h3", "h4"

        def add_items(xs: list[Any]) -> None:
            pieces.append('<ul class="theorems">')
            pieces.extend(_thm_item_ids(xs))
            pieces.append("</ul>\n")

        def add_section(at: str, level: str, heading: Any, count: int) -> None:
            pieces.append(
                f'<section data-filter-group aria-labelledby="{at}">\n'
                f'<{level} id="{at}">{heading} <span class="group-count">{count}</span></{level}>\n'
            )

        def by_property(xs: list[Any], prefix: str) -> None:
            if len(xs) > LIST_SECTIONS_MIN:
                ep = _fast_esc(prefix)
                for key, label, group in site.theorems_by_property_group(xs, root):
                    add_section(f"{ep}-{_fast_esc(key)}-{h}", hy, _fast_esc(label), len(group))
                    add_items(group)
                    pieces.append("</section>\n")
            else:
                add_items(xs)
            pieces.append("\n")

        imps = [t for t in ts if t.kind == "implication"]
        if imps:
            add_section(f"tg-imp-{h}", hx, "Implications", len(imps))
            if len(imps) > LIST_SECTIONS_MIN:
                for p_id, group in site.implications_by_conclusion(imps):
                    add_section(
                        f"tg-imp-{_fast_esc(p_id or 'none')}-{h}",
                        hy,
                        site_link("property", p_id, root) if p_id else "Combinations that never occur",
                        len(group),
                    )
                    add_items(group)
                    pieces.append("</section>\n")
            else:
                add_items(imps)
            pieces.append("</section>\n")
        for oid, ots in site.theorems_by_operator(ts):
            if ots:
                add_section(f"tg-op-{_fast_esc(oid)}-{h}", hx, f'Constructions: {site_link("operator", oid, root)}', len(ots))
                by_property(ots, f"tg-op-{oid}")
                pieces.append("</section>\n")
        cts = [t for t in ts if t.kind == "characterisation"]
        if cts:
            add_section(f"tg-char-{h}", hx, "Characterisations", len(cts))
            add_items(cts)
            pieces.append("</section>\n")
        gts = [t for t in ts if t.kind == "general"]
        if gts:
            add_section(f"tg-gen-{h}", hx, "General results", len(gts))
            by_property(gts, "tg-gen")
            pieces.append("</section>\n")
        return pieces

    site_plain = site.plain
    site_name = site.name
    site_pred = site.predicate
    site_refs = site.references
    site_ref_html = site.reference_html
    inline = site.renderer.inline
    space_links: dict[str, str] = {}

    def _space_link(sid: str) -> str:
        s = space_links.get(sid)
        if s is None:
            s = space_links[sid] = str(site_link("space", sid, root))
        return s

    def _html_s(x: Any) -> str:
        return str(x) if isinstance(x, Markup) else str(html_escape(x))

    prop_objs = list(c.properties.values())
    prop_meta: list[tuple[Any, ...]] = []
    for p in prop_objs:
        rid = p.id
        title_text = site_plain("property", rid)
        name_html = _html_s(site_name("property", rid))
        diagrams = diagrams_by_prop.get(rid, [])
        aliases_html = [_html_s(inline(a, rid)) for a in site.shown_aliases(p.name, p.aliases)] if p.aliases else []
        sl = views._see_lean(site, "property", rid, root)
        see_lean_html = str(sl) if sl is not None else None

        examples_list: list[tuple[str, int, list[str], int]] = []
        if p.main:
            for val in (True, False):
                sids, total = cells.property_examples(rid, val, EXAMPLES_MAX)
                spaces_html = [_space_link(sid) for sid in sids]
                examples_list.append((
                    _html_s(site_pred(rid, val, form="plural")),
                    total,
                    spaces_html,
                    total - len(spaces_html),
                ))

        ts = site.theorems_for_property(rid)
        theorems_tuple = (len(ts), _thm_groups_pieces(ts)) if ts else None

        if p.main:
            slices_html = [str(site_link("slice", s.id, root)) for s in site.slices_with_property(rid)]
            has_pred_html = None
            lacks_pred_html = None
        else:
            slices_html = []
            has_pred_html = _html_s(site_pred(rid, True, form="plural"))
            lacks_pred_html = _html_s(site_pred(rid, False, form="plural"))

        references_html = [str(site_ref_html(r, root)) for r in site_refs(p)]

        prop_meta.append((
            title_text,
            name_html,
            diagrams,
            aliases_html,
            see_lean_html,
            examples_list,
            theorems_tuple,
            slices_html,
            has_pred_html,
            lacks_pred_html,
            references_html,
        ))

    head_obj = {
        "site": _jsonable({"config": {"title": cfg.title}, "drafts": bool(site.drafts),
                           "nav_groups": site.nav_groups}),
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "filter_theorems_html": filter_theorems_html,
        "filter_col_html": filter_col_html,
        "valid_tex": list(_VALID_TEX),
    }
    if content_url is not None:
        head_obj["content_url"] = content_url
    dumped = _query.json_dumps(head_obj, sort_keys=False, ensure_ascii=False, compact=True) if hasattr(_query, "json_dumps") else None
    head = dumped if dumped is not None else json.dumps(head_obj)

    return _query.PropertyPages(
        head,
        prop_objs,
        prop_meta,
        theorem_items,
        str(site.full.root),
        cells,
        content_url_map,
    )


def family_pages(site: Site, *, content_url_map: Any = None) -> Any:
    """Prepare the native Rust renderer for all family pages (``_query.FamilyPages``)."""
    from markupsafe import escape as html_escape

    from . import views
    from .build import SIMILAR_MAX, SIMILAR_MAX_DIFF, _is_url, mathjax_config
    from .render import _VALID_TEX

    c = site.c
    cfg = site.config
    src, integrity = cfg.mathjax
    vendored = not _is_url(src)
    root = "../"

    cells = views.cell_table(site)
    examples = views.example_table(site)
    assert cells is not None, "FamilyPages requires native CellTable"

    legend_one_html = _legend_html_direct(site, True, 1, root)
    legend_many_html = _legend_html_direct(site, True, 2, root)

    fam_objs = list(c.families.values())
    axiom_keys = set(c.axioms)
    for fam in fam_objs:
        for r in fam.results.values():
            axiom_keys.update(r.axioms)
        for sid in site.members(fam.id):
            axiom_keys.update(site.space_requirements(sid))
            for r in c.spaces[sid].results.values():
                axiom_keys.update(r.axioms)
    axioms_map = {a: str(site.axiom_literal_html(a, root)) for a in axiom_keys}
    content_url = None if content_url_map is not None else _native_content_url(site)

    ct = site.cardinals
    cardinal_rows: list[str] = []
    cardinal_row_map: dict[Any, int] = {}
    default_cardinal_tail = ""
    card_macros = None
    general = None

    def _html_s(x: Any) -> str:
        return str(x) if isinstance(x, Markup) else str(html_escape(x))

    link, name, inline, draft = site.link, site.name, site.renderer.inline, site.draft_html
    space_links = {sid: str(link("space", sid, root)) for sid in c.spaces}
    slice_links = {sid: str(link("slice", sid, root)) for sid in c.slices}
    prop_links = {pid: str(link("property", pid, root)) for pid in c.properties}
    ex_holder = site.__dict__.get("_example_table")[1] if examples is not None else None
    ex_places: dict[str, dict[int, int]] = {}
    similar_map = site.__dict__.get("_native_similar_batch")
    if similar_map is None and hasattr(cells, "similar_spaces_batch"):
        similar_map = site.__dict__["_native_similar_batch"] = cells.similar_spaces_batch(
            [(sid, sp.family) for sid, sp in c.spaces.items()],
            SIMILAR_MAX_DIFF,
            SIMILAR_MAX,
        )

    family_meta: list[tuple[Any, ...]] = []
    for fam in fam_objs:
        rid = fam.id
        ms = site.members(rid)
        title_text = site.plain("family", rid)
        name_html = _html_s(name("family", rid))
        aliases_html = [_html_s(inline(a, rid)) for a in site.shown_aliases(fam.name, fam.aliases)] if fam.aliases else []
        parameters_html = _html_s(inline(fam.parameters, f"family {rid}"))
        sl = views._see_lean(site, "family", rid, root)
        see_lean_html = str(sl) if sl is not None else None

        res_meta: list[tuple[Any, ...]] = []
        for r in fam.results.values():
            r_sl = views._see_lean(site, "result", r.key, root)
            cits = site.family_page_citations("result", r.key, rid)
            r_used = _used_in_direct(cits, rid, root) if cits else ""
            res_meta.append((
                site.result_anchor(r.id),
                _html_s(site.result_name(r)),
                str(draft(r.status)),
                _html_s(site.when_html(rid, r.when)) if r.when else None,
                list(r.axioms),
                str(r_sl) if r_sl is not None else None,
                r_used,
                views._proof_references(site, r, root),
            ))

        witness_only = bool(site.family_witness_only(rid))
        columns = [
            (site.member_title(sid), site.anchor(sid), _html_s(site.member_label(sid)))
            for sid in ms
        ]
        rows_parts: list[str] = []
        for p, mcells, differs in site.family_members_table(rid):
            css, mark = (' class="differs"', ' <span class="differs-mark">(differs)</span>') if differs else ("", "")
            rows_parts.append(f'      <tr{css}><th scope="row">{prop_links[p]}{mark}</th>\n')
            for cell in mcells:
                rows_parts.append(
                    f'<td><a href="#{html_escape(site.anchor(cell.space, "p-" + p))}">{site.value_html(cell.value)}</a>'
                    f'{site.witness_only_html(cell)}</td>'
                )
            rows_parts.append("</tr>\n")
        rows_html = "".join(rows_parts)

        value_count = len(site.family_values(rid)) if fam.values else None
        value_groups: list[tuple[str, list[tuple[Any, ...]]]] = []
        if fam.values:
            for heading, vs in site.family_values_grouped(rid):
                v_items: list[tuple[Any, ...]] = []
                for v in vs:
                    v_sl = views._see_lean(site, "family-value", v.key, root)
                    v_items.append((
                        v,
                        site.family_value_anchor(v.id),
                        _html_s(site.family_value_heading(v, root)),
                        str(draft(v.status)),
                        _html_s(site.restated_html(v)) if site.restated_condition(v) else None,
                        str(v_sl) if v_sl is not None else None,
                        views._proof_references(site, v, root),
                    ))
                value_groups.append((_html_s(heading), v_items))

        members_meta: list[tuple[Any, ...]] = []
        siblings = len(ms) > 1
        for sid in ms:
            sp = c.spaces[sid]
            sc = views._SpaceCells(site, sid, root)
            a_prefix = sc.a
            sp_title = site.plain("space", sid)
            sp_name = _html_s(name("space", sid))
            sp_aliases = [_html_s(inline(x, sid)) for x in site.shown_aliases(sp.name, sp.aliases)] if sp.aliases else []
            sp_constr = (
                _html_s(site.construction_html(sp.operator, sp.args, root, initial=True))
                if sp.operator
                else None
            )
            sp_reqs = list(site.space_requirements(sid))
            sp_sl = views._see_lean(site, "space", sid, root)
            sp_see_lean = str(sp_sl) if sp_sl is not None else None

            card_tuple: tuple[bool, list[int], str | None] | None = None
            if ct is not None:
                raw = ct.unfloored.get(sid)
                has_raw = raw is not None
                raw_vals = raw.values if has_raw else None
                rids: list[int] = []
                for k, value in ct.profiles[sid].values.items():
                    ckey = (
                        a_prefix,
                        k,
                        value,
                        has_raw,
                        raw_vals.get(k, "—") if has_raw else None,
                        (sid, k) in ct.ch,
                        (sid, k) in ct.witness,
                        views._cardinal_domain_link(ct, sid, k, value),
                    )
                    idx = cardinal_row_map.get(ckey)
                    if idx is None:
                        idx = len(cardinal_rows)
                        cardinal_row_map[ckey] = idx
                        if views.CARDINAL_ROWS:
                            cardinal_rows.append(views._cardinal_row(site, sid, a_prefix, k, value, raw, root))
                        else:
                            if card_macros is None:
                                card_macros = views.macros(site, "_cardinal_macros.html", root)
                            cardinal_rows.append(str(card_macros.value_row(sid, a_prefix, k, value, raw)))
                    rids.append(idx)
                if views.CARDINAL_ROWS and not (
                    ct.relative[sid] or sid in ct.finite or sid in views._CARDINAL_TAILS or ct.questions.get(sid)
                ):
                    tail_opt: str | None = None
                elif views.CARDINAL_ROWS:
                    tail_opt = views._cardinal_tail_direct(site, sid, True, a_prefix, raw, root)
                else:
                    if card_macros is None:
                        card_macros = views.macros(site, "_cardinal_macros.html", root)
                    tail_opt = str(card_macros.values_tail(sid, True, a_prefix, raw))
                card_tuple = (has_raw, rids, tail_opt)

            chars_html = [
                f'{sentence} ({link("theorem", tid, root, text="theorem")}'
                + (f'; {site.see_lean("theorem", tid, root)}' if site.lean_href("theorem", tid, root) else "")
                + ")"
                for tid, sentence in site.characterisations_of(sid, root)
            ]

            sp_res_meta: list[tuple[Any, ...]] = []
            for r in sp.results.values():
                r_sl = views._see_lean(site, "result", r.key, root)
                cits = site.citations("result", r.key)
                r_used = _used_in_direct(cits, sid, root) if cits else ""
                sp_res_meta.append((
                    a_prefix + site.result_anchor(r.id),
                    _html_s(site.result_name(r)),
                    str(draft(r.status)),
                    list(r.axioms),
                    str(r_sl) if r_sl is not None else None,
                    r_used,
                    views._proof_references(site, r, root),
                ))

            # Own proof sections for member space
            hows_map: dict[str, str] = {}
            vrefs_map: dict[str, str] = {}
            for _place, p in cells.own_sections(sid, list(sp.values)):
                v = sp.values.get(p)
                how = sc._how(site.cell[(sid, p)], v)
                if how is not None:
                    hows_map[p] = how
                if v is not None:
                    vrefs_map[p] = views._proof_references(site, v, root)

            uses_d = site.space_uses(sid)
            if uses_d["slices"] or uses_d["built"] or uses_d["examples"]:
                u_slices = [slice_links[s] for s in uses_d["slices"]]
                u_built = [space_links[b] for b in uses_d["built"]]
                u_examples: list[tuple[str, int, str, str, list[int]]] = []
                for x, os_list in uses_d["examples"]:
                    if ex_holder is not None:
                        places = ex_places.get(x)
                        if places is None:
                            places = ex_places[x] = {o.rv.row: i for i, o in enumerate(site.studies[x].occurring)}
                        ex_ids = [places[o.rv.row] for o in os_list]
                    else:
                        ex_ids = []
                    u_examples.append((
                        _html_s(site.combine_words(x)["part"]),
                        len(os_list),
                        slice_links[x],
                        x,
                        ex_ids,
                    ))
                uses_tuple: tuple[list[str], list[str], list[tuple[str, int, str, str, list[int]]]] | None = (
                    u_slices,
                    u_built,
                    u_examples,
                )
            else:
                uses_tuple = None

            if similar_map is not None:
                sim_list = similar_map.get(sid, ())
            else:
                sim_list = site.similar_spaces(sid)
            similar_html = [
                f"{space_links[other]}: {site.difference_html(diff, root)}"
                for other, diff in sim_list
            ]
            sp_refs_html = [str(site.reference_html(r, root)) for r in site.references(sp)]
            has_facts = bool(site.listed_facts[sid])

            sp_meta = (
                sp_title,
                sp_name,
                sp_aliases,
                sp_constr,
                sp_reqs,
                sp_see_lean,
                card_tuple,
                chars_html,
                sp_res_meta,
                hows_map or None,
                vrefs_map or None,
                uses_tuple,
                similar_html,
                sp_refs_html,
                has_facts,
            )
            members_meta.append((
                sp,
                site.anchor(sid),
                a_prefix,
                _html_s(site.hypothesis_html(sid, root)),
                bool(site.witness_only_count(sid)),
                _html_s(inline(sp.example, sid)) if sp.example else None,
                [(_html_s(site.space_subject_link(o, root)), _html_s(pred)) for o, pred in site.member_contrast(sid, root)],
                siblings,
                sp_meta,
            ))

        fam_refs_html = [str(site.reference_html(r, root)) for r in site.references(fam)]
        family_meta.append((
            title_text,
            name_html,
            aliases_html,
            parameters_html,
            see_lean_html,
            res_meta,
            witness_only,
            columns,
            rows_html,
            value_count,
            value_groups,
            members_meta,
            fam_refs_html,
        ))

    head_obj = {
        "site": _jsonable({"config": {"title": cfg.title}, "drafts": bool(site.drafts),
                           "nav_groups": site.nav_groups}),
        "mathjax": {"config_script": mathjax_config(vendored), "src": src, "vendored": vendored,
                    "sri": f' integrity="{integrity}" crossorigin="anonymous"' if integrity else ""},
        "legend_one_html": legend_one_html,
        "legend_many_html": legend_many_html,
        "default_cardinal_tail": default_cardinal_tail,
        "axioms": axioms_map,
        "valid_tex": list(_VALID_TEX),
    }
    if content_url is not None:
        head_obj["content_url"] = content_url
    dumped = _query.json_dumps(head_obj, sort_keys=False, ensure_ascii=False, compact=True) if hasattr(_query, "json_dumps") else None
    head = dumped if dumped is not None else json.dumps(head_obj)

    return _query.FamilyPages(
        head,
        fam_objs,
        family_meta,
        cardinal_rows,
        str(site.full.root),
        cells,
        examples,
        content_url_map,
    )


def _scan_from_packed(scan: Any) -> PageScan:
    return PageScan.of(native_page(scan))


_SCAN_FACTORY = (PageScan, Ids, Links, _scan_from_packed)


def start_native_pages(site: Site, out: Path, resources: bool, *,
                       include_lean: bool, include_catalogue: bool,
                       include_theorems: bool = False,
                       include_spaces: bool = False,
                       include_properties: bool = False,
                       include_families: bool = False,
                       one_ahead: bool = False) -> Callable[[], tuple[dict[str, PageScan | None], list[tuple[str, str]]]]:
    """Start rendering, writing (below ``out``) and scanning native Rust page groups (Lean module
    pages, open-problem catalogue pages, and/or theorem pages) in background threads.

    Overlaps Python preparation of group N+1 with Rust rendering of group N, in two
    lanes of one Rust thread pool at a time, each with at most half the processors (the last
    group all of them, if the other lane has ended). With ``one_ahead``, from the space pages on,
    at most one group waits prepared for a lane, for a caller that has nothing else to do meanwhile."""
    host = _Host(site)
    compact = getattr(site, "_compact_links_mode", 0)
    # Dynamic 2-lane work queue across distinct directories: launch `lean-pages` FIRST (0.06s
    # prep, heaviest group) and `catalogue-pages` SECOND on half the cores each so both start
    # immediately while the main thread preps `theorem`, `space`, `property`, and `family`.
    # Whichever lane finishes first picks the next ready job, and when only one job remains and
    # the other lane is done, it runs with all available cores (zero half-idle tail).
    import collections

    cpus = os.cpu_count() or 4
    per_pool = min(6, max(1, cpus // 2))
    full_pool = min(8, max(per_pool, cpus))
    queue_lock = threading.Lock()
    queue_cond = threading.Condition(queue_lock)
    ready_jobs: collections.deque[tuple[str, Any, bool, dict[str, Any]]] = collections.deque()
    prep_done = False
    active_lanes = 0
    results: list[dict[str, Any]] = []

    def _enqueue(name: str, obj: Any, *, has_excluded: bool = False) -> None:
        box: dict[str, Any] = {}
        with queue_cond:
            results.append(box)
            ready_jobs.append((name, obj, has_excluded, box))
            queue_cond.notify_all()
        return_freed_memory()  # (what preparing the group and rendering others meanwhile have freed)

    def _await_lane() -> None:
        """Wait until a lane has taken the last group: one that waits ready keeps the lanes busy,
        and each holds hundreds of megabytes of tables."""
        with queue_cond:
            while one_ahead and ready_jobs:
                queue_cond.wait()

    def _lane_worker(lane_idx: int) -> None:
        nonlocal active_lanes
        while True:
            with queue_cond:
                while not ready_jobs and not prep_done:
                    queue_cond.wait()
                if not ready_jobs:
                    return
                name, obj, has_excluded, box = ready_jobs.popleft()
                queue_cond.notify_all()
                # If no more jobs are queued and no other lane is running, use all cores.
                mt = full_pool if (prep_done and not ready_jobs and active_lanes == 0) else per_pool
                active_lanes += 1
            try:
                if has_excluded:
                    w, ex = obj.render(
                        TEMPLATES, out, resources, host, SiteError, CHECK_SCANS, compact, mt, _SCAN_FACTORY
                    )
                    box["written"] = w
                    box["excluded_links"] = ex
                else:
                    box["written"] = obj.render(
                        TEMPLATES, out, resources, host, SiteError, CHECK_SCANS, compact, mt, _SCAN_FACTORY
                    )
            except BaseException as e:  # raised again by ``finish``, in the thread that waits
                box["error"] = e
            finally:
                with queue_cond:
                    active_lanes -= 1
            obj = None
            return_freed_memory()  # (a group's tables and pages are hundreds of megabytes)

    n_lanes = 2 if cpus >= 2 else 1
    threads = [threading.Thread(target=_lane_worker, args=(i,), name=f"native-lane-{i}") for i in range(n_lanes)]
    for t in threads:
        t.start()

    try:
        if include_lean:
            proofs = site.__dict__.get("_native_lean_proofs")
            if proofs is None:
                raise SiteError("the Lean modules' proofs were released before the native renderer had them")
            _enqueue("lean-pages", lean_pages(site, proofs))
        # (the pages prepared before are being rendered meanwhile, and their threads ask the host
        # for docstrings and bodies: each group is prepared under the lock those questions wait for)
        if include_catalogue:
            with HOST_LOCK:
                cat_obj = catalogue_pages(site)
            _enqueue("catalogue-pages", cat_obj)
        content_url_map: Any = None
        if (
            (include_theorems or include_spaces or include_properties or include_families)
            and hasattr(_query, "ContentUrlMap")
        ):
            with HOST_LOCK:
                content_url_map = _query.ContentUrlMap(_native_content_url(site))
        if include_theorems:
            with HOST_LOCK:
                thm_obj = theorem_pages(site, content_url_map=content_url_map)
            _enqueue("theorem-pages", thm_obj, has_excluded=True)
            del thm_obj
        if include_spaces:
            _await_lane()
            with HOST_LOCK:
                sp_obj = space_pages(site, content_url_map=content_url_map)
            _enqueue("space-pages", sp_obj, has_excluded=True)
            del sp_obj
        if include_properties:
            _await_lane()
            with HOST_LOCK:
                prop_obj = property_pages(site, content_url_map=content_url_map)
            _enqueue("property-pages", prop_obj, has_excluded=True)
            del prop_obj
        if include_families:
            _await_lane()
            with HOST_LOCK:
                fam_obj = family_pages(site, content_url_map=content_url_map)
            _enqueue("family-pages", fam_obj, has_excluded=True)
            del fam_obj
    finally:
        with queue_cond:
            prep_done = True
            queue_cond.notify_all()

    def finish() -> tuple[dict[str, PageScan | None], list[tuple[str, str]]]:
        for t in threads:
            t.join()
        for box in results:
            if "error" in box:
                raise box["error"]
        scans: dict[str, PageScan | None] = {}
        excluded_links: list[tuple[str, str]] = []
        for box in results:
            scans.update(box["written"])
            if "excluded_links" in box:
                excluded_links.extend(box["excluded_links"])
        return scans, excluded_links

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
    from .build import SIMILAR_MAX, SIMILAR_MAX_DIFF, _is_url, mathjax_config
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


_SHARED_LIVE_FILTERS: tuple[Any, list[str]] | None = None


def _shared_live_filters() -> tuple[Any, list[str]]:
    """Stateless Jinja filter dispatcher shared by native live renderers without constructing a
    full per-Site Jinja Environment when ``site.env`` has not been accessed."""
    global _SHARED_LIVE_FILTERS
    if _SHARED_LIVE_FILTERS is None:
        from jinja2 import Environment
        from jinja2.runtime import new_context

        from .build import SIDE_LABELS, _NUMBER_WORDS, json_script
        from .render import notation_html, notation_text

        env = Environment()
        env.filters["json_script"] = json_script
        env.filters["words"] = lambda k: _NUMBER_WORDS.get(k, str(k))
        env.filters["notation"] = notation_html
        env.filters["side_label"] = lambda side: SIDE_LABELS.get(side, side)
        env.filters["notation_text"] = notation_text
        jinja_context = new_context(env, None, {}, {})
        call_filter = env.call_filter

        def apply(name: str, value: Any, args: tuple, kwargs: dict | None) -> Any:
            return call_filter(name, value, args, kwargs, context=jinja_context)

        _SHARED_LIVE_FILTERS = (apply, sorted(env.filters))
    return _SHARED_LIVE_FILTERS


def live_renderer(site: Site) -> Any:
    """The native renderer, with the environment of the templates that read the builder."""
    renderer = view_renderer(site)
    if site.__dict__.get("_live") is not renderer:
        if "env" in site.__dict__:
            from jinja2.runtime import new_context

            env = site.env
            jinja_context = new_context(env, None, {}, {})
            call_filter = env.call_filter

            def apply(name: str, value: Any, args: tuple, kwargs: dict | None) -> Any:
                return call_filter(name, value, args, kwargs, context=jinja_context)

            filter_names = sorted(env.filters)
            globals_map = {k: v for k, v in env.globals.items() if k not in _JINJA_GLOBALS}
        else:
            from .build import EXPECTED_MARK, LIST_SECTIONS_MIN, OPEN_MARK

            apply, filter_names = _shared_live_filters()
            globals_map = {
                "site": site,
                "Markup": Markup,
                "OPEN_MARK": OPEN_MARK,
                "EXPECTED_MARK": EXPECTED_MARK,
                "LIST_SECTIONS_MIN": LIST_SECTIONS_MIN,
            }
        renderer.start_live(apply, filter_names, globals_map)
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
