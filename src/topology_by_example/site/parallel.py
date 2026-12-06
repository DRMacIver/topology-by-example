"""Rendering a site's pages, and checking each page's HTML, in worker processes.

Pages are independent once the :class:`~.build.Site` is computed, so :func:`render_pages` hands
them out, in chunks, to a pool of processes. Each worker renders a page exactly as the serial
build would and parses its HTML for the site check (:func:`.check.scan_text`); the parent puts
the pages back in the serial order, replays in that order what rendering records in the
exclusions, and resolves links across pages (:func:`.check.check_pages`). So the output files,
the check's results and the exclusions are the same whatever the number of workers.

Workers start with ``fork`` when that is safe (the start method exists and no other thread is
running: a forked child has only the forking thread, and a lock another thread holds stays held
in it), sharing the computed site with the parent at no cost. Otherwise (on Windows, or inside a
process with other threads, such as a pytest-xdist worker) they start with ``spawn`` and receive
the site pickled, without its renderer and template environment, which they make afresh.
"""

from __future__ import annotations

import dataclasses
import gc
import os
import pickle
import threading
from concurrent.futures import ProcessPoolExecutor
from concurrent.futures.process import BrokenProcessPool
from dataclasses import dataclass
from typing import TYPE_CHECKING, Any

from .check import PageScan, scan_text
from .render import SiteError

if TYPE_CHECKING:
    from .build import Site

#: environment variable giving the default number of processes for a site build
JOBS_ENV = "TBX_SITE_JOBS"
#: the most processes a build uses by default (beyond this the serial work dominates)
MAX_DEFAULT_JOBS = 12
#: a build with fewer pages renders them in its own process unless a number of jobs is given
PARALLEL_MIN_PAGES = 200


def default_jobs() -> int:
    """The number of processes a build uses unless told: ``$TBX_SITE_JOBS`` if set, else the CPUs
    this process may use, at most :data:`MAX_DEFAULT_JOBS`."""
    value = os.environ.get(JOBS_ENV, "").strip()
    if value:
        try:
            jobs = int(value)
        except ValueError:
            raise SiteError(f"{JOBS_ENV}={value!r} is not a number of processes") from None
        return max(1, jobs)
    cpus = os.process_cpu_count() if hasattr(os, "process_cpu_count") else os.cpu_count()
    return max(1, min(cpus or 1, MAX_DEFAULT_JOBS))


def start_method() -> str:
    """``fork`` if it is available and this process runs no other thread, else ``spawn``."""
    import multiprocessing

    if "fork" not in multiprocessing.get_all_start_methods():
        return "spawn"
    try:
        import _thread

        others = _thread._count()  # threads started by this interpreter, the main thread excepted
    except (ImportError, AttributeError):
        return "spawn"
    return "fork" if others == 0 and threading.active_count() == 1 else "spawn"


@dataclass
class RenderedPage:
    """A page rendered by a worker: its HTML, its scan for the site check, what rendering appended
    to the exclusions (field -> items), and the body it rendered last (``Site._current_body``)."""

    path: str
    html: str
    scan: PageScan
    exclusions: dict[str, list]
    current_body: str | None


#: the worker's state (one site per worker process)
_WORKER: dict[str, Any] = {}


def _init_worker(site: Site | bytes, resources: bool) -> None:
    if isinstance(site, bytes):
        site = pickle.loads(site)
    # The site is read, never freed: keep the collector from walking it again and again.
    gc.freeze()
    ex = site.exclusions
    _WORKER.update(site=site, specs=site.page_specs(), resources=resources,
                   base={f.name: list(getattr(ex, f.name)) for f in dataclasses.fields(ex)})


def _render_chunk(indices: list[int]) -> list[RenderedPage]:
    site, specs, base = _WORKER["site"], _WORKER["specs"], _WORKER["base"]
    ex = site.exclusions
    out = []
    for i in indices:
        path, template, args = specs[i]
        # every page starts from the state the parent had before rendering, so that what a page
        # records does not depend on which pages this worker rendered before it
        for name, items in base.items():
            setattr(ex, name, list(items))
        site.__dict__.pop("_current_body", None)
        site.pages.clear()
        site.render(path, template, **args())
        html = site.pages.pop(path)
        added = {}
        for name, items in base.items():
            now = getattr(ex, name)
            if now[:len(items)] != items:
                raise RuntimeError(f"{path}: rendering changed exclusions.{name} other than by appending")
            if len(now) > len(items):
                added[name] = now[len(items):]
        out.append(RenderedPage(path, html, scan_text(html, _WORKER["resources"]), added,
                                site.__dict__.get("_current_body")))
    return out


