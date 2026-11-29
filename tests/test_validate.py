import pytest

from topology_by_example.check import main
from topology_by_example.sources import load_source
from topology_by_example.validate import (
    cross_chart_report,
    format_disagreement,
    format_fill_in,
    validate,
)

SMALL_HEADER = "space,sticky,wobbly,very-sticky"


def problems_for(path):
    return validate(load_source(path))


def assert_one_problem(path, *fragments):
    problems = problems_for(path)
    matching = [p for p in problems if all(f in p for f in fragments)]
    assert matching, f"no problem containing {fragments!r}; got {problems!r}"


def replace_in(path, old, new):
    text = path.read_text()
    assert old in text, f"{old!r} not in {path}"
    path.write_text(text.replace(old, new, 1))


def test_toy_is_valid(toy):
    assert problems_for(toy) == []


# --- bibliography ------------------------------------------------------------


def test_source_must_be_in_bibliography(toy):
    replace_in(toy.parent / "index.yaml", "id: toy", "id: other")
    assert_one_problem(toy, "source 'toy' has no entry", "index.yaml")


def test_bibliography_must_exist(toy):
    (toy.parent / "index.yaml").unlink()
    assert_one_problem(toy, "bibliography", "does not exist")


# --- ids and numbers -------------------------------------------------------


@pytest.mark.parametrize("bad", ["Wobbly", "wob_bly", "wob--bly", "-wobbly", "wobbly-", "wob bly"])
def test_property_id_must_be_slug(toy, bad):
    replace_in(toy / "properties.yaml", "id: fuzzy", f"id: '{bad}'")
    assert_one_problem(toy, "property id", "kebab-case")


def test_space_id_must_be_slug(toy):
    replace_in(toy / "spaces.yaml", "id: pair", "id: Pair")
    assert_one_problem(toy, "space id 'Pair'", "kebab-case")


def test_chart_id_must_be_slug(toy):
    replace_in(toy / "charts.yaml", "id: small", "id: Small")
    assert_one_problem(toy, "chart id 'Small'", "kebab-case")


def test_duplicate_property_id(toy):
    replace_in(toy / "properties.yaml", "id: fuzzy", "id: wobbly")
    assert_one_problem(toy, "duplicate property id 'wobbly'")


def test_duplicate_space_id(toy):
    replace_in(toy / "spaces.yaml", "id: triple", "id: pair")
    assert_one_problem(toy, "duplicate space id 'pair'")


def test_duplicate_chart_id(toy):
    replace_in(toy / "charts.yaml", "id: small", "id: main")
    assert_one_problem(toy, "duplicate chart id 'main'")


def test_duplicate_space_number(toy):
    replace_in(toy / "spaces.yaml", "number: 3", "number: 2")
    assert_one_problem(toy, "duplicate space number 2")


# --- chart columns ---------------------------------------------------------


def test_chart_column_unknown_property(toy):
    replace_in(toy / "charts.yaml", "{property: wobbly, label: Wobbly}", "{property: wibbly, label: Wobbly}")
    replace_in(toy / "charts" / "small.csv", SMALL_HEADER, "space,sticky,wibbly,very-sticky")
    assert_one_problem(toy, "column 'wibbly'", "not a known property id")


def test_empty_column_label(toy):
    replace_in(toy / "charts.yaml", "label: Sticky", "label: ''")
    assert_one_problem(toy, "column 'sticky' has an empty label")


def test_labels_may_differ_between_charts(toy):
    # Same property, different printed headers in main (S) and small (Sticky).
    assert problems_for(toy) == []


def test_csv_header_must_match_columns(toy):
    replace_in(toy / "charts" / "small.csv", SMALL_HEADER, "space,sticky,wobbly,fuzzy")
    assert_one_problem(toy, "small.csv", "do not match charts.yaml columns")


def test_csv_header_order_must_match_columns(toy):
    replace_in(toy / "charts" / "small.csv", SMALL_HEADER, "space,wobbly,sticky,very-sticky")
    assert_one_problem(toy, "small.csv", "same order")


def test_csv_header_unknown_column(toy):
    replace_in(toy / "charts" / "small.csv", SMALL_HEADER, "space,sticky,wobbly,mystery")
    assert_one_problem(toy, "CSV column 'mystery'", "not a known property id")


def test_csv_first_column_must_be_space(toy):
    replace_in(toy / "charts" / "small.csv", "space,", "example,")
    assert_one_problem(toy, "first header column should be 'space'")


def test_duplicate_column_in_charts_yaml(toy):
    replace_in(toy / "charts.yaml", "{property: wobbly, label: Wobbly}", "{property: sticky, label: Wobbly}")
    assert_one_problem(toy, "column 'sticky' listed more than once")


# --- chart rows --------------------------------------------------------------


def test_row_space_must_be_known(toy):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", "5,?,1,")
    assert_one_problem(toy, "small.csv) line 4", "space 5 is not in spaces.yaml")


def test_row_space_must_be_integer(toy):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", "3a,?,1,")
    assert_one_problem(toy, "space number '3a' is not an integer")


