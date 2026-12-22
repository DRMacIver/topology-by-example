"""Data test: the real site builds from content/, every internal link resolves, every content
record has a page, the front page presents the studies and content/home.md, and each study's
page agrees with the slice algorithm."""

import functools
import html as html_lib
import json
import os
import re
import time
from pathlib import Path
from typing import NamedTuple

import pytest

from topology_by_example import _query
from topology_by_example.content import facts, iter_records, no_collection, parse_expr
from topology_by_example.content_references import load_reference_context, record_references
from topology_by_example.site import SiteConfig, build_site
from topology_by_example.site import build as site_build
from topology_by_example.site.hierarchy import implication_of
from topology_by_example.site.jscheck import decide_in_node, node
from topology_by_example.slices import (Witness, decide, pretty, row_str)

SPARSE_STUDY = "connectedness-separation-covering"


def _build(real_site_dir, content=None):
    # The builder turns the cyclic collector off while it makes its model, whose millions of
    # objects are kept; here it stays off to the end of the build, where this process renders its
    # share of the pages and writes the data beside the rendering processes (2.5 s of collections
    # that free next to nothing, measured 2026-12-20).
    with no_collection():
        # Reuse the incremental site cache locally between runs, but skip writing the ~1.2 GB
        # ephemeral cache on fresh CI runners unless TBX_SITE_CACHE is explicitly requested.
        default_cache = "0" if os.environ.get("CI") else "1"
        return build_site(real_site_dir("strict"), config=SiteConfig(strict=True), scan_resources=True,
                          incremental=os.environ.get("TBX_SITE_CACHE", default_cache) != "0", content=content)


class SitePages(NamedTuple):
    """What a test of the built pages alone reads of the build: it needs no model of the site, so
    under pytest-xdist it can run in another process than the one that built."""

    out: Path
    #: ``BuildResult.checked_pages`` and ``BuildResult.external_resources`` of the build
    checked_pages: int
    external_resources: tuple[str, ...] | None


def _shared_dir(tmp_path_factory) -> Path | None:
    """In a pytest-xdist worker, the directory of this run where the building worker says how its
    build went (a sibling of the workers' base temporary directories, so it is new with every
    run); None in a run of one process."""
    if not os.environ.get("PYTEST_XDIST_WORKER"):
        return None
    shared = tmp_path_factory.getbasetemp().parent / "tbx-site-build"
    shared.mkdir(exist_ok=True)
    return shared


def _write(path: Path, data: dict) -> None:
    tmp = path.with_name(f"{path.name}.{os.getpid()}")
    tmp.write_text(json.dumps(data), encoding="utf-8")
    os.replace(tmp, path)  # readers see the whole file or none


def _lock(path: Path, *, wait: bool):
    """An exclusive lock on ``path``, as an open file (closing it, or the death of the process,
    releases it); None if ``wait`` is false and another process holds it, or where there are no
    such locks. (A lock of the process, ``lockf``, and not of the open file, ``flock``: the
    processes a build forks to render inherit the file, and would hold a ``flock`` after the
    builder was killed.)"""
    try:
        import fcntl
    except ImportError:  # no such lock: a waiting test finds a dead builder by its time limit only
        return None
    handle = path.open("a")
    try:
        fcntl.lockf(handle, fcntl.LOCK_EX | (0 if wait else fcntl.LOCK_NB))
    except OSError:
        handle.close()
        return None
    return handle


_UNIFIED_SITE_RESULTS: dict[tuple[str, str], str] = {}


def _release_built(result, real_content=None) -> None:
    """Drop the built Site model after test_site_data.py finishes so subsequent modules in a
    serial run do not carry ~2 GB of site/scan/cell/Derivation objects across later tests or forks."""
    _family_page.cache_clear()
    _UNIFIED_SITE_RESULTS.clear()
    with no_collection():
        site = getattr(result, "_site", None)
        if site is not None:
            site.__dict__.clear()
            result._site = None
        if getattr(result, "pages", None):
            result.pages.clear()
        if real_content is not None:
            # Keep the lightweight native RowResult handles on real_content._rows while releasing
            # the ~800k materialized Python Derivation objects populated during Site._compute.
            for row in real_content._rows.values():
                if "_native" in row.__dict__:
                    row.__dict__.pop("derivations", None)


@pytest.fixture(scope="module")
def built(real_site_dir, tmp_path_factory, real_content):
    """The publishing build. The builder checks its links (failing on any problem) and, asked to,
    scans what its pages load from the same parse of each page. The build is kept between runs
    and made again only when one of its inputs has changed.

    Under pytest-xdist it also tells the other workers how the build went, for ``site_pages``:
    it holds ``lock`` from before ``started`` exists until ``done.json`` does."""
    shared = _shared_dir(tmp_path_factory)
    if shared is None:
        result = _build(real_site_dir, real_content)
        try:
            yield result
        finally:
            _release_built(result, real_content)
        return
    held = _lock(shared / "lock", wait=True)
    result = None
    try:
        (shared / "started").touch()
        try:
            result = _build(real_site_dir, real_content)
        except BaseException as e:
            _write(shared / "done.json", {"ok": False, "error": f"{type(e).__name__}: {e}"[:2000]})
            raise
        resources = result.external_resources
        _write(shared / "done.json", {
            "ok": True, "out": str(result.out), "checked_pages": result.checked_pages,
            "external_resources": None if resources is None else list(resources)})
    finally:
        if held is not None:
            held.close()
    try:
        yield result
    finally:
        _release_built(result, real_content)


def _builder_expected(session) -> bool:
    """Whether a test of this run, outside the group of the tests of the pages alone, has the
    build made (in whichever worker its group is sent to)."""
    from conftest import SITE_PAGES_GROUP, _group

    return any("built" in item.fixturenames and _group(item.nodeid) != SITE_PAGES_GROUP
               for item in session.items)


@pytest.fixture(scope="module")
def site_pages(request, tmp_path_factory) -> SitePages:
    """The built site for a test that reads only its pages (the tests of the group
    ``conftest.SITE_PAGES_GROUP``, which pytest-xdist may run in another worker than ``built``,
    after the other groups). There is one build in a run: where another test of the run has it
    made, this waits for it (at most ``$TBX_SITE_WAIT`` seconds, 900 unless set) and fails if it
    failed or if its process died; otherwise (one process, or only these tests selected) the
    build is made here."""
    shared = _shared_dir(tmp_path_factory)
    if shared is None or not _builder_expected(request.session):
        result = request.getfixturevalue("built")
        return SitePages(result.out, result.checked_pages, result.external_resources)
    done, limit = shared / "done.json", float(os.environ.get("TBX_SITE_WAIT", "900"))
    start = time.monotonic()
    while not done.exists():
        if (shared / "started").exists() and (free := _lock(shared / "lock", wait=False)) is not None:
            free.close()
            if done.exists():  # finished between the two looks
                break
            pytest.fail("the process building the real site (the fixture `built`) ended without "
                        "reporting a result", pytrace=False)
        if time.monotonic() - start > limit:
            pytest.fail(f"no build of the real site after {limit:.0f} s (the fixture `built` of "
                        "another worker makes it)", pytrace=False)
        time.sleep(0.1)
    report = json.loads(done.read_text(encoding="utf-8"))
    if not report["ok"]:
        pytest.fail(f"the build of the real site failed in another worker: {report['error']}", pytrace=False)
    resources = report["external_resources"]
    return SitePages(Path(report["out"]), report["checked_pages"],
                     None if resources is None else tuple(resources))


@pytest.fixture(scope="module")
def content(built):
    """Everything in content/, as the builder loaded it (not a second load)."""
    return built.site.all


@functools.cache
def _family_page(path: Path) -> str:
    """A family's page, read once for all its members (and for every test that reads them)."""
    return path.read_text(encoding="utf-8")


def space_html(built, sid: str) -> str:
    """A space's page; for a member of a family, its section of the family's page, with the
    member's anchor prefix (``m-<id>-``) taken off its ids and local links, so that it reads like a
    space page."""
    sp = built.site.c.spaces[sid]
    if sp.family is None:
        return (built.out / "spaces" / f"{sid}.html").read_text(encoding="utf-8")
    html = _family_page(built.out / "families" / f"{sp.family}.html")
    start = html.index(f'<section class="member" id="m-{sid}"')
    ends = [i for i in (html.find('<section class="member"', start + 1),
                        html.find('<section class="references" aria-labelledby="refs-h">', start),
                        html.find("</main>", start)) if i >= 0]
    return html[start:min(ends)].replace(f"m-{sid}-", "")


def _fork_verify(items: list, check_fn, *, max_workers: int = 4) -> None:
    """Run read-only parity assertions across forked workers when running serially on POSIX.
    Every item is checked identically; under pytest-xdist or without fork, runs serially."""
    n_workers = min(max_workers, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or len(items) < n_workers * 4
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
    ):
        for item in items:
            check_fn(item)
        return
    chunks = [items[i::n_workers] for i in range(n_workers)]
    children: list[tuple[int, int]] = []
    for chunk in chunks:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            import gc
            gc.disable()
            os.close(r_fd)
            err = ""
            try:
                for item in chunk:
                    check_fn(item)
            except BaseException as exc:
                err = f"{type(exc).__name__}: {exc}"
            try:
                if err:
                    os.write(w_fd, err.encode("utf-8", errors="replace"))
            finally:
                os.close(w_fd)
                os._exit(1 if err else 0)
        os.close(w_fd)
        children.append((pid, r_fd))
    errors: list[str] = []
    for pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        if status != 0:
            msg = b"".join(parts).decode("utf-8", errors="replace")
            errors.append(msg or f"worker exited with status {status}")
    if errors:
        raise AssertionError("; ".join(errors))


