import csv
import io
import json

import pytest

from topology_by_example.export import main as export_main
from topology_by_example.merged import (
    MergedStatus,
    UnknownReason,
    format_counts,
    merge_marks,
    merged_view,
    status_counts,
)
from topology_by_example.sources import load_source


def replace_in(path, old, new):
    text = path.read_text()
    assert old in text
    path.write_text(text.replace(old, new, 1))


@pytest.mark.parametrize(
    "marks, status, reason",
    [
        ({"a": "1"}, MergedStatus.HAS, None),
        ({"a": "1", "b": "1", "c": ""}, MergedStatus.HAS, None),
        ({"a": "0", "b": "?"}, MergedStatus.LACKS, None),
        ({"a": "-", "b": "-"}, MergedStatus.INAPPLICABLE, None),
        ({"a": "1", "b": "0"}, MergedStatus.CONFLICT, None),
        ({"a": "1", "b": "-"}, MergedStatus.CONFLICT, None),
        ({"a": "-", "b": "0", "c": ""}, MergedStatus.CONFLICT, None),
        ({"a": ""}, MergedStatus.UNKNOWN, UnknownReason.BLANK),
        ({"a": "", "b": ""}, MergedStatus.UNKNOWN, UnknownReason.BLANK),
        ({"a": "?"}, MergedStatus.UNKNOWN, UnknownReason.UNREADABLE),
        ({"a": "", "b": "?"}, MergedStatus.UNKNOWN, UnknownReason.UNREADABLE),
    ],
)
def test_merge_marks(marks, status, reason):
    assert merge_marks(marks) == (status, reason)


def test_merged_view_toy(toy):
    claims = merged_view(load_source(toy))
    got = {(c.space, c.property): c for c in claims}
    assert len(claims) == 12
    # Ordered by space, then properties.yaml order.
    assert [(c.space, c.property) for c in claims[:4]] == [
        (1, "wobbly"), (1, "sticky"), (1, "very-sticky"), (2, "wobbly"),
    ]
    assert got[(1, "wobbly")].status is MergedStatus.HAS
    assert got[(1, "wobbly")].space_id == "point"
    assert got[(1, "wobbly")].space_name == "The point"
    assert got[(2, "wobbly")].status is MergedStatus.LACKS  # 0 vs blank
    assert got[(2, "wobbly")].marks == {"main": "0", "small": ""}
    assert got[(2, "sticky")].status is MergedStatus.CONFLICT
    assert got[(2, "very-sticky")].status is MergedStatus.CONFLICT  # - vs 0
    assert got[(3, "sticky")].status is MergedStatus.LACKS  # 0 vs ?
    unreadable = got[(3, "very-sticky")]
    assert (unreadable.status, unreadable.unknown_reason) == (MergedStatus.UNKNOWN, UnknownReason.UNREADABLE)
    blank = got[(4, "sticky")]
    assert (blank.status, blank.unknown_reason) == (MergedStatus.UNKNOWN, UnknownReason.BLANK)
    assert blank.marks == {"main": ""}  # space 4 is not in the small chart


def test_merged_inapplicable(toy):
    replace_in(toy / "charts" / "small.csv", "2,0,,0", "2,0,,-")
    got = {(c.space, c.property): c for c in merged_view(load_source(toy))}
    assert got[(2, "very-sticky")].status is MergedStatus.INAPPLICABLE


def test_status_counts(toy):
    counts = status_counts(merged_view(load_source(toy)))
    assert counts == {"has": 4, "lacks": 2, "conflict": 2, "unknown (blank)": 3, "unknown (unreadable)": 1}
    assert format_counts(counts) == (
        "12 pairs: has=4, lacks=2, inapplicable=0, conflict=2, unknown (blank)=3, unknown (unreadable)=1"
    )


def test_export_csv(toy, capsys):
    assert export_main(["--sources-dir", str(toy.parent), "--source", "toy"]) == 0
    out = capsys.readouterr()
    rows = list(csv.DictReader(io.StringIO(out.out)))
    assert len(rows) == 12
    assert list(rows[0]) == [
        "space", "space_id", "space_name", "property", "status", "unknown_reason", "mark_main", "mark_small",
    ]
    by = {(r["space"], r["property"]): r for r in rows}
    assert by[("2", "wobbly")]["mark_small"] == "blank"
    assert by[("4", "wobbly")]["mark_small"] == ""  # not in that chart
    assert by[("4", "wobbly")]["unknown_reason"] == "blank"
    assert by[("2", "very-sticky")]["mark_main"] == "-"
    assert "all charts: 12 pairs" in out.err


def test_export_json_to_file(toy, tmp_path, capsys):
    dest = tmp_path / "out.json"
    assert export_main(["--sources-dir", str(toy.parent), "--source", "toy", "--format", "json", "-o", str(dest)]) == 0
    assert capsys.readouterr().out == ""
    records = json.loads(dest.read_text())
    assert len(records) == 12
    r = next(r for r in records if (r["space"], r["property"]) == (3, "very-sticky"))
    assert r == {
        "space": 3,
        "space_id": "triple",
        "space_name": "The triple",
        "property": "very-sticky",
        "status": "unknown",
        "unknown_reason": "unreadable",
        "marks": {"main": "?", "small": ""},
    }


def test_export_refuses_invalid_source(toy, capsys):
    replace_in(toy / "spaces.yaml", "number: 3", "number: 2")
    assert export_main(["--sources-dir", str(toy.parent), "--source", "toy"]) == 1
    out = capsys.readouterr()
    assert out.out == ""
    assert "validation problem" in out.err
