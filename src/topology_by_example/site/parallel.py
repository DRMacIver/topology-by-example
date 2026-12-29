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
import traceback
import warnings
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
#: the most processes a build uses by default (beyond this fork/IPC overhead outweighs gains)
MAX_DEFAULT_JOBS = 4
#: a build with fewer pages renders them in its own process unless a number of jobs is given
PARALLEL_MIN_PAGES = 200


def die_with_parent() -> None:
    """Have the kernel kill this process when its parent dies (Linux; elsewhere nothing).

    A build's child that outlives a killed parent keeps the parent's pipes open, so whatever
    waits for the parent (a test runner, say) would wait for ever.
    """
    try:
        import ctypes
        import signal

        ctypes.CDLL(None, use_errno=True).prctl(1, int(signal.SIGKILL))  # PR_SET_PDEATHSIG
    except (OSError, AttributeError):
        pass


def return_freed_memory() -> None:
    """Give the pages of freed memory back to the system (glibc; elsewhere nothing).

    What the native renderer and the kernels free on their threads stays with this process: over
    1 GB once the real site has rendered (measured 2026-12-29), which counts against the machine
    while the processes of the next step work. It takes about 0.1 s."""
    try:
        import ctypes

        ctypes.CDLL(None).malloc_trim(0)
    except (OSError, AttributeError, TypeError):  # (TypeError: Windows has no CDLL(None))
        pass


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


#: how long the workers of a build may take over all its pages when they were forked from a
#: process with other threads (seconds): see :func:`start_method`
FORCED_FORK_TIMEOUT = 1800.0


def forced_fork() -> bool:
    """Whether ``TBX_SITE_FORK=1`` asks for forked processes even while other threads run."""
    return os.environ.get("TBX_SITE_FORK") == "1"


def start_method() -> str:
    """``fork`` if it is available and this process runs no other thread, else ``spawn``; with
    ``TBX_SITE_FORK=1``, ``fork`` wherever it is available.

    A forked process has only the thread that forked it, so it must not wait for anything
    another thread held. The processes of a build do not: the parts of the model
    (``build._aside``) derive rows and leave them in a temporary file; a rendering worker renders its
    pages one by one without the extension's thread pool (``_render_chunk``), and all the workers
    are forked before this process starts its own rendering threads. The interpreter and the
    allocator see to their own locks. So the test suite, whose pytest-xdist workers always have
    other threads, sets ``TBX_SITE_FORK=1`` (``tests/conftest.py``). In case one should get stuck
    all the same, a part of the model is given up after ``build.ASIDE_TIMEOUT`` and computed by
    the parent, and rendering fails after :data:`FORCED_FORK_TIMEOUT`."""
    import multiprocessing

    if "fork" not in multiprocessing.get_all_start_methods():
        return "spawn"
    if forced_fork():
        return "fork"
    try:
        import _thread

        others = _thread._count()  # threads started by this interpreter, the main thread excepted
    except (ImportError, AttributeError):
        return "spawn"
    return "fork" if others == 0 and threading.active_count() == 1 else "spawn"


@dataclass
class RenderedPage:
    """A page rendered, and written to the output, by a worker: its scan for the site check, and
    what rendering appended to the exclusions (field -> items)."""

    path: str
    scan: PageScan | None
    exclusions: dict[str, list]


#: the worker's state (one site per worker process)
_WORKER: dict[str, Any] = {}


class _GuardedList(list):
    """A ``list`` that remembers if any operation other than appending touched it, so
    ``_render_chunk`` can verify unchanged exclusion lists in O(1) instead of copying and
    comparing tens of thousands of items on every page."""

    __slots__ = ("_dirty",)

    def __init__(self, items):
        super().__init__(items)
        self._dirty = False

    def __setitem__(self, index, value):
        self._dirty = True
        return super().__setitem__(index, value)

    def __delitem__(self, index):
        self._dirty = True
        return super().__delitem__(index)

    def clear(self):
        self._dirty = True
        return super().clear()

    def insert(self, index, obj):
        self._dirty = True
        return super().insert(index, obj)

    def pop(self, index=-1):
        self._dirty = True
        return super().pop(index)

    def remove(self, value):
        self._dirty = True
        return super().remove(value)

    def reverse(self):
        self._dirty = True
        return super().reverse()

    def sort(self, *args, **kwargs):
        self._dirty = True
        return super().sort(*args, **kwargs)


def _init_worker(site: Site | bytes) -> None:
    die_with_parent()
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
    base = {f.name: list(getattr(ex, f.name)) for f in dataclasses.fields(ex)}
    for name, items in base.items():
        setattr(ex, name, _GuardedList(items))
    _WORKER.update(site=site, specs=site.python_page_specs(), base=base)