def test_duplicate_row(toy):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", "2,?,1,")
    assert_one_problem(toy, "duplicate row for space 2", "first at line 3")


@pytest.mark.parametrize("good", ["1", "0", "-", "?", ""])
def test_valid_cell_marks(toy, good):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", f"3,{good},1,")
    assert problems_for(toy) == []


@pytest.mark.parametrize("bad", ["2", "yes", "T", "1/2", "--", "–", "x", "??"])
def test_invalid_cell_mark(toy, bad):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", f"3,{bad},1,")
    assert_one_problem(toy, "invalid cell mark", repr(bad))


def test_whitespace_around_cells_is_tolerated(toy):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", "3, ? , 1 , ")
    assert problems_for(toy) == []


def test_wrong_number_of_cells(toy):
    replace_in(toy / "charts" / "small.csv", "3,?,1,", "3,?,1,,0")
    assert_one_problem(toy, "expected 3 cells", "got 4")


# --- complete charts -------------------------------------------------------


def test_complete_chart_needs_every_space(toy):
    replace_in(toy / "charts" / "main.csv", "4,,,\n", "")
    assert_one_problem(toy, "main.csv", "marked complete", "space(s) 4")


def test_complete_chart_missing_ranges(toy):
    with (toy / "spaces.yaml").open("a") as f:
        for n in (5, 6, 7, 9):
            f.write(f"- {{number: {n}, id: s{n}, name: S{n}, page: 30}}\n")
    assert_one_problem(toy, "marked complete", "space(s) 5-7, 9")


def test_incomplete_chart_may_omit_spaces(toy):
    # small has no row for space 4 and is not marked complete.
    assert problems_for(toy) == []


def test_complete_chart_still_rejects_duplicates(toy):
    replace_in(toy / "charts" / "main.csv", "4,,,", "4,,,\n4,,,")
    assert_one_problem(toy, "duplicate row for space 4")


# --- page layout -------------------------------------------------------------


def test_page_layout_page_must_be_chart_page(toy):
    replace_in(toy / "charts.yaml", "{page: 31,", "{page: 33,")
    assert_one_problem(toy, "page_layout entry for page 33", "not among the chart's pages")


def test_page_layout_space_must_exist(toy):
    replace_in(toy / "charts.yaml", "rows: [3, 4]", "rows: [3, 8]")
    assert_one_problem(toy, "page_layout", "space 8 is not in spaces.yaml")


def test_page_layout_property_must_be_chart_column(toy):
    replace_in(toy / "charts.yaml", "{page: 31, rows: [3, 4], columns: [wobbly,", "{page: 31, rows: [3, 4], columns: [fuzzy,")
    assert_one_problem(toy, "page_layout", "'fuzzy' is not a column of this chart")


# --- chart files -----------------------------------------------------------


def test_chart_file_must_exist(toy):
    (toy / "charts" / "small.csv").unlink()
    assert_one_problem(toy, "small.csv", "file does not exist")


def test_chart_file_empty(toy):
    (toy / "charts" / "small.csv").write_text("")
    assert_one_problem(toy, "small.csv", "file is empty")


# --- load problems are surfaced ---------------------------------------------


def test_load_problems_included(toy):
    replace_in(toy / "spaces.yaml", "page: 21", "page: twenty-one")
    assert_one_problem(toy, "spaces.yaml", "'page' should be int")


# --- cross-chart report ----------------------------------------------------


def test_cross_chart_report(toy):
    report = cross_chart_report(load_source(toy))
    # Definite (1/0/-) in both: (1, *) x3, (2, sticky), (2, very-sticky), (3, wobbly).
    assert report.overlapping == 6
    assert [(d.space, d.property) for d in report.disagreements] == [(2, "sticky"), (2, "very-sticky")]
    sticky, very = report.disagreements
    assert sticky.marks == {"main": "1", "small": "0"}
    assert very.marks == {"main": "-", "small": "0"}
    assert format_disagreement(sticky) == "space 2, sticky: main=1, small=0"
    assert format_disagreement(very) == "space 2, very-sticky: main=-, small=0"


def test_fill_in_candidates(toy):
    report = cross_chart_report(load_source(toy))
    # (2, wobbly): main=0, small blank. (3, sticky): main=0, small=?.
    # (3, very-sticky) is ? vs blank: nothing definite, so not a candidate.
    assert [(f.space, f.property) for f in report.fill_in_candidates] == [(2, "wobbly"), (3, "sticky")]
    blank, unreadable = report.fill_in_candidates
    assert blank.definite == {"main": "0"} and blank.missing == {"small": ""}
    assert unreadable.definite == {"main": "0"} and unreadable.missing == {"small": "?"}
    assert format_fill_in(blank) == "space 2, wobbly: main=0, small=blank"
    assert format_fill_in(unreadable) == "space 3, sticky: main=0, small=?"


def test_dash_agreement_is_not_a_disagreement(toy):
    replace_in(toy / "charts" / "small.csv", "2,0,,0", "2,1,,-")
    report = cross_chart_report(load_source(toy))
    assert report.overlapping == 6
    assert report.disagreements == []


