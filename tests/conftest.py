import gc
import os
import shutil
import subprocess
import sys
import warnings
from pathlib import Path

import pytest

# Tests that passed with the same inputs before are not run again (see result_cache.py).
from result_cache import pytest_addoption, pytest_configure, pytest_configure_node  # noqa: F401

FIXTURES = Path(__file__).parent / "fixtures"

# A real-site build renders its pages in TBX_SITE_JOBS processes (site/parallel.py) and computes
# independent parts of its model in forked processes. A pytest-xdist worker has other threads, so
# by default a build in it would do neither by fork: it would start rendering processes with
# ``spawn``, each unpickling the site for itself (about 9 s and 1.4 GB each, measured 2026-12-19),
# and compute the model in order. TBX_SITE_FORK=1 has it fork all the same
# (``parallel.start_method`` says why that is sound), and two rendering processes beside the
# worker's own rendering are what pays while the other workers use the other cores: the cold
# suite took 105 s with one process, 94 s with two or with three (and about 1.2 GB more for each,
# as reference counts un-share the pages).
if os.environ.get("PYTEST_XDIST_WORKER"):
    os.environ.setdefault("TBX_SITE_FORK", "1")
    if os.environ["TBX_SITE_FORK"] == "1":
        os.environ.setdefault("TBX_SITE_JOBS", "2")
    else:
        os.environ.setdefault("TBX_SITE_JOBS", "1")


# The cyclic collector. A process of the suite keeps millions of live objects (the real content
# and its rows, the site's model), and with the interpreter's thresholds (2000, 10, 10) it
# collects every 2000 allocations of a container, each time walking part of them: 1700
# collections and 4.7 s of 23 s for tests/test_content_data.py, test_monograph_data.py,
# test_content.py and test_expand_open_problems.py in one process, against 30 collections and
# 1.5 to 2 s with a young generation of 100000 (the same peak memory; measured 2026-12-20).
# (A build of the site sets its own threshold while it renders and puts this one back.)
# Avoid copying 201 vendored MathJax files into every synthetic test build's output directory;
# test_site_is_self_contained unsets this to exercise the real copy.
os.environ.setdefault("TBX_SITE_SYMLINK_VENDOR", "1")
# On ephemeral CI runners, writing an incremental site cache wastes ~10s pickling state
# that is discarded when the job ends.
if os.environ.get("CI"):
    os.environ.setdefault("TBX_SITE_CACHE", "0")

# In a single-process serial run (such as CI), reference counting frees acyclic garbage
# immediately while disabling cyclic GC avoids multi-second stop-the-world pauses over the
# millions of long-lived objects held by session fixtures. Under xdist, keep cyclic GC with
# a raised threshold so multiple workers stay within runner RAM.
if os.environ.get("PYTEST_XDIST_WORKER"):
    gc.set_threshold(100_000, 20, 100)
else:
    gc.disable()


def pytest_sessionfinish(session, exitstatus):
    """After a run that passed with ``TBX_SITE_CACHE=0``: remove the real sites it built in its
    temporary directory, in a process that is not waited for.

    pytest keeps the temporary directories of the last three runs and removes the one before
    them as a run finishes. A real site is 25000 files and 2 GB, which pytest took 10 s to
    remove (measured 2026-12-20, against 2.6 s for ``rm -rf``): every such run ended by
    waiting for the sites of the run three before it. (A run that failed keeps its sites.)"""
    if hasattr(session.config, "workerinput") or exitstatus != 0 or os.environ.get("TBX_SITE_CACHE", "1") != "0":
        return
    base = getattr(getattr(session.config, "_tmp_path_factory", None), "_basetemp", None)
    if base is None or not Path(base).is_dir():
        return
    sites = [d for pattern in ("site-*", "popen-*/site-*") for d in Path(base).glob(pattern) if d.is_dir()]
    if not sites:
        return
    # Atomically rename real-site directories out of pytest's basetemp before launching the
    # background `rm -rf` so pytest's own `_pytest.tmpdir.pytest_sessionfinish` (which runs
    # `rmtree(basetemp)` synchronously under `tmp_path_retention_policy = "failed"`) does not
    # race with `rm -rf` to unlink 32,000+ HTML files in pure Python.
    # (pytest does not know these names, so what an earlier run could not remove, its `rm` having
    # been killed, goes as well. Two runs may remove the same directory at once.)
    parent = Path(base).parent
    targets = [str(d) for d in parent.glob(".tbx-rm-*")]
    pid = os.getpid()
    for idx, site_dir in enumerate(sites):
        moved = parent / f".tbx-rm-{pid}-{idx}-{site_dir.name}"
        try:
            os.rename(site_dir, moved)
            targets.append(str(moved))
        except OSError:
            targets.append(str(site_dir))
    remove = (["rm", "-rf", "--"] if shutil.which("rm")
              else [sys.executable, "-c", "import shutil, sys\nfor d in sys.argv[1:]: shutil.rmtree(d, True)"])
    try:
        subprocess.Popen(remove + targets, stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL,
                         stderr=subprocess.DEVNULL, start_new_session=True)
    except OSError:
        pass  # (a later run removes them)