def _native_pages_sample(built):
    site = built.site
    specs = site.page_specs()
    sample = specs[::80] + [s for s in specs if s[1] == "lean_module.html"][::50]
    assert len(sample) > 200
    out = built.out
    # Sort descending by rendered file size so strided worker chunks balance heavy pages evenly.
    sample.sort(key=lambda s: os.path.getsize(out / s[0]), reverse=True)
    return sample


def _check_native_pages_chunk(built, chunk) -> None:
    from topology_by_example.site import render

    site = built.site
    out = built.out
    old_hl = site_build.NATIVE_HIGHLIGHT
    old_md = render.NATIVE_MARKDOWN
    old_inline = getattr(site.renderer, "_inline_cache", None)
    site_build.NATIVE_HIGHLIGHT = False
    render.NATIVE_MARKDOWN = False
    site.renderer._inline_cache = {}
    try:
        for path, template, args in chunk:
            assert (out / path).read_text(encoding="utf-8") == site.render_html(path, template, **args()), path
    finally:
        site_build.NATIVE_HIGHLIGHT = old_hl
        render.NATIVE_MARKDOWN = old_md
        if old_inline is not None:
            site.renderer._inline_cache = old_inline


def _native_scan_sample(out: Path) -> list[str]:
    html_files = []
    for root, _, names in os.walk(out):
        for n in names:
            if n.endswith(".html"):
                html_files.append(os.path.join(root, n))
    html_files.sort()
    sample = html_files[::20]
    # Sort descending by file size so strided worker chunks balance large pages evenly.
    sample.sort(key=os.path.getsize, reverse=True)
    return sample


def _check_native_scan_chunk(chunk: list[str]) -> None:
    from topology_by_example.site import check

    for path in chunk:
        text = Path(path).read_text(encoding="utf-8")
        page = check._native_parse(text, True)
        assert page is not None, path
        assert check.PageScan.of(page) == check.PageScan.of(check._parse(text, check._PageAndResources)), path


def _cell_markup_inputs(built):
    site = built.site
    c = site.c
    spaces = list(c.spaces)[::40] + [s for s, sp in c.spaces.items() if sp.family is not None][::12]
    spaces += [s for s, sp in c.spaces.items() if sp.operator is not None][::30]
    return list(dict.fromkeys(spaces)), list(c.properties)[::9], list(c.theorems)[::25]


@pytest.mark.integration
def test_native_pages_match_python(built, monkeypatch, _parallel_site_checks):
    """Pages the build rendered with its Rust kernels are byte for byte the pages the Python
    reference implementations render (a sample of every kind of page, and of the Lean pages)."""
    if _parallel_site_checks is not None and "native_pages_match" in _parallel_site_checks:
        err = _parallel_site_checks["native_pages_match"]
        if err:
            raise AssertionError(err)
        return
    from topology_by_example.site import render

    site = built.site
    monkeypatch.setattr(site_build, "NATIVE_HIGHLIGHT", False)
    monkeypatch.setattr(render, "NATIVE_MARKDOWN", False)
    monkeypatch.setattr(site.renderer, "_inline_cache", {}, raising=False)
    sample = _native_pages_sample(built)
    out = built.out

    def _check_page(spec):
        path, template, args = spec
        assert (out / path).read_text(encoding="utf-8") == site.render_html(path, template, **args()), path

    _fork_verify(sample, _check_page)


def _read_exact_fd(fd: int, n: int) -> bytes:
    buf = bytearray()
    while len(buf) < n:
        chunk = os.read(fd, n - len(buf))
        if not chunk:
            return bytes(buf)
        buf.extend(chunk)
    return bytes(buf)


def _write_all_fd(fd: int, data: bytes) -> None:
    view = memoryview(data)
    while view:
        n = os.write(fd, view)
        view = view[n:]


def _run_forked_task_pool(tasks: list[tuple[str, object]], n_workers: int) -> dict[str, tuple[str, int]]:
    """Run ``tasks`` dynamically across ``n_workers`` persistent forked workers (one fork per
    worker instead of re-forking a 2 GB process per test phase), returning ``{name: (err, count)}``."""
    import gc
    import select
    import struct

    # Freeze all ~2M live Site/Content objects before fork so copy-on-write pages stay shared
    # across workers instead of every worker faulting them during cyclic GC walks.
    gc.freeze()
    workers: list[tuple[int, int, int]] = []
    try:
        for _ in range(n_workers):
            in_r, in_w = os.pipe()
            out_r, out_w = os.pipe()
            pid = os.fork()
            if pid == 0:
                gc.disable()
                os.close(in_w)
                os.close(out_r)
                for _, p_in_w, p_out_r in workers:
                    os.close(p_in_w)
                    os.close(p_out_r)
                try:
                    while True:
                        hdr = _read_exact_fd(in_r, 4)
                        if len(hdr) < 4:
                            break
                        (idx,) = struct.unpack("!I", hdr)
                        err_b = b""
                        count = 0
                        try:
                            val = tasks[idx][1]()
                            if isinstance(val, int):
                                count = val
                        except BaseException as exc:
                            err_b = f"{type(exc).__name__}: {exc}".encode("utf-8", errors="replace")
                        _write_all_fd(out_w, struct.pack("!II", count, len(err_b)) + err_b)
                finally:
                    os.close(in_r)
                    os.close(out_w)
                    os._exit(0)
            os.close(in_r)
            os.close(out_w)
            workers.append((pid, in_w, out_r))

        results: dict[str, tuple[str, int]] = {}
        in_flight: dict[int, tuple[int, int]] = {}
        next_idx = 0
        for w_idx in range(min(n_workers, len(tasks))):
            _, in_w, out_r = workers[w_idx]
            _write_all_fd(in_w, struct.pack("!I", next_idx))
            in_flight[out_r] = (w_idx, next_idx)
            next_idx += 1

        try:
            while in_flight:
                ready, _, _ = select.select(list(in_flight), [], [])
                for out_r in ready:
                    w_idx, t_idx = in_flight.pop(out_r)
                    name = tasks[t_idx][0]
                    hdr = _read_exact_fd(out_r, 8)
                    if len(hdr) < 8:
                        results[name] = ("forked check worker exited unexpectedly", 0)
                    else:
                        count, err_len = struct.unpack("!II", hdr)
                        err = _read_exact_fd(out_r, err_len).decode("utf-8", errors="replace") if err_len else ""
                        results[name] = (err, count)
                    if next_idx < len(tasks):
                        _, in_w, next_out_r = workers[w_idx]
                        _write_all_fd(in_w, struct.pack("!I", next_idx))
                        in_flight[next_out_r] = (w_idx, next_idx)
                        next_idx += 1
        finally:
            for _, in_w, _ in workers:
                os.close(in_w)
            for pid, _, out_r in workers:
                os.close(out_r)
                os.waitpid(pid, 0)
        return results
    finally:
        gc.unfreeze()


def _assert_parallel_check(results: dict[str, str] | None, name: str, fn) -> None:
    if results is None:
        fn()
        return
    err = results[name]
    if err:
        raise AssertionError(err)