@pytest.mark.parametrize("mark", ["", "?"])
def test_blank_or_unreadable_is_not_an_overlap(toy, mark):
    replace_in(toy / "charts" / "small.csv", "2,0,,0", f"2,{mark},,0")
    report = cross_chart_report(load_source(toy))
    assert report.overlapping == 5
    assert [(d.space, d.property) for d in report.disagreements] == [(2, "very-sticky")]
    assert (2, "sticky") in [(f.space, f.property) for f in report.fill_in_candidates]


def test_disagreements_are_not_validation_problems(toy):
    assert cross_chart_report(load_source(toy)).disagreements
    assert problems_for(toy) == []


# --- CLI -------------------------------------------------------------------


def run_cli(sources_dir, *args):
    return main(["--sources-dir", str(sources_dir), *args])


def make_consistent(toy):
    replace_in(toy / "charts" / "small.csv", "2,0,,0", "2,1,,-")


def test_cli_ok_without_strict(toy, capsys):
    assert run_cli(toy.parent, "--source", "toy") == 0
    out = capsys.readouterr().out
    assert "Validation: OK" in out
    assert "2 disagreement(s)" in out
    assert "space 2, sticky: main=1, small=0" in out
    assert "Fill-in candidates (definite in one chart, blank or ? in another): 2 (use --fill-in to list)" in out
    assert "small=blank" not in out


def test_cli_lists_fill_in(toy, capsys):
    run_cli(toy.parent, "--source", "toy", "--fill-in")
    out = capsys.readouterr().out
    assert "space 2, wobbly: main=0, small=blank" in out
    assert "space 3, sticky: main=0, small=?" in out


def test_cli_strict_fails_on_disagreement(toy):
    assert run_cli(toy.parent, "--source", "toy", "--strict") == 1


def test_cli_strict_passes_when_consistent(toy):
    make_consistent(toy)
    assert run_cli(toy.parent, "--source", "toy", "--strict") == 0


def test_cli_fails_on_problems(toy, capsys):
    replace_in(toy / "spaces.yaml", "number: 3", "number: 2")
    assert run_cli(toy.parent, "--source", "toy") == 1
    assert "duplicate space number 2" in capsys.readouterr().out


def test_cli_unpopulated(tmp_path, capsys):
    (tmp_path / "index.yaml").write_text("- id: empty\n  kind: charts\n")
    src = tmp_path / "empty"
    src.mkdir()
    for name in ("properties.yaml", "spaces.yaml", "charts.yaml"):
        (src / name).write_text("[]\n")
    assert run_cli(tmp_path, "--source", "empty", "--strict") == 0
    assert "not yet populated" in capsys.readouterr().out


def test_cli_unpopulated_still_checks_bibliography(tmp_path, capsys):
    (tmp_path / "empty").mkdir()
    assert run_cli(tmp_path, "--source", "empty") == 1
    out = capsys.readouterr().out
    assert "not yet populated" in out
    assert "bibliography" in out


def test_cli_missing_source_dir(tmp_path, capsys):
    assert run_cli(tmp_path, "--source", "nope") == 1
    assert "does not exist" in capsys.readouterr().out


# --- unknown keys ------------------------------------------------------------


@pytest.mark.parametrize(
    "file, old, new, fragments",
    [
        ("properties.yaml", "summary: Not charted.", "summary: Not charted.\n  chart_label: F", ("'chart_label'",)),
        ("properties.yaml", "{section: \"1\", page: 3}", "{section: \"1\", page: 3, line: 2}", ("defined:", "'line'")),
        ("spaces.yaml", "page: 22,", "page: 22, pg: 22,", ("id='triple'", "'pg'")),
        ("charts.yaml", "complete: true", "complete: true\n  compete: true", ("id='main'", "'compete'")),
        ("charts.yaml", "{property: sticky, label: Sticky}", "{property: sticky, label: Sticky, width: 3}", ("column 'sticky'", "'width'")),
        ("charts.yaml", "{page: 31,", "{page: 31, side: R,", ("page_layout entry for page 31", "'side'")),
    ],
)
def test_unknown_keys_are_reported(toy, file, old, new, fragments):
    replace_in(toy / file, old, new)
    assert_one_problem(toy, file, "unknown field", *fragments)


def test_unknown_keys_do_not_drop_entry(toy):
    replace_in(toy / "spaces.yaml", "page: 22,", "page: 22, pg: 22,")
    assert 3 in {s.number for s in load_source(toy).spaces}


# --- row order ---------------------------------------------------------------


def test_rows_must_be_ascending(toy):
    replace_in(toy / "charts" / "small.csv", "1,1,1,1\n2,0,,0\n", "2,0,,0\n1,1,1,1\n")
    assert_one_problem(toy, "small.csv) line 3", "space 1 comes after space 2", "ascending")


def test_gaps_in_row_numbers_are_fine(toy):
    replace_in(toy / "charts" / "small.csv", "2,0,,0\n", "")
    assert problems_for(toy) == []
