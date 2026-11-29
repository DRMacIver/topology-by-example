import pytest

from topology_by_example.check import main
from topology_by_example.sources import KnownInconsistency, load_source
from topology_by_example.validate import classify_disagreements, validate

# The toy fixture has two disagreements:
#   space 2, sticky:      main=1, small=0
#   space 2, very-sticky: main=-, small=0
KNOWN = """\
- space: 2
  property: sticky
  marks: {main: "1", small: "0"}
  note: Printed this way.
- space: 2
  property: very-sticky
  marks: {main: "-", small: "0"}
  note: Also printed this way.
"""


def write_known(toy, text=KNOWN):
    (toy / "known_inconsistencies.yaml").write_text(text)


def problems(toy):
    return validate(load_source(toy))


def test_absent_file_is_fine(toy):
    s = load_source(toy)
    assert s.known_inconsistencies == []
    assert s.missing_files == []


def test_loads(toy):
    write_known(toy)
    s = load_source(toy)
    assert s.known_inconsistencies[0] == KnownInconsistency(2, "sticky", {"main": "1", "small": "0"}, "Printed this way.")
    assert problems(toy) == []


def test_all_known(toy):
    write_known(toy)
    status = classify_disagreements(load_source(toy))
    assert status.ok
    assert [(d.space, d.property) for d, _ in status.known] == [(2, "sticky"), (2, "very-sticky")]
    assert status.unexpected == [] and status.stale == []


def test_unlisted_disagreement_is_unexpected(toy):
    write_known(toy, KNOWN.split("- space: 2\n  property: very-sticky")[0])
    status = classify_disagreements(load_source(toy))
    assert not status.ok
    assert [(d.space, d.property) for d in status.unexpected] == [(2, "very-sticky")]


def test_listed_but_resolved_is_stale(toy):
    write_known(toy)
    csv = toy / "charts" / "small.csv"
    csv.write_text(csv.read_text().replace("2,0,,0", "2,1,,0"))
    status = classify_disagreements(load_source(toy))
    assert [(k.space, k.property) for k in status.stale] == [(2, "sticky")]
    assert status.unexpected == []
    assert not status.ok


def test_listed_with_different_marks_is_both(toy):
    write_known(toy, KNOWN.replace('marks: {main: "1", small: "0"}', 'marks: {main: "0", small: "1"}'))
    status = classify_disagreements(load_source(toy))
    assert [(d.space, d.property) for d in status.unexpected] == [(2, "sticky")]
    assert [(k.space, k.property) for k in status.stale] == [(2, "sticky")]


@pytest.mark.parametrize(
    "old, new, fragment",
    [
        ("- space: 2\n  property: sticky", "- space: 9\n  property: sticky", "space 9 is not in spaces.yaml"),
        ("property: sticky", "property: stickyy", "'stickyy' is not a known property id"),
        ('{main: "1", small: "0"}', '{main: "1", big: "0"}', "'big' is not a chart id"),
        ('{main: "1", small: "0"}', '{main: "1", small: "?"}', "not a definite mark"),
        ('{main: "1", small: "0"}', '{main: "1", small: "1"}', "do not describe a disagreement"),
        ('{main: "1", small: "0"}', '{main: "1"}', "do not describe a disagreement"),
        ("note: Printed this way.", "note: ''", "empty note"),
        ("note: Printed this way.", "note: x\n  page: 3", "unknown field(s) 'page'"),
        ("  note: Printed this way.\n", "", "missing required field 'note'"),
        ('{main: "1", small: "0"}', "{main: 1, small: 0}", "should map chart ids to marks (strings)"),
        ("property: very-sticky", "property: sticky", "listed more than once"),
    ],
)
def test_schema_problems(toy, old, new, fragment):
    assert old in KNOWN
    write_known(toy, KNOWN.replace(old, new, 1))
    found = problems(toy)
    assert any(fragment in p and "known_inconsistencies.yaml" in p for p in found), found


def test_property_must_be_column_of_named_chart(toy):
    # fuzzy is a known property but not a column of any chart.
    write_known(toy, KNOWN + '- space: 1\n  property: fuzzy\n  marks: {main: "1", small: "0"}\n  note: n\n')
    assert any("'fuzzy' is not a column of chart 'main'" in p for p in problems(toy))


def run(toy, *args):
    return main(["--sources-dir", str(toy.parent), "--source", "toy", *args])


def test_cli_strict_passes_when_all_known(toy, capsys):
    write_known(toy)
    assert run(toy, "--strict") == 0
    out = capsys.readouterr().out
    assert "known (as printed; known_inconsistencies.yaml): 2" in out
    assert "unexpected: 0" in out
    assert "[Printed this way.]" in out


def test_cli_strict_fails_on_unexpected(toy, capsys):
    assert run(toy, "--strict") == 1
    assert run(toy) == 0
    assert "unexpected: 2" in capsys.readouterr().out


def test_cli_strict_fails_on_stale(toy, capsys):
    write_known(toy, KNOWN + '- space: 1\n  property: sticky\n  marks: {main: "1", small: "0"}\n  note: n\n')
    assert run(toy, "--strict") == 1
    out = capsys.readouterr().out
    assert "no longer occurring as listed: 1" in out
    assert "space 1, sticky: main=1, small=0" in out