@pytest.fixture(scope="module")
def _parallel_site_checks(request, built, content) -> dict[str, str] | None:
    """Run all independent read-only post-build checks (site checks, native-pages parity,
    cell-markup parity, and HTML-parser scan parity) through ONE persistent 4-worker fork pool
    during serial full-module runs."""
    n_workers = min(4, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or len(request.session.items) < 8
    ):
        return None
    session_names = {item.originalname for item in request.session.items}
    has_node = node() is not None
    tasks: list[tuple[str, object]] = []

    # Run both Node.js checks sequentially in one worker task so only ONE persistent Node
    # process is spawned instead of two cold Node startups.
    if has_node:
        def _run_node_checks():
            _check_browser_decisions(built.site)
            _check_grid_data(built)
        tasks.append(("__node_both", _run_node_checks))
    else:
        tasks.append(("grid_data", lambda: _check_grid_data(built)))
    # Cap internal Rust threads inside the 4-worker fork pool so disk scans don't oversubscribe 4-vCPU CI.
    # Pre-compile Lean identifier names ONCE before fork and split reader pages into 4 size-balanced chunks.
    nli_keys: list[str] = []
    if "test_no_lean_identifiers_on_reader_pages" in session_names:
        nli_names, nli_pages = _prepare_no_lean_identifiers(built, content)
        for idx in range(4):
            ch = nli_pages[idx::4]
            k = f"__nli_{idx}"
            nli_keys.append(k)
            tasks.append((k, lambda ch=ch, nli_names=nli_names: _check_no_lean_identifiers_chunk(built, ch, nli_names, threads=1)))

    n_chunks = 8
    scan_keys: list[str] = []
    if "test_native_scan_matches_html_parser" in session_names:
        scan_sample = _native_scan_sample(built.out)
        for idx in range(n_chunks):
            ch = scan_sample[idx::n_chunks]
            k = f"__scan_{idx}"
            scan_keys.append(k)
            tasks.append((k, lambda ch=ch: _check_native_scan_chunk(ch)))

    markup_keys: list[str] = []
    warm_tids: set[str] = set()
    if "test_cell_markup_matches_python_builders" in session_names:
        from topology_by_example.site import views

        if views.NATIVE_CELLS:
            from test_native_site import _build_cell_markup_tasks

            sp_ids, prop_ids, thm_ids = _cell_markup_inputs(built)
            warm_tids.update(thm_ids)
            for idx, fn in enumerate(_build_cell_markup_tasks(built.site, sp_ids, prop_ids, thm_ids, n_chunks)):
                k = f"__markup_{idx}"
                markup_keys.append(k)
                tasks.append((k, fn))

    pages_keys: list[str] = []
    if "test_native_pages_match_python" in session_names:
        pages_sample = _native_pages_sample(built)
        for path, template, _ in pages_sample:
            if template == "theorem.html" and path.startswith("theorems/") and path.endswith(".html"):
                warm_tids.add(path[len("theorems/") : -len(".html")])
        for idx in range(n_chunks):
            ch = pages_sample[idx::n_chunks]
            k = f"__pages_{idx}"
            pages_keys.append(k)
            tasks.append((k, lambda ch=ch: _check_native_pages_chunk(built, ch)))

    # Warm theorem subset indexes, single-property predicates, arg_subject strings, and Lean
    # resolver tails ONCE in parent before fork so all 4 workers share them copy-on-write.
    if warm_tids and hasattr(built.site, "_warm_theorem_subset"):
        built.site._warm_theorem_subset(warm_tids)
    if markup_keys:
        site = built.site
        for pid in site.c.properties:
            site.predicates((site._item("property", pid, True),), False, None)
            site.predicates((site._item("property", pid, False),), False, None)
        for sid in {a for sp in site.c.spaces.values() if sp.args for a in sp.args}:
            site.arg_subject(sid)
    if pages_keys:
        built.site.lean_resolver("../")
        _ = built.site._near_spaces

    # Schedule remaining Rust disk scans with threads=1 inside the 4-worker fork pool.
    tasks.append(("references_sections", lambda: _check_references_sections(built, content, threads=1)))
    tasks.append(("lean_terms", lambda: _check_lean_terms(built, threads=1)))
    tasks.append(("facts_section", lambda: _check_facts_section(built)))
    tasks.append(("implications_page", lambda: _check_implications_page(built, content)))
    tasks.append(("front_page_lists", lambda: _check_front_page_lists(built, content)))
    tasks.append(("every_cell", lambda: _check_every_cell(built, content)))
    tasks.append(("every_record", lambda: _check_every_record(built, content)))
    tasks.append(("cardinal_functions", lambda: _check_cardinal_functions(built)))
    tasks.append(("study_diagrams", lambda: _check_study_diagrams(built, content)))
    tasks.append(("cardinal_bridges", lambda: _check_cardinal_bridges(built)))
    tasks.append(("every_lean_field", lambda: _check_every_lean_field(built)))
    tasks.append(("cardinal_examples", lambda: _check_cardinal_examples(built)))
    tasks.append(("front_page_nav", lambda: _check_front_page_nav(built, content)))
    tasks.append(("bibliography", lambda: _check_bibliography(built)))
    tasks.append(("cardinal_questions", lambda: _check_cardinal_questions(built)))

    raw = _run_forked_task_pool(tasks, n_workers)
    out: dict[str, str] = {k: err for k, (err, _) in raw.items() if not k.startswith("__")}
    if nli_keys:
        nli_errs = [raw[k][0] for k in nli_keys if k in raw and raw[k][0]]
        out["no_lean_identifiers"] = "; ".join(nli_errs)
    if "__node_both" in raw:
        err = raw["__node_both"][0]
        out["browser_decisions"] = err
        out["grid_data"] = err
    if pages_keys:
        errs = [raw[k][0] for k in pages_keys if raw[k][0]]
        out["native_pages_match"] = "; ".join(errs)
    if markup_keys:
        errs = [raw[k][0] for k in markup_keys if raw[k][0]]
        total_compared = sum(raw[k][1] for k in markup_keys)
        if not errs and total_compared <= 300:
            errs.append(f"expected > 300 compared cell markup parts, got {total_compared}")
        out["cell_markup"] = "; ".join(errs)
    if scan_keys:
        errs = [raw[k][0] for k in scan_keys if raw[k][0]]
        _UNIFIED_SITE_RESULTS[(str(built.out), "native_scan")] = "; ".join(errs)
    return out


@pytest.mark.integration
def test_every_record_has_a_page(built, content, _parallel_site_checks):
    """Every listed record has a page; archived non-monograph slices stay in content/slices/
    but are hidden from the published site, which exposes monographs/ instead of studies/."""
    _assert_parallel_check(_parallel_site_checks, "every_record", lambda: _check_every_record(built, content))


def _check_every_record(built, content):
    c = built.site.c
    assert not (built.out / "studies").exists()
    spaces = {sid: sp for sid, sp in c.spaces.items() if sp.family is None}
    for d, table in (("glossary", content.glossary), ("properties", content.properties), ("spaces", spaces),
                     ("theorems", c.theorems), ("constructions", content.operators),
                     ("axioms", content.axioms), ("problems", content.open_problems),
                     ("families", c.families)):
        for rid in table:
            assert (built.out / d / f"{rid}.html").is_file(), (d, rid)
    assert (built.out / "monographs" / "index.html").is_file()
    for sid in c.slices:
        assert (built.out / built.site.page_path("slice", sid)).is_file(), sid
    # a member of a family has no page of its own: a section of its family's page
    scans = built.site.scans
    for sid, sp in c.spaces.items():
        if sp.family is not None:
            assert not (built.out / "spaces" / f"{sid}.html").exists(), sid
            assert f"m-{sid}" in scans[f"families/{sp.family}.html"].ids, sid
    assert set(c.main_properties) == set(content.main_properties)
    assert (built.out / "problems" / "index.html").is_file()


@pytest.mark.integration
def test_study_diagrams(built, content, _parallel_site_checks):
    """Each published monograph draws its implications between single properties: one box per
    property, one arrow per implication of its transitive reduction (dashed for a chain), each
    linking to a page or to its entry in the list beneath, which names every implication with its
    "See it in Lean" link."""
    _assert_parallel_check(_parallel_site_checks, "study_diagrams", lambda: _check_study_diagrams(built, content))


def _check_study_diagrams(built, content):
    published = list(built.site.c.slices)
    for sid in published:
        s = content.slices[sid]
        page = (built.out / built.site.page_path("slice", sid)).read_text(encoding="utf-8")
        hier = re.search(r'<section class="hierarchy".*?</section>', page, re.S).group(0)
        svg = re.search(r'<svg class="dag-svg".*?</svg>', hier, re.S).group(0)
        nodes = re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z0-9-]+)\.html"', svg)
        assert sorted(nodes) == sorted(s.properties), sid
        edges = re.findall(r'<a class="dag-edge([^"]*)" href="([^"]*)" aria-label="([^"]*)"', svg)
        h = built.site.hierarchy(sid, "../")
        assert len(edges) == len(h.drawn)
        for cls, href, label in edges:
            assert href.startswith("../theorems/") or href.startswith(f"#x-{sid}-"), (sid, href)
            assert label and "$" not in label and "\\" not in label
        details = re.search(r'<details class="dag-list".*?</details>', hier, re.S).group(0)
        assert len(re.findall(rf'<li id="x-{sid}-', details)) == len(h.implications)
        assert details.count("See it in Lean") >= len(h.implications)
        # the labels are plain text: no TeX survives into the picture
        assert "$" not in svg and "\\(" not in svg


@pytest.mark.integration
def test_implications_page(built, content, _parallel_site_checks):
    """All verified single-property arrows, reduced across the entire catalogue."""
    _assert_parallel_check(_parallel_site_checks, "implications_page", lambda: _check_implications_page(built, content))


def _check_implications_page(built, content):
    index = (built.out / "properties/index.html").read_text(encoding="utf-8")
    assert 'href="../implications/index.html"' in index and "dag-properties-" not in index
    page = (built.out / "implications/index.html").read_text(encoding="utf-8")
    svgs = re.findall(r'<svg class="dag-svg" id="dag-properties-([a-z0-9-]+)".*?</svg>', page, re.S)
    ov = built.site.implications
    assert svgs == [d.key for d in ov.diagrams]
    from topology_by_example.site.implication_topics import TOPICS
    assert all(set(ps.split()) <= content.properties.keys() for _, _, ps in TOPICS)
    assert len(svgs) == len(set(svgs))
    appearances = [p for d in ov.diagrams for p in d.properties]
    assert set(ov.isolated).isdisjoint(appearances)
    assert set(ov.isolated).union(appearances) == set(content.properties)
    expected = {tid: implication_of(t.forbidden()) for tid, t in content.theorems.items()
                if t.kind == "implication" and t.status == "lean" and not t.conditions and not t.axioms}
    expected = {tid: e for tid, e in expected.items() if e}
    assert {t for d in ov.diagrams for t in d.theorems + d.other + d.outside} == set(expected)
    representatives = {p: r for d in ov.diagrams for p, r in d.representative.items()}
    graph = {p: set() for p in representatives.values()}
    for a, b in expected.values():
        if representatives[a] != representatives[b]:
            graph[representatives[a]].add(representatives[b])
    for p in graph:
        for a in graph:
            if p in graph[a]:
                graph[a].update(graph[p])
    assert all(p not in graph[p] for p in graph)
    scans = built.site.scans
    imp_links = {href for href, _ in scans["implications/index.html"].links}
    for d in ov.diagrams:
        svg = re.search(rf'<svg class="dag-svg" id="dag-properties-{d.key}".*?</svg>', page, re.S).group(0)
        nodes = re.findall(r'<a class="dag-node[^"]*" href="\.\./properties/([a-z0-9-]+)\.html"', svg)
        assert sorted(nodes) == sorted(set(d.representative.values()))
        node_set = set(nodes)
        for pid, rep in d.representative.items():
            want_href = f"../implications/index.html#dag-properties-{d.key}-node-{rep}"
            assert any(href == want_href for href, _ in scans[f"properties/{pid}.html"].links)
        edges = re.findall(r'<a class="dag-edge[^"]*" href="\.\./theorems/([a-z0-9-]+)\.html"', svg)
        assert edges == d.theorems
        for tid in d.theorems + d.other + d.outside:
            a, b = (representatives[p] for p in expected[tid])
            assert f"../theorems/{tid}.html" in imp_links
            if tid in d.outside:
                assert (a in node_set) != (b in node_set)
            else:
                assert a in node_set and b in node_set
            if tid in d.theorems:
                assert a != b and not any(b in graph[mid] for mid in graph[a])


