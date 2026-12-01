"""Data-integrity tests for the real pi-Base snapshot and the Steen & Seebach crosswalk."""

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
    main,
    strip_ours,
)
from topology_by_example.crosswalk import STEEN_SEEBACH_PIBASE, load_crosswalk, validate_crosswalk
from topology_by_example.pibase import load_pibase, validate_pibase
from topology_by_example.sources import PIBASE_KIND, load_source, source_ids

pytestmark = pytest.mark.integration

IMPORTER = REPO_ROOT / "tools" / "import_pibase.py"
CLONE = REPO_ROOT / "work" / "pi-base" / "data"
LAYER = SOURCES_DIR / "pi-base"


@pytest.fixture(scope="module")
def pb():
    return load_pibase(LAYER)


def test_pibase_is_the_pibase_kind_layer():
    assert source_ids(SOURCES_DIR, PIBASE_KIND) == ["pi-base"]


def test_snapshot_valid(pb):
    problems = validate_pibase(pb)
    assert problems == [], "\n".join(problems)


def test_counts_match_snapshot(pb):
    counts = pb.snapshot.counts
    assert counts == {
        "properties": len(pb.properties),
        "spaces": len(pb.spaces),
        "theorems": len(pb.theorems),
        "traits": len(pb.traits),
    }


def test_no_contradictions(pb):
    bad = []
    for uid in sorted(pb.spaces):
        d = pb.deduce(uid)
        if not d.ok:
            proof = d.contradiction_proof()
            bad.append(f"{uid}: {proof.theorems} from {proof.assumptions}")
    assert bad == []


def test_snapshot_matches_importer(pb, tmp_path):
    """The committed snapshot is exactly what the importer writes from the clone."""
    if not (CLONE / ".git").exists():
        pytest.skip(f"no pi-Base clone at {CLONE} (clone https://github.com/pi-base/data there to run this check)")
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


def test_pinned_disagreements_match():
    """disagreements.yaml is exactly the computed set of disagreements and book conflicts."""
    computed = computed_disagreements(build_reports(list(BOOKS)))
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


def test_compare_cli_runs(capsys):
    assert main(["--book", "steen-seebach-2e"]) == 0
    assert "steen-seebach-2e vs pi-Base" in capsys.readouterr().out