@pytest.fixture(scope="session")
def real_site_dir(tmp_path_factory):
    """Where a test builds the real site, as ``directory(name)``.

    The directory is kept between runs (under ``work/test-site/``), so that a build whose inputs
    have not changed since the last run is not made again (``build_site(..., incremental=True)``;
    its cache is keyed by the content of everything the build reads). ``TBX_SITE_CACHE=0`` builds
    in a temporary directory instead."""
    if os.environ.get("TBX_SITE_CACHE", "1") == "0":
        return lambda name: tmp_path_factory.mktemp(f"site-{name}") / "site"
    root = Path(__file__).resolve().parents[1] / "work" / "test-site"

    def directory(name: str) -> Path:
        (root / name).mkdir(parents=True, exist_ok=True)
        return root / name / "site"

    return directory


@pytest.fixture(scope="session")
def real_content():
    """The real ``content/``, loaded once for the tests of a process that only read it: what one
    of them derives from it (the rows of the spaces, the values of the recipes) is kept on the
    content and not derived again by the next. ``tests/test_content_data.py`` and
    ``tests/test_sparse_study_data.py`` are sent to one worker for it (``_group``); the other
    files that use it share it when they happen to run in the same worker. A test that changes
    the content, or that has to see its rows being derived, loads its own."""
    import gc

    from topology_by_example.content import CONTENT_DIR, load_content

    c = load_content(CONTENT_DIR)
    # Keep the ~500k immutable Content objects out of every Gen-2 GC walk and preserve COW pages
    # across forked test workers for the rest of the session.
    gc.freeze()
    try:
        yield c
    finally:
        gc.unfreeze()


@pytest.fixture(scope="session")
def real_candidate_theory(real_content):
    """``candidate_theory`` of the real content: the same for every study, so made once."""
    from topology_by_example.sparse_studies import candidate_theory

    return candidate_theory(real_content)


@pytest.fixture
def toy(tmp_path) -> Path:
    """A writable copy of the valid synthetic toy source (plus its bibliography)."""
    shutil.copy(FIXTURES / "index.yaml", tmp_path / "index.yaml")
    dest = tmp_path / "toy"
    shutil.copytree(FIXTURES / "toy", dest)
    return dest



# Parallel runs. pyproject's addopts run the suite with pytest-xdist (``-n auto --dist loadgroup``).
# Module-scoped fixtures are built once per worker process, so the scheduler below sends each
# group of tests to a single worker. By default a test's group is its file (as with
# ``--dist loadfile``), so a file's expensive fixtures are built once; the exceptions let
# independent heavy work run on different workers at the same time. (The scheduler computes
# groups from test ids: pytest-xdist's own ``xdist_group`` marks have no effect under pytest 9.2,
# whose node ids xdist 3.8 can no longer suffix.)