def _study_card_counts(block: str) -> dict[str, int]:
    """The resolution counts stated on a sparse study's card."""
    text = re.sub(r"<[^>]+>", " ", block)
    def count(pattern: str) -> int:
        m = re.search(pattern, text)
        return int(m.group(1)) if m else 0
    counts = {
        "zfc": count(r"(\d+) combinations have examples in ZFC"),
        "conditional": count(r"(\d+) further combinations have conditional examples"),
        "independent": count(r"(\d+) combinations? ha(?:s|ve) opposite answers under different axioms"),
        "refuted": count(r"(\d+) further combinations are conditionally impossible"),
        "unresolved": count(r"(\d+) candidates remain unresolved"),
    }
    assert re.search(r"\d+ combinations have examples in ZFC", text)
    assert re.search(r"\d+ candidates remain unresolved", text)
    return counts


@pytest.mark.integration
def test_front_page_lists(built, content, _parallel_site_checks):
    """The front page introduces the site (from content/home.md), features its chosen items, and
    lists published volumes and companions. The full list is on the monographs index. The front page
    carries no study's lists or decide control. Each study's page lists exactly the combinations
    that occur and its minimal impossible combinations, each example linking the spaces of the
    package's answer (a basic example: the space itself)."""
    _assert_parallel_check(_parallel_site_checks, "front_page_lists", lambda: _check_front_page_lists(built, content))


def _check_front_page_lists(built, content):
    html = (built.out / "index.html").read_text(encoding="utf-8")
    assert set(built.site.front_studies) == set(built.site.c.slices)
    monos_html = (built.out / "monographs/index.html").read_text(encoding="utf-8")
    assert "decide-data" not in html and 'id="x-' not in html and 'id="c-' not in html
    for sid in built.site.front_studies:
        s = content.slices[sid]
        mono = built.site.monograph_by_slice[sid]
        block = re.search(rf'<li class="study-card" id="monograph-{mono.id}">.*?</li>', monos_html, re.S).group(0)
        assert f'href="../{mono.page_href}"' in block
        assert (f'id="monograph-{mono.id}"' in html) == (mono.status != "wip")
        page = (built.out / mono.page_href).read_text(encoding="utf-8")
        occ = re.findall(rf'<li id="c-{sid}-([01]+)" data-combo="\1"', page)
        counts = _study_card_counts(block)
        # The card's numbers are the sizes of the lists on the study page, and those lists
        # partition the candidates.
        assert counts["zfc"] == len(occ)
        assert counts["conditional"] == len(re.findall(rf'<li id="conditional-{sid}-[01]+"', page))
        assert counts["independent"] == len(re.findall(rf'<li id="i-{sid}-[01]+"', page))
        assert counts["refuted"] == len(re.findall(rf'<li id="conditional-refutation-{sid}-[01]+"', page))
        assert counts["unresolved"] == len(re.findall(rf'<li id="o-{sid}-[01]+"', page))
        assert sum(counts.values()) == len(s.sparse.candidates)
        assert ("Incomplete classification" in block) == (counts["unresolved"] > 0)
        if sid in (SPARSE_STUDY, "weak-separation"):
            # These studies are completely classified; a regression would reopen candidates.
            assert counts["unresolved"] == 0
        assert counts["zfc"] == s.sparse.manifest["witness_count"]
        assert sorted(occ) == sorted(w['pattern'] for w in s.sparse.manifest['witnesses'])
        assert 'class="decide' in page and "decide-data" in page
        assert built.site.decide_mode(sid) == "sparse"


def _check_browser_decisions(site):
    """The decide control's in-browser procedure (static/site.js, run with Node) gives the package's
    answer on every dense combination and sparse candidate, plus complement probes, in the
    built site; the embedded answers agree with the checked results."""
    models = {}
    rows_arg = {}
    study_meta = {}
    for sid in site.studies:
        s = site.full.slices[sid]
        lookup = site.decide_model(sid, "", "lookup")
        models[sid] = site.decide_model(sid, "", "computed")
        if s.sparse is not None:
            candidates = s.sparse.candidates
            outside = [r for r in range(min(1 << len(s.properties), len(candidates) + 3))
                       if r not in candidates][:3]
            codes = list(candidates.values()) + [row_str(r, len(s.properties)) for r in outside]
            assert len(codes) == len(candidates) + len(outside) and outside
            rows_arg[sid] = codes
            study_meta[sid] = (s, lookup, candidates, outside, codes)
        else:
            study_meta[sid] = (s, lookup, None, None, None)

    all_got = decide_in_node(models, rows=rows_arg or None)
    for sid, (s, lookup, candidates, outside, codes) in study_meta.items():
        got = all_got[sid]
        if s.sparse is not None:
            assert got == {code: lookup['answers'].get(code, lookup['outside']) for code in codes}
            assert len(lookup['answers']) == len(candidates) and lookup['mode'] == 'sparse'
            for r, outcome in site._results[sid].items():
                code = candidates[r]
                expected = outcome.kind
                if expected in ('unresolved', 'open'):
                    # The browser also reports verified one-sided results under extra axioms.
                    results = site.studies[sid].sparse_conditionals.get(code, [])
                    if any(cd.witness_kind == 'witness' for cd in results):
                        expected = 'conditional'
                    elif any(cd.refutation_kind == 'refuted' for cd in results):
                        expected = 'conditional-refuted'
                assert got[code]['kind'] == expected, (sid, code)
            assert all(got[row_str(r, len(s.properties))]['kind'] == 'refuted' for r in outside)
            continue
        assert got == lookup["answers"], sid
        for r in range(2 ** len(s.properties)):
            res, d = decide(site.full, s, r), lookup["answers"][row_str(r, len(s.properties))]
            if isinstance(res, Witness):
                # a sum reads "a + b", a product (a study combined by products) "a × b"
                assert [lookup["bases"][i]["id"] for i in d["bases"]] == re.split(r" [+×] ", pretty(res.expression))
            elif res.kind == "refuted":
                assert lookup["impossible"][d["imp"]]["key"] == res.theorem
            else:
                assert d["kind"] in ("open", "independent", "expected")


@pytest.mark.skipif(node() is None, reason="node is not installed")
@pytest.mark.integration
def test_browser_decision_procedure_matches_decide_on_every_real_study(built, _parallel_site_checks):
    """The in-browser decide procedure agrees with the package in the publishing build."""
    _assert_parallel_check(_parallel_site_checks, "browser_decisions", lambda: _check_browser_decisions(built.site))


@pytest.mark.integration
def test_sparse_study_resolution_counts_and_assumptions(built):
    """The study page's lists of unconditional, conditional and unresolved combinations partition
    the candidates and agree with the site's own summary."""
    site = built.site
    summary = site.study_summary(SPARSE_STUDY)
    sparse = site.c.slices[SPARSE_STUDY].sparse
    page = (built.out / site.page_path('slice', SPARSE_STUDY)).read_text(encoding='utf-8')
    conditional = set(re.findall(rf'<li id="conditional-{SPARSE_STUDY}-([01]+)"', page))
    unresolved = set(re.findall(rf'<li id="o-{SPARSE_STUDY}-([01]+)"', page))
    unconditional = {w['pattern'] for w in sparse.manifest['witnesses']}
    assert conditional == {v.row for v in site.sparse_conditional_rows(SPARSE_STUDY)}
    assert unresolved == {v.row for v in site.sparse_unresolved_rows(SPARSE_STUDY)}
    assert not (conditional & unresolved or conditional & unconditional or unresolved & unconditional)
    assert conditional | unresolved | unconditional == set(sparse.candidates.values())
    assert summary['candidates'] == len(sparse.candidates)
    assert summary['occurring'] == len(unconditional)
    assert summary['conditional_only'] == len(conditional)
    assert summary['outside'] == summary['total'] - summary['candidates']


