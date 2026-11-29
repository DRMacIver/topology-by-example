import pytest

from topology_by_example.sources import (
    CellStatus,
    ChartCell,
    ChartColumn,
    Definition,
    PageLayout,
    load_source,
)


def test_loads_toy_source(toy):
    s = load_source(toy)
    assert s.problems == []
    assert s.missing_files == []
    assert not s.is_empty
    assert s.bibliography_ids == {"toy"}
    assert [p.id for p in s.properties] == ["wobbly", "sticky", "very-sticky", "fuzzy"]
    wobbly = s.properties[0]
    assert wobbly.aliases == ("W",)
    assert wobbly.defined == Definition(section="1", page=3)
    assert s.properties[3].defined is None
    assert [sp.number for sp in s.spaces] == [1, 2, 3, 4]
    assert s.spaces[2].notes == "Toy."
    main, small = s.charts
    assert main.pages == (30, 31)
    assert main.columns[2] == ChartColumn(property="very-sticky", label="S+")
    assert main.property_ids == ("wobbly", "sticky", "very-sticky")
    assert small.columns[0].label == "Sticky"
    assert main.complete and not small.complete
    assert main.page_layout[0] == PageLayout(page=30, rows=(1, 2), columns=("wobbly", "very-sticky"))
    assert small.page_layout == ()
    assert main.header == ("space", "wobbly", "sticky", "very-sticky")
    assert main.file_exists
    assert [r.space for r in main.rows] == ["1", "2", "3", "4"]


def test_blank_row_is_kept(toy):
    main = load_source(toy).charts[0]
    assert main.rows[3].cells == ("", "", "")


def test_charts_for_property(toy):
    s = load_source(toy)
    assert s.charts_for_property() == {
        "wobbly": ["main", "small"],
        "sticky": ["main", "small"],
        "very-sticky": ["main", "small"],
        "fuzzy": [],
    }


def test_long_form(toy):
    main = load_source(toy).charts[0]
    cells = {(c.space, c.property): c for c in main.long_form()}
    assert len(cells) == 12
    assert cells[(1, "wobbly")] == ChartCell(1, "wobbly", "1", CellStatus.HAS)
    assert cells[(1, "wobbly")].value is True
    assert cells[(3, "sticky")].value is False
    assert cells[(3, "sticky")].status is CellStatus.LACKS


@pytest.mark.parametrize(
    "key, mark, status",
    [
        ((2, "very-sticky"), "-", CellStatus.INAPPLICABLE),
        ((3, "very-sticky"), "?", CellStatus.UNREADABLE),
        ((4, "wobbly"), "", CellStatus.BLANK),
    ],
)
def test_long_form_non_values(toy, key, mark, status):
    main = load_source(toy).charts[0]
    cell = {(c.space, c.property): c for c in main.long_form()}[key]
    assert cell.mark == mark
    assert cell.status is status
    assert cell.value is None
    assert cell.definite is (mark == "-")


def test_long_form_skips_bad_cells(toy):
    (toy / "charts" / "small.csv").write_text("space,sticky,wobbly,very-sticky\nx,1,1,1\n2,X,0,2\n")
    small = load_source(toy).charts[1]
    assert small.long_form() == [ChartCell(2, "wobbly", "0", CellStatus.LACKS)]


def test_missing_files_are_empty(tmp_path):
    s = load_source(tmp_path)
    assert s.is_empty
    assert s.problems == []
    assert sorted(s.missing_files) == ["charts.yaml", "properties.yaml", "spaces.yaml"]


def test_empty_lists_are_empty(tmp_path):
    for name in ("properties.yaml", "spaces.yaml", "charts.yaml"):
        (tmp_path / name).write_text("# header comment\n[]\n")
    s = load_source(tmp_path)
    assert s.is_empty
    assert s.missing_files == []


def test_missing_directory(tmp_path):
    s = load_source(tmp_path / "nope")
    assert not s.is_empty
    assert "does not exist" in s.problems[0]


def test_missing_bibliography(tmp_path):
    (tmp_path / "src").mkdir()
    assert load_source(tmp_path / "src").bibliography_ids is None


def test_bibliography_tolerates_odd_entries(toy):
    (toy.parent / "index.yaml").write_text("- {id: toy, sbn: '123'}\n- not a mapping\n- {title: no id}\n")
    s = load_source(toy)
    assert s.bibliography_ids == {"toy"}
    assert s.problems == []


def test_malformed_entries_recorded_not_raised(toy):
    (toy / "spaces.yaml").write_text(
        "- {number: 1, id: point, name: P, page: 1}\n"
        "- {number: two, id: pair, name: P, page: 2}\n"
        "- {id: triple, name: T, page: 3}\n"
        "- just a string\n"
    )
    s = load_source(toy)
    assert [sp.number for sp in s.spaces] == [1]
    assert len(s.problems) == 3
    assert any("'number' should be int" in p for p in s.problems)
    assert any("missing required field 'number'" in p for p in s.problems)
    assert any("not a mapping" in p for p in s.problems)


@pytest.mark.parametrize(
    "old, new, fragment",
    [
        ("- {property: sticky, label: Sticky}", "- sticky", "each column should be a mapping"),
        ("- {property: sticky, label: Sticky}", "- {property: sticky}", "missing required field 'label'"),
        ("complete: true", "complete: yes please", "'complete' should be bool"),
        ("rows: [1, 2]", "rows: [1]", "two-element list"),
        ("columns: [wobbly, very-sticky]}\n    - {page: 31", "columns: wobbly}\n    - {page: 31", "two-element list"),
        ("{page: 30,", "{page: thirty,", "'page' should be int"),
    ],
)
def test_malformed_chart_entries(toy, old, new, fragment):
    path = toy / "charts.yaml"
    text = path.read_text()
    assert old in text
    path.write_text(text.replace(old, new, 1))
    s = load_source(toy)
    assert any(fragment in p for p in s.problems), s.problems


def test_invalid_yaml_recorded(toy):
    (toy / "properties.yaml").write_text("- id: [unclosed\n")
    s = load_source(toy)
    assert any("invalid YAML" in p for p in s.problems)


def test_top_level_not_list(toy):
    (toy / "charts.yaml").write_text("id: main\n")
    s = load_source(toy)
    assert any("top level should be a list" in p for p in s.problems)
