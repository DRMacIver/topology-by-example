"""Incremental site build cache and selective page re-rendering.

Caches the computed :class:`~.build.Site` model, per-page link-check scans, and
input fingerprints under ``work/site-cache/<key>/`` (never inside the published
output directory) so that local edits to journal articles, templates, or static
assets rebuild in seconds rather than re-indexing all Lean/content files and
re-rendering all 19,000+ pages.
"""
from __future__ import annotations

import hashlib
import json
import os
import pickle
import shutil
from pathlib import Path
from typing import TYPE_CHECKING, Any

from .. import REPO_ROOT
from ..content import CONTENT_DIR
from ..journal import discover_journal_papers
from .check import check_output

if TYPE_CHECKING:
    from .build import BuildResult, Site, SiteConfig

CACHE_SCHEMA_VERSION = 1
SHARED_TEMPLATES = frozenset({
    "base.html",
    "_macros.html",
    "_cardinal_macros.html",
    "_cardinal_values.html",
    "_query_guide.html",
    "_space_body.html",
})


def _hash_tree(root: Path, *, exclude_dirs: frozenset[str] = frozenset(),
               extensions: frozenset[str] | None = None) -> str:
    """Fast stat-based fingerprint ``(relpath, size, mtime_ns)`` of a directory tree."""
    h = hashlib.blake2b(digest_size=16)
    if not root.exists():
        h.update(b"MISSING")
        return h.hexdigest()
    if root.is_file():
        st = root.stat()
        h.update(f"FILE:{st.st_size}:{st.st_mtime_ns}".encode())
        return h.hexdigest()
    entries: list[tuple[str, int, int]] = []
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = sorted(d for d in dirnames if d not in exclude_dirs and not d.startswith("."))
        rel_dir = os.path.relpath(dirpath, root)
        for fn in sorted(filenames):
            if fn.startswith("."):
                continue
            if extensions is not None and Path(fn).suffix not in extensions:
                continue
            fp = os.path.join(dirpath, fn)
            try:
                st = os.stat(fp)
            except OSError:
                continue
            rel = fn if rel_dir == "." else f"{rel_dir}/{fn}"
            entries.append((rel, st.st_size, st.st_mtime_ns))
    for rel, size, mtime_ns in entries:
        h.update(f"{rel}\0{size}\0{mtime_ns}\n".encode())
    return h.hexdigest()


def _template_fingerprints(templates_dir: Path) -> dict[str, str]:
    out: dict[str, str] = {}
    if not templates_dir.is_dir():
        return out
    for p in sorted(templates_dir.iterdir()):
        if p.is_file() and not p.name.startswith("."):
            st = p.stat()
            out[p.name] = f"{st.st_size}:{st.st_mtime_ns}"
    return out


def _config_key(content_dir: Path, config: SiteConfig, with_sources: bool) -> str:
    payload = {
        "schema": CACHE_SCHEMA_VERSION,
        "content_dir": str(content_dir.resolve()),
        "with_sources": with_sources,
        "source_base_url": config.source_base_url,
        "featured_slice": config.featured_slice,
        "title": config.title,
        "mathjax": list(config.mathjax),
        "drafts": config.drafts,
        "strict": config.strict,
        "lean_dir": str(config.lean_dir),
        "full_lean_pages": config.full_lean_pages,
        "decide_lookup_max": config.decide_lookup_max,
        "monographs_dir": str(config.monographs_dir),
        "monographs_source_dir": str(config.monographs_source_dir),
        "journal_dir": str(config.journal_dir),
        "open_problems_catalogue": str(config.open_problems_catalogue),
        "open_problems_solutions": str(config.open_problems_solutions),
        "resolved_log_page_size": config.resolved_log_page_size,
    }
    raw = json.dumps(payload, sort_keys=True).encode()
    return hashlib.blake2b(raw, digest_size=12).hexdigest()


def default_cache_dir(out_dir: Path, content_dir: Path, config: SiteConfig,
                      with_sources: bool, *, repo_root: Path = REPO_ROOT) -> Path:
    key = hashlib.blake2b(
        f"{out_dir.resolve()}\0{_config_key(content_dir, config, with_sources)}".encode(),
        digest_size=12,
    ).hexdigest()
    return repo_root / "work" / "site-cache" / key


def _resolve_journal_dir(content_dir: Path, config: SiteConfig, repo_root: Path) -> Path | None:
    j_cfg = config.journal_dir
    if j_cfg == "auto":
        cand = repo_root.resolve() / "journal"
        return cand if (content_dir.resolve() == CONTENT_DIR.resolve() and cand.is_dir()) else None
    return Path(j_cfg).resolve() if j_cfg is not None else None


