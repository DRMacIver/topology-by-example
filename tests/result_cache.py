"""A pytest plugin: do not run again a test that passed with the same inputs.

A test's result is a function of the files it reads. The plugin keys each passed test by a
content digest of those files (``_query.tree_digests``: the same in any checkout with the same
files) and deselects, in later runs, the tests whose digest has not changed. A test module's
tests are keyed by one of these sets of inputs (its *tier*):

- ``code``: the Python modules the test module imports, directly or through others (found by
  reading the sources: ``import`` statements, and string literals that name a module, as
  ``importlib`` and loaders by path are given them), and the *base* every test depends on: the
  project files, the Rust sources and the built extension, the tests' shared files, and whatever
  under ``src/`` and ``tools/`` is not a Python module (templates, assets, C sources);
- ``full``: all the code: every Python module, the documentation, the workflows and the other
  tracked files outside the data directories;
- ``data``: the ``code`` inputs and the data directories (``content/``, ``data/``, ``lean/``,
  ``notes/``, ``monographs/``, ``journal/``, ``evaluations/``, ``staging/``);
- ``all``: all the code and the data directories.

A module's tier starts at ``code`` and is raised by what an audit hook sees Python do while the
module is collected and its tests run, and it stays raised: reading a file of the repository
outside its ``code`` inputs adds all the code; reading a data directory adds the data, as does
the ``integration`` marker on a test; starting another program (which may read anything) makes
it ``all``, and so does forking a process (what the child reads is not seen here). A module seen
reading ``work/`` or ``references/`` (untracked files) is never cached: what its tests depend on
is not known. Only passes are remembered, for at most :data:`MAX_AGE_DAYS` days: the last
:data:`DIGESTS_KEPT` input states a test passed with, so that undoing an edit does not run it again.

The cache is local (``work/test-cache/``, never committed) and is not used when ``CI`` is set,
with ``--no-test-cache`` or with ``TBX_TEST_CACHE=0``: continuous integration always runs every
test.
"""

from __future__ import annotations

import ast
import hashlib
import json
import os
import re
import sys
import time
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
CACHE_DIR = ROOT / "work" / "test-cache"
STATE_FILE = CACHE_DIR / "results.json"
VERSION = 4
MAX_AGE_DAYS = 7
DIGESTS_KEPT = 4

#: the data directories: a test reading one depends on all of them
DATA_ROOTS = ("content", "data", "lean", "notes", "monographs", "journal", "evaluations", "staging")
#: untracked directories: a test reading one cannot be cached (the caches a build keeps there
#: aside, which are functions of the tracked inputs)
UNTRACKED_ROOTS = ("work", "references")
_OWN_CACHES = tuple(str(ROOT / "work" / d) + os.sep
                    for d in ("test-cache", "test-site", "site-cache", "query_kb_cache"))
#: directories holding Python modules, whose other files are part of the base
CODE_ROOTS = ("src", "tools")
_BASE_FILES = ("pyproject.toml", "uv.lock", ".python-version")
#: directory names never part of the inputs
_EXCLUDED_DIRS = ["__pycache__", ".lake", "target", "node_modules", ".venv", ".git"]
#: top-level entries that are not inputs at all
_IGNORED = ("_site", "node_modules", ".venv", ".git", ".pytest_cache", ".ruff_cache", ".mypy_cache")
TIERS = ("code", "full", "data", "all")

_ROOT_PREFIX = str(ROOT) + os.sep
_PROCESS_EVENTS = frozenset({"subprocess.Popen", "os.system", "os.exec", "os.posix_spawn", "os.spawn",
                             "os.fork", "os.forkpty"})
_PATH_EVENTS = frozenset({"open", "os.scandir", "os.listdir", "glob.glob"})
_PYC = re.compile(r"__pycache__/([^/.]+)\.[^/]*\.pyc$")

#: per test file (relative to the repository): the repository paths it was seen to open, and
#: whether it started a program or forked
_opened: dict[str, set[str]] = {}
_process: set[str] = set()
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
        if path.startswith(_ROOT_PREFIX):
            _opened.setdefault(current, set()).add(path[len(_ROOT_PREFIX):])
    elif event in _PROCESS_EVENTS:
        _process.add(current)


