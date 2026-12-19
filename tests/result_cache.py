"""A pytest plugin: do not run again a test that passed with the same inputs.

A test's result is a function of the files it reads. The plugin keys each passed test by a
content digest of those files (``_query.tree_digests``: the same in any checkout with the same
files) and deselects, in later runs, the tests whose digest has not changed. It distinguishes two
sets of inputs:

- *code*: everything in the repository except the data directories below (the package, the
  tools, the tests, the Rust sources and the built extension, the documentation, the project
  files);
- *all*: the code and the data directories (``content/``, ``data/``, ``lean/``, ``notes/``,
  ``monographs/``, ``journal/``, ``staging/``).

A test is keyed by *all* if it is marked ``integration`` or if its module was ever seen reading a
data directory (an audit hook watches the files and directories Python opens while the module is
collected and its tests run) or starting another program (which may read anything); otherwise by
*code*. A module seen reading ``work/`` or ``references/`` (untracked files) is never cached: what
its tests depend on is not known. Only passes are remembered, for at most :data:`MAX_AGE_DAYS`
days.

The cache is local (``work/test-cache/``, never committed) and is not used when ``CI`` is set,
with ``--no-test-cache`` or with ``TBX_TEST_CACHE=0``: continuous integration always runs every
test.
"""

from __future__ import annotations

import hashlib
import json
import os
import sys
import time
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
CACHE_DIR = ROOT / "work" / "test-cache"
STATE_FILE = CACHE_DIR / "results.json"
VERSION = 1
MAX_AGE_DAYS = 7

#: the data directories: a test reading one depends on all of them
DATA_ROOTS = ("content", "data", "lean", "notes", "monographs", "journal", "staging")
#: untracked directories: a test reading one cannot be cached (the caches a test build keeps there
#: aside, which are functions of the tracked inputs)
UNTRACKED_ROOTS = ("work", "references")
_OWN_CACHES = tuple(str(ROOT / "work" / d) + os.sep for d in ("test-cache", "test-site", "site-cache"))
#: directory names never part of the inputs
_EXCLUDED_DIRS = ["__pycache__", ".lake", "target", "node_modules", ".venv", ".git"]

_DATA_PREFIXES = tuple(str(ROOT / d) + os.sep for d in DATA_ROOTS)
_UNTRACKED_PREFIXES = tuple(str(ROOT / d) + os.sep for d in UNTRACKED_ROOTS)
_PROCESS_EVENTS = frozenset({"subprocess.Popen", "os.system", "os.exec", "os.posix_spawn", "os.spawn"})
_PATH_EVENTS = frozenset({"open", "os.scandir", "os.listdir", "glob.glob"})

#: per test file (relative to the repository): what it was seen to touch ("data", "untracked", "process")
_touched: dict[str, set[str]] = {}
_current: list[str | None] = [None]
_hook_installed = [False]


def _audit(event: str, args: tuple) -> None:
    current = _current[0]
    if current is None:
        return
    if event in _PATH_EVENTS:
        path = args[0] if args else None
        if isinstance(path, bytes):
            path = os.fsdecode(path)
        elif not isinstance(path, str):
            if path is None or isinstance(path, int):
                return
            try:
                path = os.fspath(path)
            except TypeError:
                return
            if isinstance(path, bytes):
                path = os.fsdecode(path)
        if not path.startswith(os.sep):
            path = os.path.join(os.getcwd(), path)
        if ".." in path:
            path = os.path.normpath(path)
        if path.startswith(_DATA_PREFIXES):
            _touched.setdefault(current, set()).add("data")
        elif path.startswith(_UNTRACKED_PREFIXES) and not path.startswith(_OWN_CACHES):
            _touched.setdefault(current, set()).add("untracked")
    elif event in _PROCESS_EVENTS:
        _touched.setdefault(current, set()).add("process")


def _file_of(nodeid: str) -> str:
    return nodeid.split("::", 1)[0]


