"""The processes the tests fork: they always end, and what they read counts for the result cache."""

import os
import subprocess
import sys
from pathlib import Path

import pytest

pytestmark = pytest.mark.skipif(not hasattr(os, "fork"), reason="no fork on this platform")


def _run(script: str) -> str:
    """The output of ``script`` in a process of its own (without threads, and with no pytest to go
    back into if a child does not end)."""
    script = f"import sys; sys.path.insert(0, {str(Path(__file__).parent)!r})\n" + script
    res = subprocess.run([sys.executable, "-c", script], capture_output=True, text=True, timeout=60,
                         check=False)
    assert res.returncode == 0, res.stderr
    return res.stdout


def test_a_child_ends_though_nobody_reads_its_result():
    out = _run("""
import os
from forked import exit_child
r, w = os.pipe()
go_r, go_w = os.pipe()
pid = os.fork()
if pid == 0:
    os.close(r)
    os.read(go_r, 1)  # (until the parent has closed the reading end)
    try:
        exit_child(w, b"x")
    except BaseException as exc:
        print("escaped:", type(exc).__name__, flush=True)
os.close(r)
os.write(go_w, b"x")
if pid:
    print("child ended with", os.waitpid(pid, 0)[1])
""")
    assert out == "child ended with 0\n"


def test_a_child_writes_its_whole_result():
    out = _run("""
import os
from forked import exit_child
r, w = os.pipe()
pid = os.fork()
if pid == 0:
    exit_child(w, b"x" * 1_000_000, 3)
os.close(w)
size = 0
while data := os.read(r, 65536):
    size += len(data)
print(size, os.waitstatus_to_exitcode(os.waitpid(pid, 0)[1]))
""")
    assert out == "1000000 3\n"


def test_a_pool_reports_every_task():
    """What each task returned or raised, one whose process ends without an answer, and those
    that no process is left to run."""
    out = _run("""
import os
from forked import run_pool
def bad():
    raise ValueError("x" * 200_000)
end = lambda: os._exit(0)
got = run_pool([lambda: 7, bad, lambda: None, *[lambda k=k: k for k in range(20)]], 3)
print(got[0], got[1][0].startswith("Traceback"), len(got[1][0]) > 200_000, got[2], got[3:] == [("", k) for k in range(20)])
print(run_pool([end, end, lambda: 1], 2))
print(run_pool([], 2))
""")
    assert out.splitlines() == [
        "('', 7) True True ('', 0) True",
        "[('the forked worker ended before it answered', 0), ('the forked worker ended before it answered', 0),"
        " ('no forked worker was left to run this', 0)]",
        "[]",
    ]


def test_a_fresh_pool_has_a_process_for_each_task():
    """A task finds the memory as the parent left it, not as another task did, and one whose
    process ends without an answer costs only its own."""
    out = _run("""
import os
from forked import run_pool
seen = []
def once(k):
    seen.append(k)
    assert seen == [k], seen
    return os.getpid()
def bad():
    raise ValueError("bad")
end = lambda: os._exit(0)
got = run_pool([lambda k=k: once(k) for k in range(12)] + [bad, end, end, end, lambda: 7], 2, fresh=True)
print(len({pid for error, pid in got[:12] if not error}), "ValueError: bad" in got[12][0], got[13:])
print(run_pool([lambda: 1], 3, fresh=True), run_pool([], 2, fresh=True))
try:
    os.waitpid(-1, os.WNOHANG)
except ChildProcessError:
    print("no process left")
""")
    ended = ("the forked worker ended before it answered", 0)
    assert out.splitlines() == [f"12 True {[ended] * 3 + [('', 7)]}", "[('', 1)] []", "no process left"]


def test_the_result_cache_sees_a_fork():
    """What a child reads is not seen in this process, so a module that forks depends on
    everything."""
    out = _run("""
import os
import result_cache
sys.addaudithook(result_cache._audit)
result_cache._current[0] = "tests/test_x.py"
pid = os.fork()
if pid == 0:
    os._exit(0)
os.waitpid(pid, 0)
print(sorted(result_cache._process))
""")
    assert out == "['tests/test_x.py']\n"


def _pytest(tmp_path):
    """Run ``test_shared.py`` in ``tmp_path``."""
    env = {k: v for k, v in os.environ.items() if not k.startswith("PYTEST")}
    env["PYTHONPATH"] = str(Path(__file__).parent)
    return subprocess.run([sys.executable, "-m", "pytest", "-p", "no:cacheprovider", "-q", "--rootdir", str(tmp_path),
                          "-c", os.devnull, "--basetemp", str(tmp_path / "t"), "test_shared.py"],
                         cwd=tmp_path, env=env, capture_output=True, text=True, timeout=60, check=False)


def test_a_shared_module_reports_each_test(tmp_path):
    """The tests that a module shares pass and fail as they would on their own, each in a
    directory of its own, and one whose process ends has failed."""
    (tmp_path / "test_shared.py").write_text("""
import os
import pytest
os.process_cpu_count = lambda: 2
from forked import share_module_tests
def test_good(tmp_path):
    assert not list(tmp_path.iterdir())
    (tmp_path / "x").touch()
def test_same(tmp_path):
    test = test_good.__wrapped__
    test(tmp_path)
def test_bad(tmp_path):
    raise ValueError("bad")
def test_dies(tmp_path):
    os._exit(0)
@pytest.mark.parametrize("n, m", [(1, 1), (2, 3)])
def test_each(tmp_path, n, m):
    assert n == m and not list(tmp_path.iterdir())
names = ("test_good", "test_same", "test_bad", "test_dies", "test_each")
share_module_tests(globals(), {n: globals()[n] for n in names}, lambda: None, at_least=4)
""", encoding="utf-8")
    res = _pytest(tmp_path)
    assert res.returncode == 1 and "3 failed, 3 passed" in res.stdout, res.stdout + res.stderr
    assert "test_each[2-3] - AssertionError" in res.stdout
    assert "ValueError: bad" in res.stdout and "ended before it answered" in res.stdout


def test_a_test_beside_the_others_reports(tmp_path):
    """It runs in a process of its own, begun before the others, and fails with what it raised."""
    source = """
import os
import pytest
os.process_cpu_count = lambda: 2
from forked import run_test_beside
here = os.getpid()
def test_first():
    pass
def test_second():
    pass
def test_beside(tmp_path):
    assert os.getpid() != here and not list(tmp_path.iterdir())
    END
run_test_beside(globals(), "test_beside")
"""
    for end, summary, why in (("pass", "3 passed", ""), ("raise ValueError('bad')", "1 failed, 2 passed", "ValueError: bad"),
                              ("os._exit(0)", "1 failed, 2 passed", "ended before it answered")):
        (tmp_path / "test_shared.py").write_text(source.replace("END", end), encoding="utf-8")
        res = _pytest(tmp_path)
        assert summary in res.stdout and why in res.stdout, res.stdout + res.stderr