def _render_chunk(indices: list[int]) -> list[RenderedPage]:
    site, specs, base = _WORKER["site"], _WORKER["specs"], _WORKER["base"]
    ex = site.exclusions
    base_items = tuple(base.items())
    out: list[RenderedPage] = []
    views: list[tuple[int, tuple[str, str, dict]]] = []  # (place in out, page rendered from its view)
    for i in indices:
        path, template, args = specs[i]
        # every page starts from the state the parent had before rendering, so that what a page
        # records does not depend on which pages this worker rendered before it
        for name, items in base_items:
            cur = getattr(ex, name)
            n_base = len(items)
            if type(cur) is not _GuardedList or cur._dirty:
                setattr(ex, name, _GuardedList(items))
            elif len(cur) != n_base:
                del cur[n_base:]
                cur._dirty = False
        if site.is_view_page(template):
            # what the page records, it records while its view is made
            views.append((len(out), (path, template, args())))
            scan = None
        else:
            scan = site.render_and_write(path, template, args())
        added = {}
        for name, items in base_items:
            now = getattr(ex, name)
            n_base = len(items)
            dirty = type(now) is not _GuardedList or now._dirty
            if dirty or len(now) != n_base:
                if dirty and now[:n_base] != items:
                    raise RuntimeError(f"{path}: rendering changed exclusions.{name} other than by appending")
                if len(now) > n_base:
                    added[name] = now[n_base:]
                elif len(now) < n_base:
                    raise RuntimeError(f"{path}: rendering changed exclusions.{name} other than by appending")
        out.append(RenderedPage(path, scan, added))
    if views:
        # a forked process has no thread pool: the worker's pages are rendered one by one
        for (k, _), scan in zip(views, site.write_view_pages([v for _, v in views], parallel=False)):
            out[k].scan = scan
    return out


_SINGLETON_TEMPLATES = frozenset({"index.html", "slice.html", "bibliography.html", "grid.html", "problems.html",
                                    "implications.html", "list_spaces.html",
                                    "list_theorems.html", "list_glossary.html", "cardinals.html"})
_HEAVY_TEMPLATES = frozenset({"family.html", "property.html", "glossary.html", "problems_domain.html"})
_MEDIUM_TEMPLATES = frozenset({"space.html"})