def compute_fingerprints(
    content_dir: Path,
    config: SiteConfig,
    with_sources: bool,
    *,
    repo_root: Path = REPO_ROOT,
) -> dict[str, Any]:
    site_pkg = Path(__file__).resolve().parent
    src_pkg = site_pkg.parent
    is_repo_content = content_dir.resolve() == CONTENT_DIR.resolve()

    base_parts: dict[str, str] = {
        "config": _config_key(content_dir, config, with_sources),
        "content": _hash_tree(content_dir.resolve()),
        "python": _hash_tree(src_pkg, exclude_dirs=frozenset({"__pycache__", "templates", "static"}),
                             extensions=frozenset({".py"})),
    }
    if with_sources:
        base_parts["data"] = _hash_tree(repo_root / "data")
    if config.lean_dir == "auto":
        if is_repo_content:
            base_parts["lean"] = _hash_tree(repo_root / "lean" / "TopologyByExample",
                                            extensions=frozenset({".lean"}))
    elif config.lean_dir is not None:
        base_parts["lean"] = _hash_tree(Path(config.lean_dir).resolve(),
                                        extensions=frozenset({".lean"}))
    if config.open_problems_catalogue == "auto":
        if is_repo_content:
            base_parts["catalogue"] = _hash_tree(repo_root / "notes" / "open-problems-survey" / "catalogue.json")
    elif config.open_problems_catalogue is not None:
        base_parts["catalogue"] = _hash_tree(Path(config.open_problems_catalogue).resolve())
    if config.monographs_dir is not None:
        base_parts["monographs_dir"] = _hash_tree(Path(config.monographs_dir).resolve())
    if config.monographs_source_dir == "auto":
        if is_repo_content or config.monographs_dir is not None:
            base_parts["monographs_src"] = _hash_tree(repo_root / "monographs",
                                                      exclude_dirs=frozenset({"generated"}))
    elif config.monographs_source_dir is not None:
        base_parts["monographs_src"] = _hash_tree(Path(config.monographs_source_dir).resolve(),
                                                  exclude_dirs=frozenset({"generated"}))

    j_dir = _resolve_journal_dir(content_dir, config, repo_root)
    return {
        "schema": CACHE_SCHEMA_VERSION,
        "base": base_parts,
        "journal": _hash_tree(j_dir) if j_dir is not None else "",
        "templates": _template_fingerprints(site_pkg / "templates"),
        "static": _hash_tree(site_pkg / "static"),
    }


def _nav_signature(site: Site) -> list[Any]:
    return [
        [heading, [[x["path"], x["label"], x["count"], [list(c) for c in x["children"]]] for x in items]]
        for heading, items in site.nav_groups
    ]


def save_cache(
    cache_dir: Path,
    site: Site,
    fingerprints: dict[str, Any],
) -> None:
    cache_dir.mkdir(parents=True, exist_ok=True)
    specs = site.page_specs()
    manifest = {
        **fingerprints,
        "nav_sig": _nav_signature(site),
        "page_templates": {path: tmpl for path, tmpl, _ in specs},
        "journal_pages": [p.page_href for p in site.journal_papers],
    }
    # Pickle site without scans/_staging so incremental page updates only rewrite scans.pkl.
    saved_scans = site.scans
    saved_staging = site._staging
    try:
        site.scans = {}
        site._staging = None
        (cache_dir / "site.pkl.tmp").write_bytes(pickle.dumps(site, protocol=pickle.HIGHEST_PROTOCOL))
    finally:
        site.scans = saved_scans
        site._staging = saved_staging
    (cache_dir / "scans.pkl.tmp").write_bytes(pickle.dumps(saved_scans, protocol=pickle.HIGHEST_PROTOCOL))
    (cache_dir / "manifest.json.tmp").write_text(json.dumps(manifest, sort_keys=True), encoding="utf-8")
    os.replace(cache_dir / "site.pkl.tmp", cache_dir / "site.pkl")
    os.replace(cache_dir / "scans.pkl.tmp", cache_dir / "scans.pkl")
    os.replace(cache_dir / "manifest.json.tmp", cache_dir / "manifest.json")


