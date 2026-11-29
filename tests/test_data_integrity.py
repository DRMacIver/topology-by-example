"""Validate every real chart layer under data/sources/, and the bibliography as an index of layers.

The pi-Base layer has its own data-integrity tests (tests/test_pibase_data.py).
"""

import subprocess
import sys

import pytest

from topology_by_example import REPO_ROOT, SOURCES_DIR
from topology_by_example.sources import CHARTS_KIND, load_source, source_ids, validate_index
from topology_by_example.validate import classify_disagreements, format_disagreement, format_known, validate

ASSEMBLE = REPO_ROOT / "tools" / "assemble_charts.py"
SOURCE_IDS = source_ids(SOURCES_DIR, CHARTS_KIND)


def load_populated(source_id):
    source = load_source(SOURCES_DIR / source_id)
    if source.is_empty:
        pytest.skip(f"data/sources/{source_id} is not yet populated")
    return source


def test_there_are_sources():
    assert SOURCE_IDS


def test_index_of_layers():
    """Every bibliography entry has a known kind, and every directory under
    data/sources/ is a layer with an entry of a layer kind."""
    problems = validate_index(SOURCES_DIR)
    assert problems == [], "\n".join(problems)


@pytest.mark.parametrize("source_id", SOURCE_IDS)
def test_source_is_valid(source_id):
    problems = validate(load_populated(source_id))
    assert problems == [], "\n".join(problems)


@pytest.mark.parametrize("source_id", SOURCE_IDS)
def test_only_known_cross_chart_disagreements(source_id):
    """Every cross-chart disagreement is listed in known_inconsistencies.yaml,
    and every listed one still occurs exactly as listed."""
    status = classify_disagreements(load_populated(source_id))
    lines = [f"unexpected: {format_disagreement(d)}" for d in status.unexpected]
    lines += [f"listed but not occurring: {format_known(k)}" for k in status.stale]
    assert status.ok, "\n".join(lines)


@pytest.mark.parametrize("source_id", SOURCE_IDS)
def test_charts_match_transcription(source_id):
    """charts/*.csv must be exactly what tools/assemble_charts.py builds from
    transcription/ (the two raw readings plus adjudications.csv)."""
    if not (SOURCES_DIR / source_id / "transcription").is_dir():
        pytest.skip(f"data/sources/{source_id} has no transcription/ directory")
    if not ASSEMBLE.exists():
        pytest.skip("tools/assemble_charts.py is absent")
    # The script is stdlib-only (its PEP 723 block has no dependencies), so the
    # test interpreter can run it directly; this is what `uv run` would do.
    result = subprocess.run(
        [sys.executable, str(ASSEMBLE), "--source", source_id, "--check"],
        capture_output=True,
        text=True,
        cwd=REPO_ROOT,
    )
    assert result.returncode == 0, (
        f"data/sources/{source_id}/charts/*.csv are out of date with transcription/ or the transcription is "
        f"inconsistent; fix adjudications.csv and re-run `uv run tools/assemble_charts.py --source {source_id}`.\n"
        + result.stdout
        + result.stderr
    )