@pytest.mark.integration
def test_sparse_study_explains_the_verification_boundary(built):
    site = built.site
    for sid, study in site.c.slices.items():
        if not study.sparse:
            continue
        page = (built.out / site.page_path("slice", sid)).read_text()
        assert "SAT solver" in page and "outside Lean" in page
        assert "AllWitnessRows" not in page
        assert "slice-witness" not in {kind for kind, _ in site.lean_links}
        for i, recipe in enumerate(study.sparse.conditional_recipes):
            assert any(cd.witness == parse_expr(recipe.recipe) and cd.witness_requires == recipe.axioms
                       for group in site.studies[sid].sparse_conditionals.values() for cd in group)


@pytest.mark.integration
def test_sparse_named_witnesses_link_to_their_solution_proofs(built):
    site = built.site
    page = (built.out / site.page_path("slice", "homeomorphism-groups")).read_text()
    for number in (5698, 5700, 5724):
        key = f"TBE-OP-{number}"
        entry = site.catalogue.by_id[key]
        assert f'{entry.page_path}">' in page and f'({key})</a>' in page


@pytest.mark.integration
def test_every_cell_is_on_its_space_page(built, content, _parallel_site_checks):
    _assert_parallel_check(_parallel_site_checks, "every_cell", lambda: _check_every_cell(built, content))


def _check_every_cell(built, content):
    c = built.site.c
    assert {p for st in c.slices.values() if not st.ambient for p in st.properties} <= set(c.main_properties)
    main_props = list(c.main_properties)
    scans = built.site.scans
    shown_facts = built.site.shown_facts
    for sid, sp in c.spaces.items():
        if sp.family is None:
            ids = scans[f"spaces/{sid}.html"].ids
            prefix = "p-"
        else:
            ids = scans[f"families/{sp.family}.html"].ids
            prefix = f"m-{sid}-p-"
        for pid in main_props:
            assert f"{prefix}{pid}" in ids, (sid, pid)
        for cell in shown_facts[sid]:
            assert f"{prefix}{cell.property}" in ids, (sid, cell.property)


def _facts_listed(html: str) -> list[str]:
    block = re.search(r'<ul class="facts-list">(.*?)</ul>', html, re.S)
    return re.findall(r'href="#p-([a-z0-9-]+)"', block.group(1)) if block else []


@pytest.mark.integration
def test_facts_section_follows_the_scope_rule(built, _parallel_site_checks):
    """Each space page's Facts section lists its positive facts (proved directly or following from
    theorems), its directly proved negative and independent facts, and the open questions a recorded problem asks, in
    the order of content.facts."""
    _assert_parallel_check(_parallel_site_checks, "facts_section", lambda: _check_facts_section(built))


def _check_facts_section(built):
    c = built.site.c
    by_space: dict[str, list] = {sid: [] for sid in c.spaces}
    for cell in built.site.fact_cells:
        if cell.space in by_space:
            by_space[cell.space].append(cell)
    standalone = [sid for sid, sp in c.spaces.items() if sp.family is None]
    listed_by_sid = dict(
        zip(
            standalone,
            _query.site_facts_listed([str(built.out / "spaces" / f"{sid}.html") for sid in standalone]),
            strict=True,
        )
    )
    by_family: dict[str, list[str]] = {}
    for sid, sp in c.spaces.items():
        if sp.family is not None:
            by_family.setdefault(sp.family, []).append(sid)
    if by_family:
        fam_jobs = [(str(built.out / "families" / f"{fid}.html"), sids) for fid, sids in by_family.items()]
        for (_, sids), res_list in zip(fam_jobs, _query.site_family_facts_listed(fam_jobs), strict=True):
            for sid, listed in zip(sids, res_list, strict=True):
                listed_by_sid[sid] = listed
    seen_negative_derived = False
    for sid in c.spaces:
        listed = listed_by_sid[sid]
        want = []
        for cell in by_space[sid]:
            direct = cell.derivation is not None and cell.derivation.asserted
            if cell.value in ("true", "independent") or (cell.value == "false" and direct) or cell.explained:
                want.append(cell.property)
            elif cell.value == "false":
                seen_negative_derived = True
        assert listed == want, sid
    assert seen_negative_derived  # the rule is not vacuous (e.g. the lexicographic square is not finite)


@pytest.mark.integration
def test_every_lean_field_resolves(built, _parallel_site_checks):
    """Every lean-status theorem and value, every space with a Lean type and every slice's Lean
    theorems has a "See it in Lean" target: an anchor on a Lean page."""
    _assert_parallel_check(_parallel_site_checks, "every_lean_field", lambda: _check_every_lean_field(built))


def _check_every_lean_field(built):
    site = built.site
    content = site.c
    keys = [("theorem", t) for t, x in content.theorems.items() if x.status == "lean"]
    keys += [("axiom", a) for a in content.axioms]
    keys += [("value", f"{s}/{p}") for s, sp in content.spaces.items() for p, v in sp.values.items()
             if v.status == "lean" and v.value != "independent"]
    # an independent value links each of its cases to its own declaration
    keys += [("case", f"{s}/{p}/{k}") for s, sp in content.spaces.items() for p, v in sp.values.items()
             if v.value == "independent" for k, cs in enumerate(v.cases, start=1) if cs.status == "lean"]
    keys += [("space", s) for s, sp in content.spaces.items() if sp.lean]
    keys += [(f"slice-{r}", s) for s, sl in content.slices.items() if sl.lean
             for r in (("correctness", "coverage", "bounds") if sl.sparse is not None
                       else ("correctness", "completeness"))]
    assert keys
    for key in keys:
        page, anchor = site.lean_links[key]
        assert page.startswith("lean/") and page in site.scans, key
        if anchor:
            assert anchor in site.scans[page].ids, key


def _ref_items(html: str) -> list[str] | None:
    sec = re.search(r'<section class="references" aria-labelledby="refs-h">(.*?)</section>', html, re.S)
    if sec is None:
        return None
    return [html_lib.unescape(re.sub(r"<[^>]+>", "", li)) for li in re.findall(r"<li>(.*?)</li>", sec.group(1), re.S)]


def _section_at(html: str, opening: str) -> str:
    """The first section of ``html`` whose tag starts with ``opening``, to the first ``</section>``
    after it (as ``re.search(opening + ".*?</section>", html, re.S)`` finds it)."""
    start = html.index(opening)
    return html[start:html.index("</section>", start + len(opening)) + len("</section>")]


@pytest.mark.integration
def test_references_sections_match_record_references(built, content, _parallel_site_checks):
    _assert_parallel_check(_parallel_site_checks, "references_sections", lambda: _check_references_sections(built, content))


def _check_references_sections(built, content, *, threads: int = 0):
    ctx = load_reference_context()
    kinds = {"Property": "properties", "Space": "spaces", "Theorem": "theorems", "Operator": "constructions",
             "Axiom": "axioms", "Slice": "studies", "Problem": "problems", "Family": "families",
             "GlossaryEntry": "glossary"}
    checked = 0
    spaces_seen = []
    content = built.site.c
    records = []
    jobs = []
    family_spaces = []
    out_str = str(built.out)
    for rec in iter_records(content):
        kind = type(rec).__name__
        if kind in ("Value", "SpaceResult", "FamilyValue", "FamilyResult"):
            continue  # shown with the proof or the result (below)
        if kind == "Space":
            spaces_seen.append(rec.id)
            if rec.family is not None:
                family_spaces.append(rec)
                continue
            path = f"{out_str}/spaces/{rec.id}.html"
            openings = [f'<section class="cell-detail" id="p-{pid}"' for pid in rec.values]
            openings += [f'<section class="result-detail" id="r-{rid}"' for rid in rec.results]
        elif kind == "Slice":
            path = f"{out_str}/{built.site.page_path('slice', rec.id)}"
            openings = []
        else:
            path = f"{out_str}/{kinds[kind]}/{rec.id}.html"
            openings = []
        records.append((rec, kind))
        jobs.append((path, openings))

    inspected = _query.site_references_inspect(jobs, threads)
    for (rec, kind), (items, counts) in zip(records, inspected, strict=True):
        if kind == "Space":
            idx = 0
            for pid, v in rec.values.items():
                has_ref = bool(v.references or v.sources) and bool(record_references(v, ctx))
                assert counts[idx] == (1 if has_ref else 0), (rec.id, pid)
                idx += 1
            for rid, r in rec.results.items():
                has_ref = bool(r.references or r.sources) and bool(record_references(r, ctx))
                assert counts[idx] == (1 if has_ref else 0), (rec.id, rid)
                idx += 1
        refs = record_references(rec, ctx)
        if not refs:
            assert items is None, rec.id
            continue
        assert items is not None and len(items) == len(refs), rec.id
        for item, r in zip(items, refs):
            assert r.locator in item, (rec.id, item)
            if r.source == "steen-seebach-2e":
                assert item.startswith("Steen and Seebach, Counterexamples in Topology, 2nd ed. (1978), "), item
        checked += 1
    if family_spaces:
        fam_groups: dict[str, list] = {}
        for rec in family_spaces:
            fam_groups.setdefault(rec.family, []).append(rec)
        fam_jobs = [
            (
                str(built.out / "families" / f"{fid}.html"),
                [
                    (
                        rec.id,
                        [f'<section class="cell-detail" id="m-{rec.id}-p-{pid}"' for pid in rec.values]
                        + [f'<section class="result-detail" id="m-{rec.id}-r-{rid}"' for rid in rec.results],
                    )
                    for rec in recs
                ],
            )
            for fid, recs in fam_groups.items()
        ]
        for recs, fam_res in zip(fam_groups.values(), _query.site_family_references_inspect(fam_jobs), strict=True):
            for rec, (items, counts) in zip(recs, fam_res, strict=True):
                idx = 0
                for pid, v in rec.values.items():
                    assert counts[idx] == (1 if record_references(v, ctx) else 0), (rec.id, pid)
                    idx += 1
                for rid, r in rec.results.items():
                    assert counts[idx] == (1 if record_references(r, ctx) else 0), (rec.id, rid)
                    idx += 1
                refs = record_references(rec, ctx)
                if not refs:
                    assert items is None, rec.id
                    continue
                assert items is not None and len(items) == len(refs), rec.id
                for item, r in zip(items, refs):
                    assert r.locator in item, (rec.id, item)
                    if r.source == "steen-seebach-2e":
                        assert item.startswith("Steen and Seebach, Counterexamples in Topology, 2nd ed. (1978), "), item
                checked += 1
    assert checked > 10
    assert sorted(spaces_seen) == sorted(content.spaces)  # every space's values and results were checked