def _file_of(nodeid: str) -> str:
    return nodeid.split("::", 1)[0]


# ---------------------------------------------------------------------------
# What a test module imports


def _python_modules() -> dict[str, Path]:
    """Every Python module of the repository a test may import, by the name it is imported as."""
    mods: dict[str, Path] = {}
    src = ROOT / "src"
    for p in src.rglob("*.py"):
        parts = p.relative_to(src).with_suffix("").parts
        mods[".".join(parts[:-1] if parts[-1] == "__init__" else parts)] = p
    for d in ("tools", "tests"):
        for p in (ROOT / d).glob("*.py"):
            mods.setdefault(p.stem, p)
    return mods


_PY_IN_STRING = re.compile(r"([A-Za-z_][A-Za-z0-9_]*)\.py\b")
_DOTTED_IN_STRING = re.compile(r"topology_by_example(?:\.[A-Za-z_0-9]+)+")


def _imports(path: Path, mods: dict[str, Path], by_stem: dict[str, list[Path]]) -> set[Path]:
    """The modules of the repository that ``path`` names: in its imports, and in string literals
    (a module's file name, its dotted name, or exactly a top-level module's name)."""
    try:
        tree = ast.parse(path.read_text(encoding="utf-8"))
    except (OSError, SyntaxError, ValueError):
        return set()
    package: list[str] | None = None
    if (ROOT / "src") in path.parents:
        package = list(path.relative_to(ROOT / "src").with_suffix("").parts[:-1])
    out: set[Path] = set()
    for node in ast.walk(tree):
        names: list[str] = []
        if isinstance(node, ast.Import):
            names = [a.name for a in node.names]
        elif isinstance(node, ast.ImportFrom):
            base = node.module or ""
            if node.level and package is not None:
                parent = package[: len(package) - node.level + 1]
                base = ".".join(parent + ([base] if base else []))
            names = [base] + [f"{base}.{a.name}" for a in node.names]
        elif isinstance(node, ast.Constant) and isinstance(node.value, str) and len(node.value) < 300:
            text = node.value
            for stem in _PY_IN_STRING.findall(text):
                out.update(by_stem.get(stem, ()))
            names += _DOTTED_IN_STRING.findall(text)
            if text in mods and "." not in text:
                names.append(text)
            elif text.startswith(".") and text[1:].isidentifier() and package is not None:
                names.append(".".join(package + [text[1:]]))  # import_module(".name", __name__)
        for name in names:
            while name:
                if name in mods:
                    out.add(mods[name])
                name = name.rpartition(".")[0]
    return out


def import_closures(test_modules: list[Path]) -> dict[str, list[str]]:
    """Per test module (as a path relative to the repository): the Python modules of the
    repository it imports, directly or through others, itself included (sorted relative paths)."""
    mods = _python_modules()
    by_stem: dict[str, list[Path]] = {}
    for p in mods.values():
        by_stem.setdefault(p.parent.name if p.stem == "__init__" else p.stem, []).append(p)
    direct: dict[Path, set[Path]] = {}
    out = {}
    conftest = ROOT / "tests" / "conftest.py"
    for test in test_modules:
        seen, todo = {test, conftest}, [test, conftest]
        while todo:
            p = todo.pop()
            if p not in direct:
                direct[p] = _imports(p, mods, by_stem)
            for d in direct[p]:
                if d not in seen:
                    seen.add(d)
                    todo.append(d)
        out[test.relative_to(ROOT).as_posix()] = sorted(p.relative_to(ROOT).as_posix() for p in seen)
    return out


# ---------------------------------------------------------------------------
# Digests


def _hash(parts) -> str:
    h = hashlib.blake2b(digest_size=16)
    for part in parts:
        h.update(part.encode())
        h.update(b"\0")
    return h.hexdigest()


