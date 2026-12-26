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

from .. import REPO_ROOT, _query
from ..content import CONTENT_DIR, no_collection
from ..journal import discover_journal_papers
from .check import check_output

if TYPE_CHECKING:
    from .build import BuildResult, Site, SiteConfig

CACHE_SCHEMA_VERSION = 2
SHARED_TEMPLATES = frozenset({
    "base.html",
    "_macros.html",
    "_cardinal_macros.html",
    "_cardinal_values.html",
    "_query_guide.html",
    "_space_body.html",
})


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
        "evaluations_dir": str(config.evaluations_dir),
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


#: directory names never read by the build
_EXCLUDED_DIRS = ["__pycache__", ".lake", "node_modules"]


def compute_fingerprints(
    content_dir: Path,
    config: SiteConfig,
    with_sources: bool,
    *,
    repo_root: Path = REPO_ROOT,
    stat_cache: Path | None = None,
) -> dict[str, Any]:
    """Content digests of everything the build reads (``_query.tree_digests``): the same in any
    checkout with the same files. ``base`` is what every page may depend on; the journal, the
    templates and the static assets are kept apart, since a change to one of those alone
    re-renders only some pages. ``stat_cache`` remembers each file's hash by size and time."""
    site_pkg = Path(__file__).resolve().parent
    src_pkg = site_pkg.parent
    is_repo_content = content_dir.resolve() == CONTENT_DIR.resolve()
    repo = repo_root.resolve()

    roots: dict[str, tuple[Path, list[str], list[str]]] = {
        "content": (content_dir.resolve(), [], []),
        # the package (and the Rust extension built into it), without the templates and assets
        "python": (src_pkg, ["templates", "static"], ["py", "so", "pyd"]),
        "static": (site_pkg / "static", [], []),
    }
    if with_sources or is_repo_content:
        roots["data"] = (repo / "data", [], [])
    if config.lean_dir == "auto":
        if is_repo_content:
            roots["lean"] = (repo / "lean", [], ["lean", "toml", "json"])
    elif config.lean_dir is not None:
        roots["lean"] = (Path(config.lean_dir).resolve(), [], ["lean", "toml", "json"])
    if config.open_problems_catalogue == "auto":
        if is_repo_content:
            # the catalogue, and the survey and reference index its entries cite
            roots["notes"] = (repo / "notes", [], [])
    elif config.open_problems_catalogue is not None:
        roots["catalogue"] = (Path(config.open_problems_catalogue).resolve(), [], [])
    if config.open_problems_solutions not in ("auto", None):
        roots["solutions"] = (Path(config.open_problems_solutions).resolve(), [], [])
    if config.monographs_dir is not None:
        roots["monographs_dir"] = (Path(config.monographs_dir).resolve(), [], [])
    if config.monographs_source_dir == "auto":
        if is_repo_content or config.monographs_dir is not None:
            roots["monographs_src"] = (repo / "monographs", ["generated"], [])
    elif config.monographs_source_dir is not None:
        roots["monographs_src"] = (Path(config.monographs_source_dir).resolve(), ["generated"], [])
    # Dataset titles and counts also appear in navigation, and releases
    # include downloads that must be recopied if the manifest changes.
    if config.evaluations_dir == "auto":
        if is_repo_content and (repo / "evaluations").is_dir():
            roots["evaluations"] = (repo / "evaluations", [], [])
    elif config.evaluations_dir is not None:
        roots["evaluations"] = (Path(config.evaluations_dir).resolve(), [], [])
    j_dir = _resolve_journal_dir(content_dir, config, repo_root)
    if j_dir is not None:
        roots["journal"] = (j_dir, [], [])
    templates = sorted(p for p in (site_pkg / "templates").iterdir() if p.is_file() and not p.name.startswith("."))

    names = list(roots)
    digests = _query.tree_digests(
        [(str(roots[n][0]), _EXCLUDED_DIRS + roots[n][1], roots[n][2]) for n in names]
        + [(str(p), [], []) for p in templates],
        None if stat_cache is None else str(stat_cache),
    )
    by_name = dict(zip(names, digests))
    return {
        "schema": CACHE_SCHEMA_VERSION,
        "base": {"config": _config_key(content_dir, config, with_sources),
                 **{n: d for n, d in by_name.items() if n not in ("journal", "static")}},
        "journal": by_name.get("journal", ""),
        "templates": {p.name: d for p, d in zip(templates, digests[len(names):])},
        "static": by_name["static"],
    }