#: pages where Lean and the sources may be discussed: About, Bibliography, Errata, the Lean library,
#: and the open-problems challenge desk (which explicitly displays Lean statements and CLI commands)
_EXEMPT = ("about.html", "bibliography.html", "errata.html")


def _is_query_tool_page(rel: Path) -> bool:
    """True for the interactive query tool and its handbook pages, which render query-language
    syntax examples in ``<code>`` elements (still scanned below for Lean identifiers)."""
    return rel.as_posix() in ("find.html", "query.html") or (
        bool(rel.parts) and rel.parts[0] == "query-guide"
    )


def _is_open_problems_desk_page(rel: Path) -> bool:
    """True for the formalized open-problems desk pages (index, leaderboard, resolved log, FAQ,
    domains, and TBE-OP-* problem pages), while leaving curated ``content/problems/*.md`` pages checked."""
    if rel.parts[0] != "problems":
        return False
    if len(rel.parts) >= 3 and rel.parts[1] in ("domain", "resolved"):
        return True
    name = rel.name
    return name in ("index.html", "leaderboard.html", "bounds.html", "faq.html") or name.startswith("tbe-op-")

def _reader_text(html: str) -> str:
    """The visible text of a page's main content, without its References section."""
    main = html.split('<main id="main" tabindex="-1">', 1)[1].split("</main>", 1)[0]
    main = re.sub(r"<script.*?</script>|<noscript>.*?</noscript>", "", main, flags=re.S)
    main = re.sub(r'<section class="references".*?</section>|<div class="proof-refs">.*?</div>', "", main, flags=re.S)
    return html_lib.unescape(re.sub(r"<[^>]+>", " ", main))


_IDENT_TRIGGER = re.compile(r"[a-z][A-Z]|[A-Z][0-9]")


@pytest.mark.integration
def test_no_lean_identifiers_on_reader_pages(built, content, _parallel_site_checks):
    """Reader-facing pages name no Lean declaration and show no code: the site links each item to
    its Lean instead."""
    _assert_parallel_check(
        _parallel_site_checks,
        "no_lean_identifiers",
        lambda: _check_no_lean_identifiers(built, content),
    )


def _prepare_no_lean_identifiers(built, content):
    """Build the filtered identifier set (pre-compiled into Rust ReaderNames when available) and
    size-sorted reader-page list once before forking."""
    site = built.site
    lean_names = site.lean_decl.non_tbe_names() if hasattr(site.lean_decl, "non_tbe_names") else site.lean_decl
    names = set(lean_names) | set(site.mathlib_decls)
    names |= {p.lean for p in content.properties.values() if p.lean}
    names |= {o.lean for o in content.operators.values() if o.lean}
    names |= {sp.lean["type"] for sp in content.spaces.values() if sp.lean}
    # identifiers, not English words ("Countable", "Finite"): qualified or camel-case names.
    # Anything starting with "TopologyByExample." is already flagged by the namespace rule.
    sorted_names = sorted(
        n for n in names if not n.startswith("TopologyByExample.") and ("." in n or _IDENT_TRIGGER.search(n))
    )
    reader_names_cls = getattr(_query, "ReaderNames", None)
    prepared = reader_names_cls(sorted_names) if reader_names_cls is not None else sorted_names
    out_str = str(built.out)
    pages = [rel for rel in site.scans
             if not (rel.startswith("lean/") or rel.rsplit("/", 1)[-1] in _EXEMPT
                     or _is_open_problems_desk_page(Path(rel)))]
    pages.sort(key=lambda rel: os.path.getsize(f"{out_str}/{rel}"), reverse=True)
    return prepared, pages


def _check_no_lean_identifiers_chunk(built, pages: list[str], prepared, *, threads: int = 0):
    out_str = str(built.out)
    paths = [f"{out_str}/{rel}" for rel in pages]
    if hasattr(prepared, "findings_of_files"):
        found = prepared.findings_of_files(paths, threads)
    else:
        found = _query.reader_page_findings(paths, prepared, threads)
    for rel, hit in zip(pages, found):
        assert hit is not None, rel
        code, rule, words = hit
        assert not code or _is_query_tool_page(Path(rel)), rel
        assert rule is None, (rel, rule)
        assert not words, (rel, words)
    assert len(pages) > 10


def _check_no_lean_identifiers(built, content, *, chunk: tuple[int, int] | None = None, threads: int = 0):
    prepared, pages = _prepare_no_lean_identifiers(built, content)
    if chunk is not None:
        idx, total = chunk
        pages = pages[idx::total]
    _check_no_lean_identifiers_chunk(built, pages, prepared, threads=threads)
    if chunk is None:
        assert len(pages) > 50


@pytest.mark.integration
def test_attribution_and_authorship(built):
    about = (built.out / "about.html").read_text(encoding="utf-8")
    assert "primarily AI-authored" in about
    assert "CC BY 4.0" in about and "π-Base" in about
    assert "does not endorse" in about
    # π-Base is credited near the top of the About page, with counts computed from the content,
    # and on the front page, both linking to its site
    credit = about.split('id="pi-base-credit"', 1)[1].split('id="method"', 1)[0]
    pb = built.site.pibase_counts
    assert f"{pb['rows_pibase']} of the {pb['rows']} rows" in credit
    assert 'href="https://topology.pi-base.org"' in credit
    index = (built.out / "index.html").read_text(encoding="utf-8")
    hero = re.search(r'<section class="hero".*?</section>', index, re.S).group(0)
    assert 'href="https://topology.pi-base.org/theorems"' in hero and "about.html#pi-base-credit" in hero


@pytest.mark.integration
def test_errata_page(built):
    html = (built.out / "errata.html").read_text(encoding="utf-8")
    entries = set(re.findall(r'<section class="erratum" id="e-([a-z0-9-]+?)-(%s)"' % "|".join(
        map(re.escape, built.site.c.properties)), html))
    flagged = {(x.space, x.property) for x in built.site.cells if x.flags}
    assert entries == flagged
    assert 'href="errata.html"' in (built.out / "index.html").read_text(encoding="utf-8")


@pytest.mark.integration
def test_holding_directory_is_not_presented(built):
    """Lean files in the holding directory (work for a later study) are not part of the library's pages."""
    assert not any(p.startswith("lean/Wip/") for p in built.site.scans)
    assert not any(m.name.startswith("TopologyByExample.Wip.") for m in built.site.lean_modules)
    assert "Wip" not in (built.out / "lean/index.html").read_text(encoding="utf-8")


@pytest.mark.integration
def test_grid_data_and_browser_deduction(built, _parallel_site_checks):
    """The grid's data file covers every property and space, and the in-browser deduction and
    suggestions work on it."""
    _assert_parallel_check(_parallel_site_checks, "grid_data", lambda: _check_grid_data(built))


def _check_grid_data(built):
    gdata_path = built.out / "static" / "grid-data.js"
    gdata = json.loads(gdata_path.read_text(encoding="utf-8")[len("window.TBX_GRID = "):-2])
    assert len(gdata["props"]) == len(built.site.grid_all_properties)
    assert sum(1 for p in gdata["props"] if p["m"] == 1) == len(built.site.property_order)
    assert len(gdata["spaces"]) == len(built.site.space_order)
    from topology_by_example.site.jscheck import grid_determined_and_suggestions_in_node, node
    if node():
        prop_idx = {p["i"]: i for i, p in enumerate(gdata["props"])}
        det, sugs_all = grid_determined_and_suggestions_in_node(
            None,
            [
                [[prop_idx["compact"], True], [prop_idx["t2"], True]],
                [[prop_idx["t2"], False]],
            ],
            [{
                "state": {
                    "items": gdata["defaults"]["starter"],
                    "cols": gdata["defaults"]["cols"],
                    "pins": [[prop_idx["compact"], True], [prop_idx["t2"], True]],
                },
                "limit": 5,
            }],
            data_js_path=gdata_path,
        )
        assert det[0]["contradiction"] is False
        assert det[0]["values"][str(prop_idx["normal"])] == 1
        assert det[0]["values"][str(prop_idx["regular"])] == 1
        assert str(prop_idx["connected"]) not in det[0]["values"]
        assert det[1]["contradiction"] is False
        assert det[1]["values"][str(prop_idx["metrizable"])] == 0
        sugs = sugs_all[0]
        assert 3 <= len(sugs) <= 5
        excluded = set(gdata["defaults"]["starter"]) | {int(k) for k in det[0]["values"]}
        assert all(s["idx"] not in excluded and s["reason"] for s in sugs)