def _chunks(specs: list, stop: int, jobs: int) -> list[list[int]]:
    """Chunks of page indices ordered heaviest-first (LPT) so slow pages (studies, families,
    properties, spaces) are distributed across workers instead of clustering on one worker at the tail."""
    singletons = [[i] for i in range(stop) if specs[i][1] in _SINGLETON_TEMPLATES]
    heavy = [i for i in range(stop) if specs[i][1] in _HEAVY_TEMPLATES]
    medium = [i for i in range(stop) if specs[i][1] in _MEDIUM_TEMPLATES]
    light_by_tmpl: dict[str, list[int]] = {}
    for i in range(stop):
        t = specs[i][1]
        if t not in _SINGLETON_TEMPLATES and t not in _HEAVY_TEMPLATES and t not in _MEDIUM_TEMPLATES:
            light_by_tmpl.setdefault(t, []).append(i)
    chunks: list[list[int]] = list(singletons)
    if heavy:
        hsize = max(1, min(8, (len(heavy) + jobs * 4 - 1) // (jobs * 4)))
        chunks.extend(heavy[i:i + hsize] for i in range(0, len(heavy), hsize))
    if medium:
        msize = max(1, min(96, (len(medium) + jobs * 8 - 1) // (jobs * 8)))
        chunks.extend(medium[i:i + msize] for i in range(0, len(medium), msize))
    for group in light_by_tmpl.values():
        lsize = max(1, min(512, max(64, (len(group) + jobs * 8 - 1) // (jobs * 8))))
        chunks.extend(group[i:i + lsize] for i in range(0, len(group), lsize))
    return chunks


def _rendered(site: Site, stop: int) -> bytes:
    """In a forked process: the first ``stop`` pages rendered and written, or the error, pickled."""
    try:
        _init_worker(site)
        return pickle.dumps((True, _render_chunk(list(range(stop)))), protocol=pickle.HIGHEST_PROTOCOL)
    except BaseException as exc:  # noqa: BLE001 (raised again in the parent)
        exc.add_note("in the process rendering pages:\n" + traceback.format_exc())
        try:
            payload = pickle.dumps((False, exc), protocol=pickle.HIGHEST_PROTOCOL)
            pickle.loads(payload)
        except Exception:  # noqa: BLE001 (an error of a kind that cannot be sent as it is)
            payload = pickle.dumps((False, SiteError(f"{type(exc).__name__}: {exc}")))
        return payload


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
    scans = site.scans
    ex = site.exclusions
    if jobs == 1 and method == "fork" and hasattr(os, "fork"):
        # Direct single-fork worker: avoids ProcessPoolExecutor startup/manager thread and
        # per-chunk pickle IPC when all remaining Python pages fit comfortably on one worker
        # while the parent renders the ~31k native Rust pages.
        import select
        import signal
        import tempfile
        import time

        # the worker leaves its pages' scans in a file and ends (the pipe only says that it has):
        # one that waited to hand them over, while this process does its own part, would keep over
        # 1 GB of its own (measured 2026-12-29)
        result = tempfile.TemporaryFile()
        r_fd, w_fd = os.pipe()
        with warnings.catch_warnings():
            warnings.simplefilter("ignore", DeprecationWarning)
            pid = os.fork()
        if pid == 0:
            code = 1
            try:  # (whatever happens, this process must not go on with what its parent is doing)
                gc.disable()  # (it renders some hundreds of pages and ends)
                os.close(r_fd)
                payload = _rendered(site, stop)
                result.write(payload)
                result.flush()
                code = 0
            except BaseException:
                traceback.print_exc()
                raise
            finally:
                os._exit(code)
        os.close(w_fd)
        later: dict[str, list] = {}
        try:
            if meanwhile is not None:
                before = {f.name: len(getattr(ex, f.name)) for f in dataclasses.fields(ex)}
                meanwhile()
                for name, n in before.items():
                    current = getattr(ex, name)
                    if len(current) > n:
                        later[name] = current[n:]
                        del current[n:]
            deadline = (time.monotonic() + FORCED_FORK_TIMEOUT) if forced_fork() else None
            try:
                while True:
                    if deadline is not None:
                        rem = deadline - time.monotonic()
                        if rem <= 0 or not select.select([r_fd], [], [], rem)[0]:
                            os.kill(pid, signal.SIGKILL)
                            raise TimeoutError
                    if not os.read(r_fd, 1):
                        break
            finally:
                os.close(r_fd)
                r_fd = -1
            _, status = os.waitpid(pid, 0)
        except TimeoutError as exc:
            if r_fd >= 0:
                os.close(r_fd)
            os.kill(pid, signal.SIGKILL)
            os.waitpid(pid, 0)
            raise SiteError(f"the processes rendering pages took over {FORCED_FORK_TIMEOUT:.0f} s") from exc
        except BaseException:
            if r_fd >= 0:
                os.close(r_fd)
            try:
                os.kill(pid, signal.SIGKILL)
            except OSError:
                pass
            try:
                os.waitpid(pid, 0)
            except OSError:
                pass
            raise
        with result:
            result.seek(0)
            data = result.read()
        if status != 0 or not data:
            raise SiteError(f"a process rendering pages stopped unexpectedly (status {status})")
        ok, payload_val = pickle.loads(data)
        if not ok:
            raise payload_val
        for page in payload_val:
            if page.path in scans:
                raise SiteError(f"two pages at {page.path}")
            scans[page.path] = page.scan
            for name, items in page.exclusions.items():
                current = getattr(ex, name)
                if name == "links":
                    for x in items:
                        if x not in current:
                            current.append(x)
                else:
                    current.extend(items)
        for name, items in later.items():
            current = getattr(ex, name)
            current.extend(x for x in items if name != "links" or x not in current)
        if stop < len(specs):
            raise SiteError(f"two pages at {specs[stop][0]}")
        return

    import multiprocessing

    context = multiprocessing.get_context(method)
    if method == "fork":
        state: Site | bytes = site
    else:
        state = pickle.dumps(site, protocol=pickle.HIGHEST_PROTOCOL)
    pool = ProcessPoolExecutor(max_workers=jobs, mp_context=context, initializer=_init_worker,
                               initargs=(state,))
    chunks = _chunks(specs, stop, jobs)
    timeout = FORCED_FORK_TIMEOUT if method == "fork" and forced_fork() else None
    try:
        with warnings.catch_warnings():
            # (CPython warns of a fork while other threads run: see start_method)
            warnings.simplefilter("ignore", DeprecationWarning)
            futures = [(idxs, pool.submit(_render_chunk, idxs)) for idxs in chunks]
        later: dict[str, list] = {}
        if meanwhile is not None:
            before = {f.name: len(getattr(ex, f.name)) for f in dataclasses.fields(ex)}
            meanwhile()
            for name, n in before.items():
                current = getattr(ex, name)
                if len(current) > n:
                    later[name] = current[n:]
                    del current[n:]
        ordered: list[RenderedPage | None] = [None] * stop
        # Collect in serial index order so the first error raised matches the serial build.
        for idxs, fut in sorted(futures, key=lambda pair: pair[0][0]):
            chunk = fut.result(timeout=timeout)
            for idx, page in zip(idxs, chunk):
                ordered[idx] = page
        for page in ordered:
            assert page is not None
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
    except TimeoutError as exc:
        for process in list(getattr(pool, "_processes", {}).values()):
            process.kill()  # (stuck: shutting the pool down would wait for them for ever)
        raise SiteError(f"the processes rendering pages took over {FORCED_FORK_TIMEOUT:.0f} s") from exc
    finally:
        pool.shutdown(wait=True, cancel_futures=True)
    if stop < len(specs):
        raise SiteError(f"two pages at {specs[stop][0]}")