def _nav_signature(site: Site) -> list[Any]:
    return [
        [heading, [[x["path"], x["label"], x["count"], [list(c) for c in x["children"]]] for x in items]]
        for heading, items in site.nav_groups
    ]


def _stat_cache(cache_dir: Path) -> Path:
    """The stat cache beside the build caches (shared by every output directory's cache)."""
    return cache_dir.parent / "stat-cache.tsv"


def save_cache(
    cache_dir: Path,
    site: Site,
    fingerprints: dict[str, Any],
    *,
    checked_pages: int,
    resources: tuple[str, ...] | None,
) -> None:
    """Record a finished build: its inputs' fingerprints, its pages, the result of its check and
    (pickled) the site model and the page scans, for the builds that follow."""
    cache_dir.mkdir(parents=True, exist_ok=True)
    specs = site.page_specs()
    manifest = {
        **fingerprints,
        "nav_sig": _nav_signature(site),
        "page_templates": {path: tmpl for path, tmpl, _ in specs},
        "journal_pages": [p.page_href for p in site.journal_papers],
        "pages": sorted(site.scans),
        "checked_pages": checked_pages,
        "resources": None if resources is None else list(resources),
        "exclusions": site.exclusions.lines(),
    }
    # Pickle site without scans/_staging so incremental page updates only rewrite scans.pkl.
    saved_scans = site.scans
    saved_staging = site._staging
    try:
        site.scans = {}
        site._staging = None
        with open(cache_dir / "site.pkl.tmp", "wb") as f:
            pickle.dump(site, f, protocol=pickle.HIGHEST_PROTOCOL)
    finally:
        site.scans = saved_scans
        site._staging = saved_staging
    with open(cache_dir / "scans.pkl.tmp", "wb") as f:
        pickle.dump(saved_scans, f, protocol=pickle.HIGHEST_PROTOCOL)
    (cache_dir / "manifest.json.tmp").write_text(json.dumps(manifest, sort_keys=True), encoding="utf-8")
    # the manifest goes last: it is what says the other two are complete
    os.replace(cache_dir / "site.pkl.tmp", cache_dir / "site.pkl")
    os.replace(cache_dir / "scans.pkl.tmp", cache_dir / "scans.pkl")
    os.replace(cache_dir / "manifest.json.tmp", cache_dir / "manifest.json")


def _load_site(cache_dir: Path, out: Path) -> Site:
    """The site model of the cached build, with its page scans (millions of objects, all kept:
    read without the cyclic collector, which would walk them again and again meanwhile)."""
    with no_collection():
        with open(cache_dir / "site.pkl", "rb") as f:
            site: Site = pickle.load(f)
        with open(cache_dir / "scans.pkl", "rb") as f:
            site.scans = pickle.load(f)
    site.out = out
    return site


def _cached_result(cache_dir: Path, out: Path, manifest: dict[str, Any]) -> BuildResult:
    """The result of a build whose output is current: nothing is loaded until the site model is
    asked for."""
    from .build import BuildResult

    resources = manifest.get("resources")
    return BuildResult(
        out, [out / rel for rel in manifest["pages"]], None, manifest["checked_pages"],
        None if resources is None else tuple(resources),
        site_loader=lambda: _load_site(cache_dir, out),
        cached_exclusions=manifest["exclusions"],
    )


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

    now = compute_fingerprints(content_dir, config, with_sources, repo_root=repo_root,
                               stat_cache=_stat_cache(cache_dir))
    if prev.get("base") != now["base"]:
        return None
    if scan_resources and prev.get("resources") is None:
        return None  # the cached build did not look at what its pages load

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
        return _cached_result(cache_dir, out, prev)

    # Case 1: Only static assets changed.
    if static_changed and not journal_changed and not changed_tmpls and not scan_resources:
        static_src = Path(__file__).resolve().parent / "static"
        shutil.copytree(static_src, out / "static", dirs_exist_ok=True)
        prev["static"] = now["static"]
        manifest_path.write_text(json.dumps(prev, sort_keys=True), encoding="utf-8")
        return _cached_result(cache_dir, out, prev)

    # Case 2: Base model is unchanged; unpickle Site and re-render only affected pages.
    site = _load_site(cache_dir, out)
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

    resources = None if check.resources is None else tuple(check.resources)
    save_cache(cache_dir, site, now, checked_pages=check.pages, resources=resources)
    pages = [out / rel for rel in sorted(site.scans)]
    return BuildResult(out, pages, site, check.pages,
                       None if check.resources is None else tuple(check.resources))