@pytest.mark.integration
def test_bibliography_states_each_year_once(built, _parallel_site_checks):
    """Each entry of the Bibliography page gives its year once (URLs/DOIs aside), and the sidebar links to it."""
    _assert_parallel_check(_parallel_site_checks, "bibliography", lambda: _check_bibliography(built))


def _check_bibliography(built):
    bib_html = (built.out / "bibliography.html").read_text(encoding="utf-8")
    entries = re.findall(r'<li id="bib-([^"]+)"[^>]*>.*?<p class="bib-citation">(.*?)</p>', bib_html, re.S)
    assert len(entries) == len(built.site.src.bibliography)
    years = {e["id"]: str(e["year"]) for e in built.site.src.bibliography if e.get("year")}
    for bid, text in entries:
        # Strip trailing ISBN / DOI / URL segments before checking year formatting
        plain = html_lib.unescape(re.sub(r"<[^>]+>", "", text))
        head = re.split(r"\.\s+(?:ISBN |DOI |https?://|[a-z0-9.-]+\.[a-z]{2,}/)", plain, maxsplit=1)[0] + "."
        if bid in years:
            assert f", {years[bid]}." in head, (bid, head)
    # Sidebar links to bibliography.html and backlinks are rendered
    index_html = (built.out / "index.html").read_text(encoding="utf-8")
    nav = re.search(r'<nav id="site-nav".*?</nav>', index_html, re.S).group(0)
    assert 'href="bibliography.html"' in nav
    assert "Used in" in bib_html


@pytest.mark.integration
def test_front_page_and_navigation(built, content, _parallel_site_checks):
    """The real front page has a short selection from content/home.md, with counts in the sidebar and study links in the monographs section."""
    _assert_parallel_check(_parallel_site_checks, "front_page_nav", lambda: _check_front_page_nav(built, content))


def _check_front_page_nav(built, content):
    html = (built.out / "index.html").read_text(encoding="utf-8")
    assert built.exclusions.featured == []
    feat = re.search(r'<ul class="featured-list">(.*?)</ul>', html, re.S).group(1)
    assert 'href="monographs/' not in feat
    assert 'href="find.html"' in html and 'href="implications/index.html"' in html
    nav = re.search(r'<nav id="site-nav".*?</nav>', html, re.S).group(0)
    for label, records in (("Spaces", content.spaces), ("Properties", content.properties),
                           ("Theorems", content.theorems)):
        assert f'{label} <span class="nav-count">{len(records)}</span>' in nav
    assert 'class="nav-sub"' not in nav
    monos = (built.out / "monographs/index.html").read_text(encoding="utf-8")
    mono_nav = re.search(r'<nav id="site-nav".*?</nav>', monos, re.S).group(0)
    for sid in built.site.front_studies:
        assert f'href="../{built.site.page_path("slice", sid)}"' in mono_nav
    assert 'href="lean/index.html"' in nav
    # the search index names every listed space
    text = (built.out / "static" / "search-index.js").read_text(encoding="utf-8")
    index = json.loads(text[len("window.TBX_SEARCH = "):-2])
    assert {x["h"] for x in index if x["k"].startswith("Space")} == {built.site.href("space", s) for s in built.site.c.spaces}
    assert {x["h"] for x in index if x["k"] == "Family of spaces"} == {f"families/{f}.html" for f in built.site.c.families}


@pytest.mark.integration
def test_lean_pages_link_to_original_terms(built, _parallel_site_checks):
    _assert_parallel_check(_parallel_site_checks, "lean_terms", lambda: _check_lean_terms(built))


def _check_lean_terms(built, *, threads: int = 0):
    site = built.site
    assert not any(m.name.startswith("TopologyByExample.Generated.") for m in site.lean_modules)
    out_str = str(built.out)
    check_items: list[tuple[str, list[str]]] = []
    pages: list[str] = []
    for page, terms in site.terms.items():
        ids = site.scans[page].ids
        assert all(anchor in ids for anchor in terms)
        pages.append(page)
        check_items.append((f"{out_str}/{page}", [term for _, term in terms.values()]))
    native_check = getattr(_query, "check_pages_contain_terms", None)
    if native_check is not None:
        misses = native_check(check_items, threads)
        for idx, missing in misses:
            raw = (built.out / pages[idx]).read_text(encoding="utf-8")
            still = [term for term in missing if html_lib.escape(term) not in raw]
            if still:
                unescaped = html_lib.unescape(raw)
                assert all(term in unescaped for term in still)
    else:
        for page, (_, term_list) in zip(pages, check_items):
            raw = (built.out / page).read_text(encoding="utf-8")
            missing = [term for term in term_list if term not in raw and html_lib.escape(term) not in raw]
            if missing:
                unescaped = html_lib.unescape(raw)
                assert all(term in unescaped for term in missing)


@pytest.mark.integration
def test_catalogue_answer_paths_have_live_lean_proofs(built):
    site = built.site
    assert site.answer_proofs
    for key in (True, False):
        seed = max((s for s in site.answer_paths if s.startswith('~') != key),
                   key=lambda s: len(site.answer_paths[s]))
        entry = site.catalogue.by_id[seed.lstrip('~')]
        html = (built.out / entry.page_path).read_text()
        assert f'If the answer is {"yes" if key else "no"}' in html
        for answer, path in site.answer_paths[seed].items():
            target = site.catalogue.by_id[answer.lstrip('~')]
            assert target.page_path in html
            assert not target.is_solved and target != entry
            for edge in zip(path, path[1:]):
                module, decl = site.lean_decl[site.answer_proofs[edge]]
                assert module.page + '#' + site_build.fragment(decl.anchor) in html


@pytest.mark.integration
def test_cardinal_functions(built, _parallel_site_checks):
    """Members have their own anchors and exact sizes use the underlying type."""
    _assert_parallel_check(_parallel_site_checks, "cardinal_functions", lambda: _check_cardinal_functions(built))


def _check_cardinal_functions(built):
    site = built.site
    t = site.cardinals
    assert len(t.functions) == 15
    assert set(t.profiles) == set(site.c.spaces)
    for sid in ("sierpinski-space", "real-line", "finite-discrete", "sorgenfrey-line"):
        html = space_html(built, sid)
        for key in t.functions:
            assert html.count(f'id="cardinal-{key}"') == 1
    assert t.profiles["sierpinski-space"].values["size"].exact == "2"
    assert "Undefined outside T₁" in space_html(built, "sierpinski-space")
    assert ("finite-discrete", "size") in t.witness
    line = t.profiles["sorgenfrey-line"]
    assert line.values["networkWeight"].exact == line.values["weight"].exact == "c"
    assert line.values["density"].exact == line.values["piWeight"].exact == "aleph0"
    assert line.order.compare("density", "weight") == "<"
    grid = (built.out / "cardinals" / "index.html").read_text()
    assert grid.count("data-order=") == len(t.profiles) + len(t.unfloored)
    assert set(t.unfloored) == t.finite
    assert len(t.unfloored) >= 26
    assert t.unfloored["empty-space"].values == dict.fromkeys(t.functions, 0)
    assert t.unfloored["sierpinski-space"].values["pseudocharacter"] is None
    assert t.unfloored["finite-discrete"].values["pseudocharacter"] == 1
    assert t.unfloored["disc-face-space"].parameters == (84, 84, 27, 15, 42, 15)
    assert t.unfloored["rigid-six-point-order"].parameters == (6, 6, 3, 3, 3, 3)
    assert t.unfloored["finite-presentation-22851dff"].parameters == (93, 93, 6, 42, 45, 42)
    assert t.unfloored["nonzero-sign-triples"].parameters == (26, 26, 8, 6, 12, 6)
    assert t.unfloored["antipodal-sign-triples"].parameters == (13, 13, 4, 3, 6, 3)
    assert t.unfloored["two-pole-antipodal-sign-triples"].parameters == (15, 15, 4, 2, 6, 2)
    assert t.unfloored["two-pole-three-point-discrete"].parameters == (5, 5, 3, 2, 3, 2)
    assert t.unfloored["sign-triple-symmetry-quotient"].parameters == (2197, 2197, 64, 27, 648, 27)
    assert t.unfloored["marked-higman-order"].parameters == (13202, 161, 17, 32, 72, 0)
    assert t.unfloored["pointed-higman-order"].parameters == (233289, 483, 322, 32, 322, 1)
    assert t.unfloored["odd-higman-order"].parameters == (234255, 483, 322, 32, 322, 0)
    for sid, raw in t.unfloored.items():
        assert set(raw.values) == set(t.functions)
        assert len(raw.comparisons()) == len(t.functions) ** 2
        assert 'href="../cardinals/index.html#finite-comparison"' in space_html(built, sid)
        if site.lean_modules:
            assert f'title="{raw.theorem}"' in space_html(built, sid)
    for k in t.functions:
        assert (built.out / "cardinals" / f"{k}.html").is_file()