def compute_digests() -> dict[str, str] | None:
    """The digests of the *code* and of *all* the inputs, or None if they cannot be computed."""
    try:
        from topology_by_example import _query

        tree_digests = _query.tree_digests
    except (ImportError, AttributeError):
        return None
    entries = sorted(p for p in ROOT.iterdir() if not p.name.startswith(".") or p.name in (".github", ".python-version"))
    data = [p for p in entries if p.name in DATA_ROOTS]
    code = [p for p in entries if p.name not in DATA_ROOTS and p.name not in UNTRACKED_ROOTS
            and p.name not in ("_site", "node_modules")]
    CACHE_DIR.mkdir(parents=True, exist_ok=True)
    try:
        digests = tree_digests([(str(p), _EXCLUDED_DIRS, []) for p in code + data], str(CACHE_DIR / "stat-cache.tsv"))
    except (OSError, ValueError):
        return None
    h = hashlib.blake2b(digest_size=16)
    h.update(f"{VERSION}\0{sys.version_info[:3]}\0".encode())
    for p, d in zip(code, digests):
        h.update(f"{p.name}\0{d}\n".encode())
    code_digest = h.hexdigest()
    for p, d in zip(data, digests[len(code):]):
        h.update(f"{p.name}\0{d}\n".encode())
    return {"code": code_digest, "all": h.hexdigest()}


