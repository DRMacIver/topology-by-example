"""The research lookup retrieves references, never silently proves a classification."""
from copy import deepcopy
import json
from pathlib import Path
import sys

import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
import literature_index as index


PROPS = {
    "P000001": {"name": "$T_0$", "aliases": ["T0"]},
    "P000003": {"name": "$T_2$", "aliases": ["Hausdorff", "shared name"]},
    "P000011": {"name": "Regular", "aliases": ["shared name"]},
}


def entry(**changes):
    return dict(id="test-one", source="test", unit="one", locator="p. 1, Theorem 1",
                kind="existence", title="Example", statement="A source assertion.",
                properties=["P000003"], requires=[], ensures=[], assumptions=[], conditions=[],
                mapping="complete", mapping_notes="", source_treatment="stated",
                primary_references=[], evidence="text-checked", evidence_notes="",
                review="unreviewed", **changes) if not changes else dict(entry(), **changes)


def parcel(entries=None):
    return dict(format=index.FORMAT, task="test", source="test", coverage=[dict(
        unit="one", title="Chapter one", locator="pp. 1–2", status="read", notes="")],
        entries=entries if entries is not None else [entry()], notes=[])


def test_names_ids_signs_and_ambiguous_aliases():
    assert index.parse_query("Hausdorff,~regular,P1", PROPS) == {"P000003", "~P000011", "P000001"}
    assert index.parse_query("T_0,!P3", PROPS) == {"P000001", "~P000003"}
    with pytest.raises(ValueError, match="ambiguous"):
        index.parse_query("shared name", PROPS)
    with pytest.raises(ValueError, match="both signs"):
        index.parse_query("T0,~P1", PROPS)
    with pytest.raises(ValueError, match="unknown"):
        index.parse_query("not a property", PROPS)


def test_witness_match_requires_every_query_literal():
    assert index.match(entry(), {"P000003"})["relation"] == "witness-lead"
    assert index.match(entry(), {"P000003", "P000011"})["relation"] == "related"
    assert index.match(entry(), {"~P000003"}) is None


def test_conditional_and_incomplete_mapping_are_never_erased():
    row = entry(assumptions=["CH"], conditions=["nonempty"], mapping="partial",
                evidence="needs-check", evidence_notes="Ambiguous cardinal bound.")
    result = index.match(row, {"P000003"})
    assert result["qualifications"] == dict(assumptions=["CH"], conditions=["nonempty"],
        mapping="partial", evidence="needs-check", review="unreviewed")
    assert "proved" not in result


def test_forbidden_conjunction_matches_only_when_fully_present():
    row = entry(kind="nonexistence", properties=["P000003", "~P000011"])
    assert index.match(row, {"P000003", "~P000011", "P000001"})["relation"] == "obstruction-lead"
    assert index.match(row, {"P000003"})["relation"] == "related"


def test_implication_orientation_and_missing_premise():
    row = entry(kind="implication", properties=[], requires=["P000003"], ensures=["P000011"])
    assert index.match(row, {"P000003", "~P000011"})["relation"] == "obstruction-lead"
    assert index.match(row, {"~P000003", "P000011"})["relation"] == "related"
    assert index.match(row, {"~P000011"}) is None
    assert index.match(row, {"P000003"})["relation"] == "consequence-lead"


def test_equivalence_checks_both_directions_but_does_not_chain_entries():
    row = entry(kind="equivalence", properties=[], requires=["P000003"], ensures=["P000011"])
    assert index.match(row, {"~P000003", "P000011"})["relation"] == "obstruction-lead"
    rules = [entry(kind="implication", properties=[], requires=["P000001"], ensures=["P000003"]),
             entry(id="two", kind="implication", properties=[], requires=["P000003"], ensures=["P000011"])]
    assert all(r["relation"] != "obstruction-lead"
               for r in index.search(rules, {"P000001", "~P000011"}))


def test_historical_questions_and_independence_remain_distinct():
    assert index.match(entry(kind="open-question"), {"P000003"})["relation"] == "historical-question"
    assert index.match(entry(kind="independence"), {"P000003"})["relation"] == "independence-reference"


@pytest.mark.parametrize("key,value,message", [
    ("properties", ["P999999"], "unknown literal"),
    ("properties", ["P000003", "~P000003"], "contradictory"),
    ("properties", ["P000003", "P000003"], "duplicate"),
    ("locator", "", "missing locator"),
    ("source", "different", "source differs"),
    ("unit", "unknown", "absent from coverage"),
    ("pdf_pages", [4, 2], "invalid PDF range"),
    ("evidence", "lean-verified", "invalid evidence"),
    ("evidence", "needs-check", "needs an explanation"),
    ("statement", "Read references/local-copy.pdf", "local reference paths"),
])
def test_invalid_records_are_rejected(key, value, message):
    data = parcel([entry(**{key: value})])
    assert any(message in error for error in index.validate_parcel(data, PROPS))


