"""Source kinds in the bibliography (charts / pi-base / reference) and how the CLIs use them."""

import shutil
from pathlib import Path

from topology_by_example import check, compare, export
from topology_by_example.sources import load_source, source_ids, source_kind, validate_index
from topology_by_example.validate import validate

FIXTURES = Path(__file__).parent / "fixtures"

INDEX = """\
- id: toy
  kind: charts
- id: pi-base
  kind: pi-base
- id: some-book
  kind: reference
"""


def make_sources(tmp_path, toy) -> Path:
    sources = toy.parent
    (sources / "index.yaml").write_text(INDEX)
    shutil.copytree(FIXTURES / "pibase", sources / "pi-base")
    return sources


def test_kinds(tmp_path, toy):
    sources = make_sources(tmp_path, toy)
    assert validate_index(sources) == []
    assert source_kind(sources, "toy") == "charts"
    assert source_kind(sources, "pi-base") == "pi-base"
    assert source_kind(sources, "nope") is None
    assert source_ids(sources, "charts") == ["toy"]
    assert source_ids(sources, "pi-base") == ["pi-base"]
    assert source_ids(sources, "reference") == []  # no directory
    assert load_source(toy).kind == "charts"


def test_validate_index_problems(tmp_path, toy):
    sources = make_sources(tmp_path, toy)
    (sources / "index.yaml").write_text(
        "- id: toy\n  kind: chart\n- id: pi-base\n  kind: reference\n- id: ghost\n  kind: charts\n- id: toy\n  kind: charts\n"
    )
    (sources / "stray").mkdir()
    found = validate_index(sources)
    for expected in (
        "kind should be one of",
        "has kind 'reference' but a directory",
        "'ghost' has kind 'charts' but no directory",
        "duplicate id 'toy'",
        "stray has no bibliography entry",
    ):
        assert any(expected in p for p in found), (expected, found)


def test_chart_validator_rejects_other_kinds(tmp_path, toy):
    (toy.parent / "index.yaml").write_text("- id: toy\n  kind: pi-base\n")
    assert any("only 'charts' layers" in p for p in validate(load_source(toy)))


def test_check_dispatches_on_kind(tmp_path, toy, capsys):
    sources = make_sources(tmp_path, toy)
    assert check.main(["--sources-dir", str(sources), "--source", "pi-base"]) == 0
    out = capsys.readouterr().out
    assert "kind 'pi-base'" in out and "0 contradiction(s)" in out and "Validation: OK" in out
    assert check.main(["--sources-dir", str(sources), "--source", "some-book"]) == 1
    assert "no layer to check" in capsys.readouterr().out
    assert check.main(["--sources-dir", str(sources), "--source", "toy"]) == 0


def test_check_pibase_reports_contradictions(tmp_path, toy, capsys):
    sources = make_sources(tmp_path, toy)
    # S000003 is not sticky; asserting it very sticky contradicts T000001.
    traits = sources / "pi-base" / "traits.yaml"
    traits.write_text(traits.read_text() + "- space: S000003\n  property: P000003\n  value: true\n  proof: x\n")
    snap = sources / "pi-base" / "snapshot.yaml"
    snap.write_text(snap.read_text().replace("traits: 6", "traits: 7"))
    assert check.main(["--sources-dir", str(sources), "--source", "pi-base"]) == 1
    assert "S000003: theorems T000001" in capsys.readouterr().out


def test_export_and_compare_refuse_non_chart_layers(tmp_path, toy, capsys):
    sources = make_sources(tmp_path, toy)
    assert export.main(["--sources-dir", str(sources), "--source", "pi-base"]) == 1
    assert "not a chart layer" in capsys.readouterr().err
    assert compare.main(["--sources-dir", str(sources), "pi-base", "toy"]) == 1
    assert "not a chart layer" in capsys.readouterr().err