def _load_state() -> dict:
    try:
        state = json.loads(STATE_FILE.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return {"version": VERSION, "tests": {}, "modules": {}}
    if state.get("version") != VERSION:
        return {"version": VERSION, "tests": {}, "modules": {}}
    return state


def pytest_addoption(parser) -> None:
    parser.addoption("--no-test-cache", action="store_true", default=False,
                     help="run every selected test, including those that passed with the same inputs before")


def _enabled(config) -> bool:
    return not (config.getoption("--no-test-cache") or os.environ.get("TBX_TEST_CACHE", "1") == "0"
                or os.environ.get("CI") or config.getoption("collectonly", False))


class ResultCache:
    """The plugin proper (registered by :func:`pytest_configure` when the cache is in use)."""

    def __init__(self, config, digests: dict[str, str], state: dict) -> None:
        self.config = config
        self.digests = digests
        self.state = state
        self.is_worker = hasattr(config, "workerinput")
        #: per test: the outcomes of its phases seen so far, and what its reports said
        self.outcomes: dict[str, list[str]] = {}
        self.integration: set[str] = set()
        self.seen_touched: dict[str, set[str]] = {}
        self.cached = 0

    # -- which tests need not run

    def _current(self, nodeid: str, integration: bool) -> bool:
        rec = self.state["tests"].get(nodeid)
        if rec is None or time.time() - rec.get("time", 0) > MAX_AGE_DAYS * 86400:
            return False
        tier = rec["tier"]
        if tier == "code" and (integration or self.state["modules"].get(_file_of(nodeid)) == "all"):
            return False
        return rec["digest"] == self.digests[tier]

    @pytest.hookimpl(trylast=True)
    def pytest_collection_modifyitems(self, config, items) -> None:
        keep, cached = [], []
        for item in items:
            (cached if self._current(item.nodeid, item.get_closest_marker("integration") is not None)
             else keep).append(item)
        if cached:
            items[:] = keep
            config.hook.pytest_deselected(items=cached)
        self.cached = len(cached)

    # -- what each test reads

    @pytest.hookimpl(hookwrapper=True)
    def pytest_make_collect_report(self, collector):
        previous = _current[0]
        if isinstance(collector, pytest.Module):
            _current[0] = _file_of(collector.nodeid)
        try:
            yield
        finally:
            _current[0] = previous

    @pytest.hookimpl(hookwrapper=True)
    def pytest_runtest_protocol(self, item, nextitem):
        _current[0] = _file_of(item.nodeid)
        try:
            yield
        finally:
            _current[0] = None

    @pytest.hookimpl(hookwrapper=True, tryfirst=True)
    def pytest_runtest_makereport(self, item, call):
        touched = ",".join(sorted(_touched.get(_file_of(item.nodeid), ())))
        props = [(k, v) for k, v in item.user_properties if k not in ("tbx_touched", "tbx_integration")]
        props.append(("tbx_touched", touched))
        props.append(("tbx_integration", "1" if item.get_closest_marker("integration") is not None else ""))
        item.user_properties[:] = props
        yield

    # -- recording (in the process that sees every report)

    def pytest_runtest_logreport(self, report) -> None:
        if self.is_worker:
            return
        self.outcomes.setdefault(report.nodeid, []).append(report.outcome)
        for key, value in report.user_properties:
            if key == "tbx_touched" and value:
                self.seen_touched.setdefault(_file_of(report.nodeid), set()).update(value.split(","))
            elif key == "tbx_integration" and value:
                self.integration.add(report.nodeid)

    def pytest_testnodedown(self, node, error) -> None:
        self.cached = max(self.cached, getattr(node, "workeroutput", {}).get("tbx_cached", 0))

    @pytest.hookimpl(trylast=True)
    def pytest_sessionfinish(self, session, exitstatus) -> None:
        if self.is_worker:
            self.config.workeroutput["tbx_cached"] = self.cached
            return
        if exitstatus == pytest.ExitCode.NO_TESTS_COLLECTED and self.cached:
            session.exitstatus = pytest.ExitCode.OK  # every selected test is known to pass
        if not self.outcomes:
            return
        state = _load_state()  # another run may have finished meanwhile
        tests, modules = state["tests"], state["modules"]
        for file, touched in self.seen_touched.items():
            if touched & {"data", "process"} and modules.get(file) != "never":
                modules[file] = "all"
            if "untracked" in touched:
                modules[file] = "never"
        now = time.time()
        for nodeid, outcomes in self.outcomes.items():
            file = _file_of(nodeid)
            if modules.get(file) == "never" or outcomes != ["passed", "passed", "passed"]:
                tests.pop(nodeid, None)
                continue
            tier = "all" if nodeid in self.integration or modules.get(file) == "all" else "code"
            tests[nodeid] = {"tier": tier, "digest": self.digests[tier], "time": now}
        # forget tests whose digests are long out of date (renamed or deleted tests among them)
        for nodeid in [n for n, rec in tests.items() if now - rec.get("time", 0) > 4 * MAX_AGE_DAYS * 86400]:
            del tests[nodeid]
        CACHE_DIR.mkdir(parents=True, exist_ok=True)
        tmp = STATE_FILE.with_suffix(f".tmp{os.getpid()}")
        tmp.write_text(json.dumps(state), encoding="utf-8")
        os.replace(tmp, STATE_FILE)

    def pytest_terminal_summary(self, terminalreporter) -> None:
        if self.cached:
            terminalreporter.write_line(
                f"{self.cached} test(s) not run: they passed with the same inputs before "
                "(--no-test-cache or TBX_TEST_CACHE=0 runs them)")


def pytest_configure(config) -> None:
    if not _enabled(config):
        return
    workerinput = getattr(config, "workerinput", None)
    if workerinput is not None:
        shared = workerinput.get("tbx_result_cache")
        if shared is None:
            return
        digests, state = shared["digests"], shared["state"]
    else:
        digests = compute_digests()
        if digests is None:
            return
        state = _load_state()
    if not _hook_installed[0]:
        sys.addaudithook(_audit)
        _hook_installed[0] = True
    config.pluginmanager.register(ResultCache(config, digests, state), "tbx-result-cache")


@pytest.hookimpl(optionalhook=True)
def pytest_configure_node(node) -> None:
    """(pytest-xdist) Give each worker the digests and the state this run started with."""
    plugin = node.config.pluginmanager.get_plugin("tbx-result-cache")
    if plugin is not None:
        node.workerinput["tbx_result_cache"] = {"digests": plugin.digests, "state": plugin.state}