@pytest.mark.integration
def test_classic_six(built):
    from topology_by_example.classic_six import NS, WITNESSES

    grid = (built.out / "cardinals" / "index.html").read_text()
    assert 'href="../cardinals/classic-six.html"' in grid
    html = (built.out / "cardinals" / "classic-six.html").read_text()
    assert re.findall(r'<tr id="rank-([0-7]{8})"', html) == [
        r.rank for r in built.site.cardinals.ledger.rows]
    assert html.count('href="../problems/tbe-op-11191.html"') == 2
    assert html.count('href="../problems/tbe-op-11192.html"') == 33
    assert "No witness recorded" not in html
    if built.site.lean_modules:
        for w in WITNESSES.values():
            assert f'title="{NS}{w.theorem}"' in html
        for theorem in ("Coverage.gch_classification", "Coverage.two_gaps_lower", "Coverage.below_iff",
                        "Coverage.plateau_lower", "Coverage.smallDegree_of_arithmetic",
                        "Coverage.one_step_classification", "Coverage.oneStepConsistentWithZFC",
                        "Coverage.full_classification", "Coverage.spectrum_exact", "Coverage.exactSpectrum",
                        "Coverage.obstructionSplit", "Coverage.spectrumGap", "Coverage.spectrum_complete"):
            assert f'title="{NS}{theorem}"' in html


@pytest.mark.integration
def test_cardinal_bridges_close_in_both_directions(built, _parallel_site_checks):
    """Every binary consequence in the published profiles reaches the space grid."""
    _assert_parallel_check(_parallel_site_checks, "cardinal_bridges", lambda: _check_cardinal_bridges(built))


def _check_cardinal_bridges(built):
    from topology_by_example.cardinals import BRIDGES, premises

    site = built.site
    for sid, profile in site.cardinals.profiles.items():
        literals = premises(site.c, sid)
        for pid, bridge in BRIDGES.items():
            if bridge.domain and bridge.domain not in literals:
                continue
            value = profile.order.binary(pid)
            if value is not None:
                assert (pid if value else "~" + pid) in literals, (sid, pid, value)


@pytest.mark.integration
def test_cardinal_examples_and_finite_realisation(built, _parallel_site_checks):
    _assert_parallel_check(_parallel_site_checks, "cardinal_examples", lambda: _check_cardinal_examples(built))


def _check_cardinal_examples(built):
    tables = built.site.cardinals
    assert len(tables.keys) == len(set(tables.keys))
    for key in ("uniformWeight", "logPower", "dominatingOne", "dominatingReal", "powerOne"):
        assert key in tables.keys
    # New families may begin with only partial information.
    assert sum(all(v.exact or v.domain == "Undefined outside T₁" for v in p.values.values())
               for sid, p in tables.profiles.items() if built.site.c.spaces[sid].family) >= 51
    for sid, key, expected in (
        ("appert-space", "character", "densityZeroCof"),
        ("ordinal-fan", "weight", "ordinalFanCof"),
        ("novak-space", "tightness", "c"),
        ("novak-space-square", "weight", "c"),
        ("tight-novak", "spread", "power"),
        ("double-tight-novak", "lindelofDegree", "power"),
        ("line-power-set-many-origins", "extent", "power"),
        ("line-uncountably-many-origins", "lindelofDegree", "c"),
        ("arens-fort-space", "character", "dominating"),
        ("cocountable-reals", "networkWeight", "sepCountable"),
        ("continuum-sequential-fan", "character", "dominatingReal"),
        ("cantor-cube-two-to-c", "density", "logPower"),
        ("uniform-ultrafilter-doubled-cantor", "weight", "uniformWeight"),
    ):
        assert tables.profiles[sid].values[key].exact == expected
    assert ("line-power-set-many-origins", "extent") in tables.witness
    remainder = tables.profiles["stone-cech-remainder"].values["piCharacter"]
    assert (remainder.lower.term, remainder.upper.term) == ("cofContinuum", "c")
    grid = (built.out / "cardinals" / "index.html").read_text()
    assert 'id="finite-test"' in grid and "first occur at 47 points" in grid
    assert 'id="symbols"' in grid and "sepω(𝔠)" in grid


@pytest.mark.integration
def test_cardinal_questions_and_bounds(built, _parallel_site_checks):
    _assert_parallel_check(_parallel_site_checks, "cardinal_questions", lambda: _check_cardinal_questions(built))


def _check_cardinal_questions(built):
    tables = built.site.cardinals
    fan = tables.profiles["countable-power-real-cofinite-fan"].values["tightness"]
    assert (fan.lower.term, fan.upper.term) == ("boundingStar", "c")
    assert fan.exact is None
    for sid in ("tight-novak", "double-tight-novak"):
        w = tables.profiles[sid].values["weight"]
        assert (w.lower.term, w.upper.term) == ("power", "doublePower")
        assert tables.profiles[sid].order.binary("weight-at-most-c") is False
    for sid, questions in tables.questions.items():
        html = space_html(built, sid)
        for pid, _ in questions:
            assert f'problems/{pid.lower()}.html"' in html, (sid, pid)
    assert len({pid for qs in tables.questions.values() for pid, _ in qs}) >= 7


@pytest.mark.integration
def test_cardinal_monograph(built):
    book = built.site.monograph_by_id["04-cardinal-functions"]
    assert (book.volume, book.status) == (4, "series")
    assert ("chapter", "Inequalities in ZFC") in built.site.monograph_outline(book)
    for path in ("cardinals/index.html", "cardinals/classic-six.html", "monographs/cardinal-invariants.html"):
        assert f'href="../{book.page_href}"' in (built.out / path).read_text(encoding="utf-8")
    html = (built.out / book.page_href).read_text(encoding="utf-8")
    assert 'href="../cardinals/classic-six.html"' in html
    assert 'href="../cardinals/index.html"' in html


@pytest.mark.integration
def test_glossary_page_and_concepts(built, content):
    """The unified glossary covers concepts, properties, spaces, families, constructions, cardinal
    functions and axioms, and spaces such as nat-top-scott link to standalone concept definitions."""
    assert len(content.glossary) >= 40
    index_html = (built.out / "glossary" / "index.html").read_text(encoding="utf-8")
    assert 'id="glossary-browser"' in index_html
    assert 'src="../static/glossary-index.js"' in index_html

    js_text = (built.out / "static" / "glossary-index.js").read_text(encoding="utf-8")
    assert js_text.startswith("window.TBX_GLOSSARY = ") and js_text.endswith(";\n")
    payload = json.loads(js_text[len("window.TBX_GLOSSARY = "):-2])
    kinds = {e["k"] for e in payload["entries"]}
    assert kinds == {"concept", "property", "space", "family", "construction", "cardinal", "axiom"}
    assert sum(1 for e in payload["entries"] if e["k"] == "concept") == len(content.glossary)

    nat_scott = (built.out / "spaces" / "nat-top-scott.html").read_text(encoding="utf-8")
    assert 'href="../glossary/scott-topology.html"' in nat_scott
    assert 'href="../glossary/dcpo.html"' in nat_scott

    scott_page = (built.out / "glossary" / "scott-topology.html").read_text(encoding="utf-8")
    assert "Where it is used" in scott_page
    assert 'href="../spaces/nat-top-scott.html"' in scott_page


def test_cell_markup_matches_python_builders(built, _parallel_site_checks):
    """The native cell table's markup is what the Python builders of ``views.py`` make, on a
    sample of the real spaces (members of families and constructed spaces among them), of the
    properties and of the theorems. It reads the builder's own site, and runs last: making the
    reference records links in the site's exclusions."""
    from topology_by_example.site import views

    if not views.NATIVE_CELLS:
        pytest.skip("the extension has no cell table")
    if _parallel_site_checks is not None and "cell_markup" in _parallel_site_checks:
        err = _parallel_site_checks["cell_markup"]
        if err:
            raise AssertionError(err)
        return
    from test_native_site import _assert_cell_markup_matches

    spaces, props, thms = _cell_markup_inputs(built)
    assert _assert_cell_markup_matches(built.site, spaces, props, thms) > 300


# The tests of the built pages alone (``conftest.SITE_PAGES_GROUP``: see ``site_pages``).

@pytest.mark.integration
def test_native_scan_matches_html_parser(site_pages):
    """The Rust scanner the build checks its pages with gives the same scan as ``html.parser``
    (its reference) on the real pages, without handing any back (a sample of real pages)."""
    key = (str(site_pages.out), "native_scan")
    if key in _UNIFIED_SITE_RESULTS:
        err = _UNIFIED_SITE_RESULTS[key]
        if err:
            raise AssertionError(err)
        return
    from topology_by_example.site import check

    sample = _native_scan_sample(site_pages.out)

    def _check_scan(path: str) -> None:
        text = Path(path).read_text(encoding="utf-8")
        page = check._native_parse(text, True)
        assert page is not None, path
        assert check.PageScan.of(page) == check.PageScan.of(check._parse(text, check._PageAndResources)), path

    _fork_verify(sample, _check_scan)


@pytest.mark.integration
def test_links_resolve(site_pages):
    # The builder checked every page of this output (it fails on any problem).
    assert site_pages.checked_pages == sum(1 for _ in site_pages.out.rglob("*.html")) > 1000


@pytest.mark.integration
def test_self_contained(site_pages):
    """Viewing the real site loads nothing from another host (MathJax and its font are vendored).
    (The scan, ``external_resources`` of the output, is made with the builder's link check.)"""
    assert site_pages.external_resources == ()
