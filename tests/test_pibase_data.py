"""Data-integrity tests for the real pi-Base snapshot and the Steen & Seebach crosswalk."""

import os
import subprocess
import sys

import pytest

from topology_by_example import REPO_ROOT, SOURCES_DIR
from topology_by_example.compare_pibase import (
    BOOKS,
    DISAGREEMENTS_FILE,
    build_reports,
    computed_disagreements,
    entry_key,
    load_pinned,
    strip_ours,
)
from topology_by_example.crosswalk import STEEN_SEEBACH_PIBASE, load_crosswalk, validate_crosswalk
from topology_by_example.pibase import load_pibase, validate_pibase
from topology_by_example.sources import load_source

pytestmark = pytest.mark.integration

IMPORTER = REPO_ROOT / "tools" / "import_pibase.py"
CLONE = REPO_ROOT / "work" / "pi-base" / "data"
LAYER = SOURCES_DIR / "pi-base"


@pytest.fixture(scope="module")
def pb():
    return load_pibase(LAYER)


@pytest.fixture(scope="module", autouse=True)
def _bg_importer_check(pb, request):
    """Overlap `tools/import_pibase.py --check` subprocess with the in-process pi-Base checks."""
    want_importer = any(
        item.fspath.basename == "test_pibase_data.py"
        and item.originalname == "test_snapshot_matches_importer"
        for item in request.session.items
    )
    if not want_importer or not (CLONE / ".git").exists() or os.environ.get("PYTEST_XDIST_WORKER"):
        yield None
        return
    head = subprocess.run(
        ["git", "-c", "core.fsmonitor=false", "-C", str(CLONE), "log", "-1", "--format=%H"],
        capture_output=True,
        text=True,
    ).stdout.strip()
    if head != pb.snapshot.commit:
        yield ("skip", f"the clone is at {head[:12]}, not the snapshot's commit {pb.snapshot.commit[:12]}")
        return
    proc = subprocess.Popen(
        [sys.executable, str(IMPORTER), "--clone", str(CLONE), "--out", str(LAYER), "--check",
         "--import-date", pb.snapshot.import_date],
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    try:
        yield ("proc", proc)
    finally:
        if proc.poll() is None:
            proc.terminate()
            try:
                proc.wait(timeout=5)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()


def test_snapshot_valid(pb):
    problems = validate_pibase(pb)
    assert problems == [], "\n".join(problems)


def test_no_contradictions(pb):
    bad = []
    for uid in sorted(pb.spaces):
        d = pb.deduce(uid)
        if not d.ok:
            proof = d.contradiction_proof()
            bad.append(f"{uid}: {proof.theorems} from {proof.assumptions}")
    assert bad == []


def test_snapshot_matches_importer(pb, tmp_path, _bg_importer_check):
    """The committed snapshot is exactly what the importer writes from the clone."""
    if _bg_importer_check is None:
        if not (CLONE / ".git").exists():
            pytest.skip(f"no pi-Base clone at {CLONE} (clone https://github.com/pi-base/data there to run this check)")
    elif _bg_importer_check[0] == "skip":
        pytest.skip(_bg_importer_check[1])
    else:
        proc = _bg_importer_check[1]
        out, err = proc.communicate()
        assert proc.returncode == 0, out + err
        return
    head = subprocess.run(
        ["git", "-c", "core.fsmonitor=false", "-C", str(CLONE), "log", "-1", "--format=%H"],
        capture_output=True,
        text=True,
    ).stdout.strip()
    if head != pb.snapshot.commit:
        pytest.skip(f"the clone is at {head[:12]}, not the snapshot's commit {pb.snapshot.commit[:12]}")
    result = subprocess.run(
        [sys.executable, str(IMPORTER), "--clone", str(CLONE), "--out", str(LAYER), "--check",
         "--import-date", pb.snapshot.import_date],
        capture_output=True,
        text=True,
    )
    assert result.returncode == 0, result.stdout + result.stderr


def test_crosswalk_valid(pb):
    books = [load_source(SOURCES_DIR / b) for b in BOOKS]
    problems = validate_crosswalk(load_crosswalk(), books, pb)
    assert problems == [], "\n".join(problems)


def test_pinned_disagreements_match(pb):
    """disagreements.yaml is exactly the computed set of disagreements and book conflicts."""
    computed = computed_disagreements(build_reports(list(BOOKS), pb=pb))
    pinned = load_pinned(STEEN_SEEBACH_PIBASE / DISAGREEMENTS_FILE)
    got = {entry_key(e): strip_ours(e) for e in pinned}
    want = {entry_key(e): e for e in computed}
    lines = [f"new (not pinned): {k}" for k in sorted(set(want) - set(got))]
    lines += [f"pinned but no longer computed: {k}" for k in sorted(set(got) - set(want))]
    lines += [f"changed: {k}" for k in sorted(set(got) & set(want)) if got[k] != want[k]]
    assert not lines, (
        "\n".join(lines) + "\nRe-run `uv run python -m topology_by_example.compare_pibase --write-disagreements` "
        "after checking the change."
    )
    assert len(pinned) == len(got)
    assert all(e.get("status") for e in pinned)


