"""Rendering a site's pages, and checking each page's HTML, in worker processes.

Pages are independent once the :class:`~.build.Site` is computed, so :func:`render_pages` hands
them out, in chunks, to a pool of processes. Each worker renders a page exactly as the serial
build would and parses its HTML for the site check (:func:`.check.scan_text`); the parent puts
the scans back in the serial order, replays in that order what rendering records in the
exclusions, and resolves links across pages (:func:`.check.check_pages`). Each worker writes the
pages it renders, so no page's HTML crosses a process boundary or is held after it is written. So the output files,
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
from collections.abc import Callable
from typing import TYPE_CHECKING, Any

from .check import PageScan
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


def aside_method() -> str:
    """``fork`` if the model may compute its independent parts in forked processes
    (``build._aside``), else ``spawn`` (it computes them itself).

    As :func:`start_method`, except that ``TBX_SITE_ASIDE=fork`` allows the fork while other
    threads run. A forked process of the model lives for a few seconds, derives rows and returns
    them through a pipe: it starts no thread, uses no thread pool and writes to nothing it
    shares, so the threads it lacks cannot hold anything it waits for (a rendering worker, which
    lives as long as the build and renders with the extension's threads, is another matter).
    One that did get stuck is killed after ``build.ASIDE_TIMEOUT`` and its task done here. The
    test suite sets it, for a pytest-xdist worker always has other threads."""
    if os.environ.get("TBX_SITE_ASIDE") == "fork" and hasattr(os, "fork"):
        import multiprocessing

        if "fork" in multiprocessing.get_all_start_methods():
            return "fork"
    return start_method()


@dataclass
class RenderedPage:
    """A page rendered, and written to the output, by a worker: its scan for the site check, and
    what rendering appended to the exclusions (field -> items)."""

    path: str
    scan: PageScan | None
    exclusions: dict[str, list]


#: the worker's state (one site per worker process)
_WORKER: dict[str, Any] = {}


def _init_worker(site: Site | bytes) -> None:
    if isinstance(site, bytes):
        # millions of new objects, none garbage: collecting while they are made only costs time
        gc.disable()
        try:
            site = pickle.loads(site)
        finally:
            gc.enable()
    # The site is read, never freed: keep the collector from walking it again and again.
    gc.freeze()
    ex = site.exclusions
    _WORKER.update(site=site, specs=site.python_page_specs(),
                   base={f.name: list(getattr(ex, f.name)) for f in dataclasses.fields(ex)})


def _render_chunk(indices: list[int]) -> list[RenderedPage]:
    site, specs, base = _WORKER["site"], _WORKER["specs"], _WORKER["base"]
    ex = site.exclusions
    out: list[RenderedPage] = []
    views: list[tuple[int, tuple[str, str, dict]]] = []  # (place in out, page rendered from its view)
    for i in indices:
        path, template, args = specs[i]
        # every page starts from the state the parent had before rendering, so that what a page
        # records does not depend on which pages this worker rendered before it
        for name, items in base.items():
            setattr(ex, name, list(items))
        if site.is_view_page(template):
            # what the page records, it records while its view is made
            views.append((len(out), (path, template, args())))
            scan = None
        else:
            scan = site.write_page(path, site.render_html(path, template, **args()))
        added = {}
        for name, items in base.items():
            now = getattr(ex, name)
            if now[:len(items)] != items:
                raise RuntimeError(f"{path}: rendering changed exclusions.{name} other than by appending")
            if len(now) > len(items):
                added[name] = now[len(items):]
        out.append(RenderedPage(path, scan, added))
    if views:
        # a forked process has no thread pool: the worker's pages are rendered one by one
        for (k, _), scan in zip(views, site.write_view_pages([v for _, v in views], parallel=False)):
            out[k].scan = scan
    return out


def _chunks(indices: list[int], jobs: int) -> list[list[int]]:
    """Consecutive chunks of page indices, small enough to share the work out evenly."""
    size = max(1, min(16, len(indices) // (jobs * 8)))
    return [indices[i:i + size] for i in range(0, len(indices), size)]


def render_pages(site: Site, jobs: int, method: str | None = None,
                 meanwhile: Callable[[], object] | None = None) -> None:
    """Render and write every page of ``site`` (as :meth:`.Site.build_pages` does) with ``jobs``
    worker processes, recording each page's scan for the site check in ``site.scans``. Raises
    what the serial build would raise first. ``method`` overrides :func:`start_method`.

    ``meanwhile`` is called in this process once the workers have their work (the rest of the
    build that does not need their pages). What it appends to the exclusions is kept after what
    the pages append, as if it had run after them."""
    specs = site.python_page_specs()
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
        state = pickle.dumps(site, protocol=pickle.HIGHEST_PROTOCOL)
    scans = site.scans
    ex = site.exclusions
    pool = ProcessPoolExecutor(max_workers=jobs, mp_context=context, initializer=_init_worker,
                               initargs=(state,))
    try:
        results = pool.map(_render_chunk, _chunks(list(range(stop)), jobs))
        later: dict[str, list] = {}
        if meanwhile is not None:
            before = {f.name: len(getattr(ex, f.name)) for f in dataclasses.fields(ex)}
            meanwhile()
            for name, n in before.items():
                current = getattr(ex, name)
                if len(current) > n:
                    later[name] = current[n:]
                    del current[n:]
        for chunk in results:
            for page in chunk:
                if page.path in scans:
                    raise SiteError(f"two pages at {page.path}")
                scans[page.path] = page.scan
                for name, items in page.exclusions.items():
                    current = getattr(ex, name)
                    if name == "links":  # recorded once each (Site.content_url)
                        for x in items:
                            if x not in current:
                                current.append(x)
                    else:
                        current.extend(items)
        for name, items in later.items():
            current = getattr(ex, name)
            current.extend(x for x in items if name != "links" or x not in current)
    except BrokenProcessPool as exc:
        raise SiteError(f"a process rendering pages stopped unexpectedly ({exc})") from exc
    finally:
        pool.shutdown(wait=True, cancel_futures=True)
    if stop < len(specs):
        raise SiteError(f"two pages at {specs[stop][0]}")
