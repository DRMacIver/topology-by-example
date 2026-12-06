import os
import shutil
import warnings
from pathlib import Path

import pytest

FIXTURES = Path(__file__).parent / "fixtures"

# A real-site build renders its pages in TBX_SITE_JOBS processes (site/parallel.py). In a parallel
# run the two real builds already run concurrently on separate xdist workers alongside the rest of
# the suite; on small machines (e.g. 4-core CI runners) nested spawned pools duplicate the full
# Site in memory and risk OOM, so give each build floor(cpus / 3) (at least 1) unless told otherwise.
if os.environ.get("PYTEST_XDIST_WORKER") and "TBX_SITE_JOBS" not in os.environ:
    os.environ["TBX_SITE_JOBS"] = str(max(1, (os.cpu_count() or 1) // 3))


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

#: tests of test_site_data.py that use the drafts build; the rest use the published build
_SITE_DATA_DRAFTS = {
    "test_drafts_build",
    "test_browser_decision_procedure_matches_decide_on_every_real_study_drafts",
}
#: single slow tests that use no shared fixture of their file, each given a group of its own
_SOLO = {
    "test_frontier.py::test_real_data_invariants",
    "test_remaining.py::test_remaining_on_real_data",
    "test_study_interface_check.py::test_real_lean_rejects_new_notation_and_inferred_topology",
}
#: groups started first, longest first, so that they do not end up queued behind short ones
_HEAVY = (
    "site-data-published-build",
    "test_frontier.py::test_real_data_invariants",
    "site-data-drafts-build",
    "test_content_data.py",
    "test_remaining.py::test_remaining_on_real_data",
    "test_study_interface_check.py::test_real_lean_rejects_new_notation_and_inferred_topology",
    "test_sparse_study_data.py",
)


def _group(nodeid: str) -> str:
    """The scheduling group of a test, from its id (``tests/test_x.py::test_y[param]``)."""
    path, _, rest = nodeid.partition("::")
    file = path.rsplit("/", 1)[-1]
    name = rest.split("[", 1)[0]
    if file == "test_site_data.py":
        return "site-data-drafts-build" if name in _SITE_DATA_DRAFTS else "site-data-published-build"
    local = f"{file}::{name}"
    return local if local in _SOLO else file


def pytest_configure(config):
    """Check that every name in the drafts-build list above is still a test (in the main process,
    where an error is reported plainly)."""
    if hasattr(config, "workerinput"):
        return
    source = Path(__file__).with_name("test_site_data.py").read_text(encoding="utf-8")
    if stale := sorted(n for n in _SITE_DATA_DRAFTS if f"def {n}(" not in source):
        raise pytest.UsageError("_SITE_DATA_DRAFTS in tests/conftest.py names no test of "
                                f"test_site_data.py: {', '.join(stale)}")


def pytest_collection_modifyitems(config, items):
    """Check the drafts-build list above; in an xdist worker, put the heavy groups first."""
    for item in items:
        if item.path.name == "test_site_data.py":
            uses_drafts = "drafts_built" in item.fixturenames
            if uses_drafts != (item.name.split("[", 1)[0] in _SITE_DATA_DRAFTS):
                raise pytest.UsageError(f"{item.nodeid}: update _SITE_DATA_DRAFTS in tests/conftest.py "
                                        "(the tests of test_site_data.py that use drafts_built)")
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
