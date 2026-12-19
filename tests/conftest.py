import os
import shutil
import warnings
from pathlib import Path

import pytest

# Tests that passed with the same inputs before are not run again (see result_cache.py).
from result_cache import pytest_addoption, pytest_configure, pytest_configure_node  # noqa: F401

FIXTURES = Path(__file__).parent / "fixtures"

# A real-site build renders its pages in TBX_SITE_JOBS processes (site/parallel.py). A pytest-xdist
# worker has other threads, so it could only start them with ``spawn``: each would unpickle the
# site for itself (about 9 s and 1.4 GB each, measured 2026-12-19; forked ones still take about
# 1.2 GB each as reference counts un-share the pages), while the other test workers already use
# every core. So the test suite renders in one process unless told otherwise; that build writes
# and scans its pages on a thread of the extension (``build.PAGE_SINK``).
if os.environ.get("PYTEST_XDIST_WORKER") and "TBX_SITE_JOBS" not in os.environ:
    os.environ["TBX_SITE_JOBS"] = "1"
# The model's independent parts (validation, the studies, the cardinal tables, the rows under
# each axiom) are another matter: forked processes compute them in a few seconds each while the
# worker computes the rest, which takes ten seconds off the one build every site test waits for
# (``parallel.aside_method`` says why the worker's other threads do not matter to them).
if os.environ.get("PYTEST_XDIST_WORKER"):
    os.environ.setdefault("TBX_SITE_ASIDE", "fork")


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
#: groups started first, longest first, so that they do not end up queued behind short ones
_HEAVY = (
    "test_site_data.py",
    "test_sparse_study_data.py",
    "test_content_data.py",
    "test_remaining.py::test_remaining_on_real_data",
    "test_monograph_data.py",
)


def _group(nodeid: str) -> str:
    """The scheduling group of a test, from its id (``tests/test_x.py::test_y[param]``)."""
    path, _, rest = nodeid.partition("::")
    file = path.rsplit("/", 1)[-1]
    name = rest.split("[", 1)[0]
    local = f"{file}::{name}"
    return local if local in _SOLO else file


def pytest_collection_modifyitems(config, items):
    """In an xdist worker, put the heavy groups first."""
    if hasattr(config, "workerinput"):  # every worker collects, and orders, the same items
        rank = {g: i for i, g in enumerate(_HEAVY)}
        items.sort(key=lambda item: rank.get(_group(item.nodeid), len(rank)))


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

    config.option.loadscopereorder = False  # keep the heavy groups first
    return GroupScheduling(config, log)