def _chunks(indices: list[int], jobs: int) -> list[list[int]]:
    """Consecutive chunks of page indices, small enough to share the work out evenly."""
    size = max(1, min(16, len(indices) // (jobs * 8)))
    return [indices[i:i + size] for i in range(0, len(indices), size)]


def render_pages(site: Site, jobs: int, resources: bool = False, method: str | None = None) -> dict[str, PageScan]:
    """Render every page of ``site`` into ``site.pages`` (as :meth:`.Site.build_pages` does) with
    ``jobs`` worker processes, and return each page's scan for the site check, by path. Raises
    what the serial build would raise first. ``method`` overrides :func:`start_method`."""
    specs = site.page_specs()
    seen: set[str] = set()
    stop = len(specs)  # the serial build stops at a second page with the same path
    for i, (path, _, _) in enumerate(specs):
        if path in seen:
            stop = i
            break
        seen.add(path)
    method = method or start_method()
    import multiprocessing

    context = multiprocessing.get_context(method)
    if method == "fork":
        state: Site | bytes = site
    else:
        # Workers only render HTML pages and never write certificate .lean downloads or evaluate
        # constructed study expressions; omit raw_source (~255 MB) and constructed _rows caches
        # (~180 MB) from the spawn pickle while keeping the parent's Site untouched.
        raw_sources = [m.raw_source for m in site.lean_modules]
        saved_rows: list[tuple[Any, bool, Any]] = []
        seen_contents: set[int] = set()
        for content_obj in (site.all, site.full, site.pub, site.c):
            if id(content_obj) in seen_contents:
                continue
            seen_contents.add(id(content_obj))
            has = "_rows" in content_obj.__dict__
            saved_rows.append((content_obj, has, content_obj.__dict__.get("_rows")))
        try:
            for m in site.lean_modules:
                m.raw_source = None
            named_c_rows = (
                {k: v for k, v in site.c._rows.items()
                 if isinstance(k[0], str) and k[0] in site.c.spaces}
                if "_rows" in site.c.__dict__ else None
            )
            for content_obj, _, _ in saved_rows:
                if content_obj is site.c and named_c_rows is not None:
                    content_obj.__dict__["_rows"] = named_c_rows
                else:
                    content_obj.__dict__.pop("_rows", None)
            state = pickle.dumps(site, protocol=pickle.HIGHEST_PROTOCOL)
        finally:
            for m, raw in zip(site.lean_modules, raw_sources):
                m.raw_source = raw
            for content_obj, has, old in saved_rows:
                if has:
                    content_obj.__dict__["_rows"] = old
                else:
                    content_obj.__dict__.pop("_rows", None)
    scans: dict[str, PageScan] = {}
    ex = site.exclusions
    pool = ProcessPoolExecutor(max_workers=jobs, mp_context=context, initializer=_init_worker,
                               initargs=(state, resources))
    try:
        for chunk in pool.map(_render_chunk, _chunks(list(range(stop)), jobs)):
            for page in chunk:
                site.pages[page.path] = page.html
                scans[page.path] = page.scan
                for name, items in page.exclusions.items():
                    current = getattr(ex, name)
                    if name == "links":  # recorded once each (Site.content_url)
                        for x in items:
                            if x not in current:
                                current.append(x)
                    else:
                        current.extend(items)
                if page.current_body is not None:
                    site._current_body = page.current_body
    except BrokenProcessPool as exc:
        raise SiteError(f"a process rendering pages stopped unexpectedly ({exc})") from exc
    finally:
        pool.shutdown(wait=True, cancel_futures=True)
    if stop < len(specs):
        raise SiteError(f"two pages at {specs[stop][0]}")
    return scans