def try_incremental_build(
    out_dir: Path,
    content_dir: Path,
    config: SiteConfig,
    with_sources: bool,
    jobs: int | None,
    scan_resources: bool,
    *,
    cache_dir: Path,
    repo_root: Path = REPO_ROOT,
) -> BuildResult | None:
    """Attempt an incremental rebuild into ``out_dir``.

    Returns a :class:`~.build.BuildResult` if the cache was usable, or ``None`` if a
    full clean build is required (e.g. first build, missing output, or ``base`` changed).
    """
    from . import parallel
    from .build import BuildResult, MARKER, SEARCH_INDEX, json_script

    out = out_dir.resolve()
    manifest_path = cache_dir / "manifest.json"
    site_pkl = cache_dir / "site.pkl"
    scans_pkl = cache_dir / "scans.pkl"
    if not ((out / MARKER).is_file() and manifest_path.is_file() and site_pkl.is_file() and scans_pkl.is_file()):
        return None

    try:
        prev = json.loads(manifest_path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return None
    if prev.get("schema") != CACHE_SCHEMA_VERSION:
        return None

    now = compute_fingerprints(content_dir, config, with_sources, repo_root=repo_root)
    if prev.get("base") != now["base"]:
        return None

    journal_changed = prev.get("journal") != now["journal"]
    static_changed = prev.get("static") != now["static"]
    prev_tmpls: dict[str, str] = prev.get("templates") or {}
    now_tmpls: dict[str, str] = now["templates"]
    changed_tmpls = {
        name for name in (set(prev_tmpls) | set(now_tmpls))
        if prev_tmpls.get(name) != now_tmpls.get(name)
    }

    # Case 0: Nothing changed at all.
    if not journal_changed and not static_changed and not changed_tmpls:
        site: Site = pickle.loads(site_pkl.read_bytes())
        site.scans = pickle.loads(scans_pkl.read_bytes())
        pages = [out / rel for rel in sorted(site.scans)]
        return BuildResult(out, pages, site, len(site.scans), None)

    # Case 1: Only static assets changed.
    if static_changed and not journal_changed and not changed_tmpls:
        static_src = Path(__file__).resolve().parent / "static"
        shutil.copytree(static_src, out / "static", dirs_exist_ok=True)
        site = pickle.loads(site_pkl.read_bytes())
        site.scans = pickle.loads(scans_pkl.read_bytes())
        prev["static"] = now["static"]
        manifest_path.write_text(json.dumps(prev, sort_keys=True), encoding="utf-8")
        pages = [out / rel for rel in sorted(site.scans)]
        return BuildResult(out, pages, site, len(site.scans), None)

    # Case 2: Base model is unchanged; unpickle Site and re-render only affected pages.
    site = pickle.loads(site_pkl.read_bytes())
    site.out = out
    site.scans = pickle.loads(scans_pkl.read_bytes())
    site._scan_resources = scan_resources

    if journal_changed:
        j_dir = _resolve_journal_dir(content_dir, config, repo_root)
        site.journal_papers = discover_journal_papers(j_dir, require_pdfs=False) if j_dir is not None else []
        site.__dict__.pop("nav_groups", None)
        site.__dict__.pop("counts", None)

    if static_changed:
        static_src = Path(__file__).resolve().parent / "static"
        shutil.copytree(static_src, out / "static", dirs_exist_ok=True)

    new_nav_sig = _nav_signature(site)
    need_all_pages = bool(changed_tmpls & SHARED_TEMPLATES) or (new_nav_sig != prev.get("nav_sig"))

    specs = site.page_specs()
    spec_by_path = {path: (path, tmpl, args) for path, tmpl, args in specs}

    if need_all_pages:
        dirty_paths = [path for path, _, _ in specs]
    else:
        dirty_set: set[str] = set()
        if journal_changed:
            if "journal/index.html" in spec_by_path:
                dirty_set.add("journal/index.html")
            for p in site.journal_papers:
                dirty_set.add(p.page_href)
        for path, tmpl, _ in specs:
            if tmpl in changed_tmpls:
                dirty_set.add(path)
        dirty_paths = [path for path, _, _ in specs if path in dirty_set]

    # Remove any pages that no longer exist (e.g. a deleted journal paper).
    valid_paths = set(spec_by_path)
    for stale in sorted(set(site.scans) - valid_paths):
        site.scans.pop(stale, None)
        stale_file = out / stale
        if stale_file.is_file():
            stale_file.unlink()

    site._staging = out
    try:
        if need_all_pages and len(dirty_paths) >= parallel.PARALLEL_MIN_PAGES and (jobs is None or jobs > 1):
            use_jobs = parallel.default_jobs() if jobs is None else jobs
            site.scans = {}
            parallel.render_pages(site, use_jobs)
        else:
            for path in dirty_paths:
                site.scans.pop(path, None)
                _, tmpl, args = spec_by_path[path]
                site.render(path, tmpl, **args())

        if journal_changed:
            all_bib_parts: list[str] = []
            for paper in site.journal_papers:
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
                        dst = out / rel.pdf_href
                        dst.parent.mkdir(parents=True, exist_ok=True)
                        shutil.copy2(rel.pdf_src, dst)
            if site.journal_papers:
                (out / "journal" / "topology-by-example.bib").write_text(
                    "\n".join(all_bib_parts), encoding="utf-8"
                )
            (out / SEARCH_INDEX).write_text(
                "window.TBX_SEARCH = " + json_script(site.search_index()) + ";\n",
                encoding="utf-8",
            )
    finally:
        site._staging = None

    check = check_output(out, site.scans, scan_resources)
    if check.problems:
        from .render import SiteError
        raise SiteError(
            f"{len(check.problems)} problem(s) in the built site:\n  "
            + "\n  ".join(check.problems[:50])
        )

    save_cache(cache_dir, site, now)
    pages = [out / rel for rel in sorted(site.scans)]
    return BuildResult(out, pages, site, check.pages,
                       None if check.resources is None else tuple(check.resources))
