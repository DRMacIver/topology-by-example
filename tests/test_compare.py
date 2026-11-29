import csv
import io
import json
import shutil

import pytest

from topology_by_example.compare import cell_kind, compare_sources, main
from topology_by_example.sources import load_source


@pytest.mark.parametrize(
    "a, b, kind",
    [
        ("1", "1", "same"), ("", "", "same"), ("-", "-", "same"),
        ("?", "?", "unreadable"), ("?", "1", "unreadable"), ("", "?", "unreadable"), ("-", "?", "unreadable"),
        ("", "1", "blank-to-mark"), ("", "0", "blank-to-mark"),
        ("1", "", "mark-to-blank"), ("0", "", "mark-to-blank"),
        ("1", "0", "flip"), ("0", "1", "flip"),
        ("-", "1", "dash"), ("0", "-", "dash"), ("", "-", "dash"), ("-", "", "dash"),
    ],
)
def test_cell_kind(a, b, kind):
    assert cell_kind(a, b) == kind


@pytest.fixture
def pair(toy):
    """toy (A) and a modified copy toy2 (B)."""
    b = toy.parent / "toy2"
    shutil.copytree(toy, b)
    main_csv = b / "charts" / "main.csv"
    # main.csv A:  1,1,1,1 / 2,0,1,- / 3,1,0,? / 4,,,
    main_csv.write_text(
        "space,wobbly,sticky,very-sticky\n"
        "1,0,1,1\n"  # wobbly 1->0 flip
        "2,,1,1\n"  # wobbly 0->blank; very-sticky - -> 1 dash
        "3,1,0,1\n"  # very-sticky ? -> 1 unreadable (? in A)
        "4,1,,?\n"  # wobbly blank->1; very-sticky blank -> ? (? in B)
        "5,1,1,1\n"  # only in B
    )
    (b / "spaces.yaml").write_text(
        "- {number: 1, id: point, name: The point, page: 20}\n"
        "- {number: 2, id: pair, name: The pair, page: 21}\n"
        "- {number: 3, id: triad, name: The triad, page: 25}\n"
        "- {number: 4, id: quad, name: The quad, page: 23}\n"
        "- {number: 5, id: five, name: Five, page: 24}\n"
    )
    props = (b / "properties.yaml").read_text()
    props = props.replace("defined: {section: \"1\", page: 4}", "defined: {section: \"1\", page: 5}")
    props = props.replace("- id: fuzzy", "- id: fluffy")
    (b / "properties.yaml").write_text(props)
    charts = (b / "charts.yaml").read_text()
    (b / "charts.yaml").write_text(charts.replace("id: small", "id: tiny"))
    return toy, b


def test_compare_counts(pair):
    a, b = pair
    cmp = compare_sources(load_source(a), load_source(b))
    assert cmp.charts_only_a == ["small"] and cmp.charts_only_b == ["tiny"]
    (main,) = cmp.charts
    assert main.chart == "main"
    assert dict(main.counts) == {
        "same": 6, "flip": 1, "mark-to-blank": 1, "dash": 1, "unreadable": 2, "blank-to-mark": 1,
    }
    assert (main.unreadable_a, main.unreadable_b) == (1, 1)
    assert (main.only_a, main.only_b) == (0, 3)
    got = {(c.space, c.property): (c.a, c.b, c.kind) for c in main.changes}
    assert got == {
        (1, "wobbly"): ("1", "0", "flip"),
        (2, "wobbly"): ("0", "", "mark-to-blank"),
        (2, "very-sticky"): ("-", "1", "dash"),
        (3, "very-sticky"): ("?", "1", "unreadable"),
        (4, "wobbly"): ("", "1", "blank-to-mark"),
        (4, "very-sticky"): ("", "?", "unreadable"),
    }


def test_compare_index(pair):
    a, b = pair
    changes = {(c.kind, c.key, c.field): (c.a, c.b) for c in compare_sources(load_source(a), load_source(b)).index_changes}
    assert changes == {
        ("space", "3", "id"): ("triple", "triad"),
        ("space", "3", "name"): ("The triple", "The triad"),
        ("space", "3", "page"): (22, 25),
        ("space", "5", "present"): (False, True),
        ("property", "sticky", "defined.page"): (4, 5),
        ("property", "fuzzy", "present"): (True, False),
        ("property", "fluffy", "present"): (False, True),
    }


def test_compare_identical(toy):
    cmp = compare_sources(load_source(toy), load_source(toy))
    # ? on both sides still counts as "unreadable", never as "same".
    for c in cmp.charts:
        assert set(c.counts) <= {"same", "unreadable"}
        assert all(ch.kind == "unreadable" and ch.a == ch.b == "?" for ch in c.changes)
    assert cmp.charts[0].counts["unreadable"] == 1
    assert cmp.index_changes == []


def run(pair, *args):
    a, b = pair
    return main(["--sources-dir", str(a.parent), a.name, b.name, *args])


def test_cli_text(pair, capsys):
    assert run(pair) == 0
    out = capsys.readouterr().out
    assert "main: 12 compared: same=6, blank-to-mark=1, mark-to-blank=1, flip=1, dash=1, unreadable=2" in out
    assert "(? in A: 1, ? in B: 1); only in A: 0, only in B: 3" in out
    assert "main space 2, wobbly: 0 -> blank (mark-to-blank)" in out
    assert "space 3: name: 'The triple' -> 'The triad'" in out
    assert "property fluffy: B only" in out
    assert "charts only in A: ['small']; only in B: ['tiny']" in out


def test_cli_csv(pair, capsys):
    assert run(pair, "--format", "csv") == 0
    rows = list(csv.DictReader(io.StringIO(capsys.readouterr().out)))
    cells = [r for r in rows if r["section"] == "cell"]
    assert len(cells) == 6
    assert {"section": "cell", "chart": "main", "space": "4", "property": "wobbly", "field": "mark",
            "a": "blank", "b": "1", "kind": "blank-to-mark"} in cells
    assert any(r["section"] == "property" and r["property"] == "sticky" and r["field"] == "defined.page" for r in rows)


def test_cli_json_to_file(pair, tmp_path, capsys):
    dest = tmp_path / "cmp.json"
    assert run(pair, "--format", "json", "-o", str(dest)) == 0
    assert capsys.readouterr().out == ""
    data = json.loads(dest.read_text())
    assert data["a"] == "toy" and data["b"] == "toy2"
    assert data["charts"][0]["counts"]["flip"] == 1
    assert len(data["charts"][0]["changes"]) == 6


def test_cli_missing_source(toy, capsys):
    assert main(["--sources-dir", str(toy.parent), "toy", "nope"]) == 1
    assert "'nope' is missing" in capsys.readouterr().err