def compute_inputs() -> dict | None:
    """``{"keys": {test module: {tier: digest}}, "closures": {test module: [module, ...]}}``, or
    None if the digests cannot be computed."""
    try:
        from topology_by_example import _query

        tree_digests = _query.tree_digests
    except (ImportError, AttributeError):
        return None
    entries = sorted(p for p in ROOT.iterdir() if p.name not in _IGNORED and p.name not in UNTRACKED_ROOTS)
    tests_dir = ROOT / "tests"
    test_modules = sorted(tests_dir.glob("test_*.py"))
    python = sorted({p for d in CODE_ROOTS for p in (ROOT / d).rglob("*.py") if "__pycache__" not in p.parts}
                    | set(tests_dir.glob("*.py")))
    # the extensions of what is not a Python module under the code roots ("" for none)
    other_ext = sorted({p.suffix[1:] for d in CODE_ROOTS for p in (ROOT / d).rglob("*")
                        if p.is_file() and p.suffix not in (".py", ".pyc") and "__pycache__" not in p.parts})
    roots: list[tuple[str, list[str], list[str]]] = []
    labels: list[str] = []
    kinds: dict[str, list[str]] = {"base": [], "py": [], "rest": [], "data": []}

    def add(kind: str, name: str, path: Path, extensions: list[str] | None = None) -> None:
        label = f"{kind}:{name}"
        kinds[kind].append(label)
        labels.append(label)
        roots.append((str(path), _EXCLUDED_DIRS, extensions or []))

    for p in entries:
        if p.name in _BASE_FILES or p.name == "rust":
            add("base", p.name, p)
        elif p.name in CODE_ROOTS:
            add("base", p.name, p, other_ext)
        elif p.name == "tests":
            for q in sorted(p.iterdir()):
                if q.is_dir() and q.name != "__pycache__" and not q.name.startswith("."):
                    add("base", f"tests/{q.name}", q)
        elif p.name in DATA_ROOTS:
            add("data", p.name, p)
        else:
            add("rest", p.name, p)
    for p in python:
        add("py", p.relative_to(ROOT).as_posix(), p)
    CACHE_DIR.mkdir(parents=True, exist_ok=True)
    try:
        digests = dict(zip(labels, tree_digests(roots, str(CACHE_DIR / "stat-cache.tsv"))))
    except (OSError, ValueError):
        return None

    def of(kind: str) -> list[str]:
        return [f"{label}={digests[label]}" for label in kinds[kind]]

    base = _hash([f"{VERSION}", str(sys.version_info[:3])] + of("base"))
    full = _hash([base] + of("py") + of("rest"))
    data = of("data")
    everything = _hash([full] + data)
    closures = import_closures(test_modules)
    keys = {}
    for test, closure in closures.items():
        code = _hash([base] + [f"{m}={digests['py:' + m]}" for m in closure])
        keys[test] = {"code": code, "full": full, "data": _hash([code] + data), "all": everything}
    return {"keys": keys, "closures": closures}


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


def _raise(a: str | None, b: str) -> str:
    """The least tier that has the inputs of both (``never`` above all)."""
    if a is None or a == b or a == "code":
        return b
    if b == "code":
        return a
    if "never" in (a, b):
        return "never"
    return "all"  # two different tiers above ``code``