#: single slow tests that use no shared fixture of their file, each given a group of its own
_SOLO = {
    "test_remaining.py::test_remaining_on_real_data",
}
#: the tests of ``tests/test_site_data.py`` that read only the pages of the built site (its
#: fixture ``site_pages``): a group of their own, so that another worker than the one holding the
#: site's model can run them once the build is made. That build and the tests of its model are
#: the longest chain of the suite (about 70 s of 77 s, 2026-12-20), and these come off it.
SITE_PAGES_GROUP = "test_site_data.py::pages"
_SITE_PAGES = {
    "test_site_data.py::test_native_scan_matches_html_parser",
    "test_site_data.py::test_links_resolve",
    "test_site_data.py::test_self_contained",
}
#: files that share a group, hence a worker, with another: they read the same session fixture
#: (``real_content``), and the second finds on it what the first derived. (Sending the other
#: files that read ``real_content`` to one worker as well made no measurable difference to the
#: whole suite, 2026-12-20: they are left to the scheduler.)
_WITH = {
    "test_sparse_study_data.py": "test_content_data.py",
    # (these two and the monograph generator each ask for ``gen_finite_t0_compact.plan()``,
    # which a process computes once: about 1.5 s each otherwise)
    "test_gen_finite_t0_compact.py": "test_monograph_data.py",
    "test_gen_finite_t0_catalogue.py": "test_monograph_data.py",
}
#: groups started first, longest first, so that they do not end up queued behind short ones
_HEAVY = (
    "test_site_data.py",
    "test_content_data.py",
    "test_remaining.py::test_remaining_on_real_data",
    "test_monograph_data.py",
)
#: groups that wait for what the first test of another group makes (the build of the site): they
#: are last in the order, so that no worker takes one only to wait while it has other work, and
#: the scheduler moves one to the front when a test of the other group has finished
_AFTER = {SITE_PAGES_GROUP: "test_site_data.py"}


def _group(nodeid: str) -> str:
    """The scheduling group of a test, from its id (``tests/test_x.py::test_y[param]``)."""
    path, _, rest = nodeid.partition("::")
    file = path.rsplit("/", 1)[-1]
    name = rest.split("[", 1)[0]
    local = f"{file}::{name}"
    if local in _SITE_PAGES:
        return SITE_PAGES_GROUP
    return local if local in _SOLO else _WITH.get(file, file)


def pytest_collection_modifyitems(config, items):
    """In an xdist worker, put the heavy groups first and the waiting ones last."""
    if hasattr(config, "workerinput"):  # every worker collects, and orders, the same items
        rank = {g: i for i, g in enumerate(_HEAVY)} | {g: len(_HEAVY) + 1 for g in _AFTER}
        items.sort(key=lambda item: rank.get(_group(item.nodeid), len(_HEAVY)))


@pytest.hookimpl(tryfirst=True, optionalhook=True)
def pytest_xdist_make_scheduler(config, log):
    """With ``--dist loadgroup``: schedule by :func:`_group`, in collection order.

    (A hook of pytest-xdist, called only when it is loaded. It overrides the private
    ``LoadScopeScheduling._split_scope``; if a later xdist lacks it, stock scheduling is used, with
    a warning.)
    """
    if config.getvalue("dist") != "loadgroup":
        return None
    from xdist.scheduler import LoadScopeScheduling

    if not hasattr(LoadScopeScheduling, "_split_scope"):
        message = ("tests/conftest.py: pytest-xdist has no LoadScopeScheduling._split_scope; "
                   "using its stock --dist loadgroup scheduling")
        warnings.warn(message, stacklevel=1)
        if reporter := config.pluginmanager.get_plugin("terminalreporter"):
            reporter.write_line(f"WARNING: {message}", yellow=True)
        return None

    class GroupScheduling(LoadScopeScheduling):
        def _split_scope(self, nodeid: str) -> str:
            return _group(nodeid)

        def mark_test_complete(self, node, item_index, duration=0):
            done = _group(self.registered_collections[node][item_index])
            for group, first in _AFTER.items():
                if first == done and group in self.workqueue:
                    self.workqueue.move_to_end(group, last=False)  # the next a worker takes
            super().mark_test_complete(node, item_index, duration)

    config.option.loadscopereorder = False  # keep the order: the heavy groups first, the waiting ones last
    return GroupScheduling(config, log)