def test_load_checks_global_duplicates_and_preserves_source_coverage(tmp_path):
    data = parcel()
    (tmp_path / "one.json").write_text(json.dumps(data))
    parcels, entries = index.load_index(tmp_path, PROPS)
    assert index.statistics(parcels, entries)["coverage"] == {"read": 1}
    second = deepcopy(data)
    second["entries"][0]["id"] = "different-id"
    (tmp_path / "two.json").write_text(json.dumps(second))
    with pytest.raises(ValueError, match="duplicate coverage"):
        index.load_index(tmp_path, PROPS)


def test_text_and_source_filters_do_not_create_mathematical_matches():
    rows = [entry(), entry(id="two", source="other", statement="A named example.")]
    results = index.search(rows, set(), source="other", text="named")
    assert len(results) == 1 and results[0]["entry"]["id"] == "two"
    assert results[0]["relation"] == "related"


def test_witness_retrieval_expansion_is_explicit_and_does_not_mutate_claim():
    original = entry()
    def expand(literals):
        return set(literals) | {"P000001"}, [{"literal": "P000001", "source": "pi-base", "theorems": ["T1"]}]
    result = index.search([original], {"P000001"}, expand_witness=expand)[0]
    assert result["relation"] == "witness-lead"
    assert result["retrieval_inferences"][0]["source"] == "pi-base"
    assert result["entry"]["properties"] == ["P000003"]
    assert index.search([original], {"P000001"}) == []


def test_coverage_distinguishes_screened_missing_and_unavailable_units():
    plan = {"sources": {"test": [{"task": "test", "unit": "one"},
                                  {"task": "test", "unit": "two"}]}}
    data = parcel()
    report = index.coverage_report([data], plan)
    assert not report["complete"]
    assert report["sources"]["test"]["remaining"] == ["two"]
    data["coverage"].append(dict(unit="two", status="unavailable"))
    assert not index.coverage_report([data], plan)["complete"]
    data["coverage"][1]["status"] = "screened"
    assert index.coverage_report([data], plan)["complete"]
    data["task"] = "wrong-task"
    assert not index.coverage_report([data], plan)["complete"]


def test_text_output_preserves_review_and_mapping_cautions(tmp_path, monkeypatch, capsys):
    data = parcel([entry(review="needs-review", review_notes="A source disagreement.",
                         mapping_notes="The article bundles separation.")])
    (tmp_path / "one.json").write_text(json.dumps(data))
    monkeypatch.setattr(index, "vocabulary", lambda: PROPS)
    assert index.main(["find", "--index", str(tmp_path), "--direct", "--query", "Hausdorff"]) == 0
    output = capsys.readouterr().out
    assert "A source disagreement." in output
    assert "The article bundles separation." in output
    assert "needs-review" in output


def test_disputed_source_is_not_presented_as_a_witness_or_obstruction():
    row = entry(kind="implication", properties=[], requires=["P000003"],
                ensures=["P000011"], review="needs-review",
                review_notes="Missing separation convention.")
    assert index.match(row, {"P000003", "~P000011"})["relation"] == "uncertain-reference"


def test_entry_page_range_must_belong_to_covered_unit():
    data = parcel([entry(pdf_pages=[1, 3])])
    data["coverage"][0]["pdf_pages"] = [1, 2]
    assert any("outside covered unit" in error for error in index.validate_parcel(data, PROPS))
    data["coverage"][0]["pdf_pages"] = [1, 3]
    assert index.validate_parcel(data, PROPS) == []


@pytest.mark.parametrize("kind", ["implication", "equivalence"])
def test_unmapped_antecedent_is_not_treated_as_unconditional(kind):
    row = entry(kind=kind, properties=[], requires=[], ensures=["P000003"],
                mapping="partial", conditions=["An unindexed extra hypothesis."])
    result = index.match(row, {"~P000003"})
    assert result is None or "obstruction" not in result["relation"]
    assert index.match(row, {"P000003"})["relation"] != "consequence-lead"


def test_unmapped_extra_hypothesis_remains_a_qualified_lead():
    row = entry(kind="implication", properties=[], requires=["P000003"],
                ensures=["P000011"], mapping="partial", conditions=["An extra condition."])
    assert index.match(row, {"P000003", "~P000011"})["relation"] == "qualified-obstruction-lead"


@pytest.mark.integration
def test_repository_index_matches_its_complete_screening_plan():
    parcels, _ = index.load_index(index.DEFAULT_INDEX, index.vocabulary())
    plan = json.loads(index.DEFAULT_PLAN.read_text())
    assert index.coverage_report(parcels, plan)["complete"]