class ResultCache:
    """The plugin proper (registered by :func:`pytest_configure` when the cache is in use)."""

    def __init__(self, config, inputs: dict, state: dict) -> None:
        self.config = config
        self.inputs = inputs
        self.state = state
        self.is_worker = hasattr(config, "workerinput")
        self._closure_sets = {t: set(c) for t, c in inputs["closures"].items()}
        #: per test: the outcomes of its phases seen so far, and what its reports said
        self.outcomes: dict[str, list[str]] = {}
        self.integration: set[str] = set()
        self.seen_tier: dict[str, str] = {}
        self.cached = 0

    # -- which tests need not run

    def _digest(self, nodeid: str, tier: str) -> str | None:
        return self.inputs["keys"].get(_file_of(nodeid), {}).get(tier)

    def _is_current(self, nodeid: str, integration: bool) -> bool:
        rec = self.state["tests"].get(nodeid)
        if rec is None or time.time() - rec.get("time", 0) > MAX_AGE_DAYS * 86400:
            return False
        tier = rec["tier"]
        needed = _raise(self.state["modules"].get(_file_of(nodeid)), "data" if integration else "code")
        if needed != tier:
            return False
        return self._digest(nodeid, tier) in rec["digests"]

    @pytest.hookimpl(trylast=True)
    def pytest_collection_modifyitems(self, config, items) -> None:
        keep, cached = [], []
        for item in items:
            (cached if self._is_current(item.nodeid, item.get_closest_marker("integration") is not None)
             else keep).append(item)
        if cached:
            items[:] = keep
            config.hook.pytest_deselected(items=cached)
        self.cached = len(cached)

    # -- what each test module reads

    def _tier_seen(self, file: str) -> str:
        """The tier that what the module was seen doing in this process calls for."""
        tier = "all" if file in _process else "code"
        closure = self._closure_sets.get(file, set())
        for path in _opened.get(file, ()):
            top = path.split("/", 1)[0]
            if top in DATA_ROOTS:
                tier = _raise(tier, "data")
            elif top in UNTRACKED_ROOTS:
                if not (_ROOT_PREFIX + path).startswith(_OWN_CACHES):
                    return "never"
            elif top in _IGNORED or top == "rust" or path in _BASE_FILES:
                continue
            elif top in CODE_ROOTS or top == "tests":
                if "__pycache__/" in path:
                    m = _PYC.search(path)
                    if m is None:
                        continue
                    path = path[: m.start()] + m.group(1) + ".py"
                # anything but a Python module under the code roots and tests/ is in the base
                if path.endswith(".py") and path not in closure:
                    tier = _raise(tier, "full")
            else:
                tier = _raise(tier, "full")
        return tier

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
        props = [(k, v) for k, v in item.user_properties if k not in ("tbx_tier", "tbx_integration")]
        props.append(("tbx_tier", self._tier_seen(_file_of(item.nodeid))))
        props.append(("tbx_integration", "1" if item.get_closest_marker("integration") is not None else ""))
        item.user_properties[:] = props
        yield

    # -- recording (in the process that sees every report)

    def pytest_runtest_logreport(self, report) -> None:
        if self.is_worker:
            return
        self.outcomes.setdefault(report.nodeid, []).append(report.outcome)
        file = _file_of(report.nodeid)
        for key, value in report.user_properties:
            if key == "tbx_tier":
                self.seen_tier[file] = _raise(self.seen_tier.get(file), value)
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
        for file, tier in self.seen_tier.items():
            if tier != "code":
                modules[file] = _raise(modules.get(file), tier)
        now = time.time()
        for nodeid, outcomes in self.outcomes.items():
            file = _file_of(nodeid)
            tier = _raise(modules.get(file), "data" if nodeid in self.integration else "code")
            digest = None if tier == "never" else self._digest(nodeid, tier)
            if digest is None:
                tests.pop(nodeid, None)
                continue
            rec = tests.get(nodeid)
            kept = [d for d in rec["digests"] if d != digest] if rec is not None and rec["tier"] == tier else []
            if outcomes == ["passed", "passed", "passed"]:
                kept.append(digest)
            if kept:
                tests[nodeid] = {"tier": tier, "digests": kept[-DIGESTS_KEPT:], "time": now}
            else:
                tests.pop(nodeid, None)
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
        inputs, state = shared["inputs"], shared["state"]
    else:
        inputs = compute_inputs()
        if inputs is None:
            return
        state = _load_state()
    if not _hook_installed[0]:
        sys.addaudithook(_audit)
        _hook_installed[0] = True
    config.pluginmanager.register(ResultCache(config, inputs, state), "tbx-result-cache")


@pytest.hookimpl(optionalhook=True)
def pytest_configure_node(node) -> None:
    """(pytest-xdist) Give each worker the digests and the state this run started with."""
    plugin = node.config.pluginmanager.get_plugin("tbx-result-cache")
    if plugin is not None:
        node.workerinput["tbx_result_cache"] = {"inputs": plugin.inputs, "state": plugin.state}
