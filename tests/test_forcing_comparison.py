"""Checks for comparisons in which both a rule and an actual counterexample matter."""

from dataclasses import replace
import json
from pathlib import Path

import pytest

from topology_by_example.content import Axiom, load_content
from topology_by_example.forcing_comparison import compare, format_comparison, witness_cover
from topology_by_example.forcing_discovery import FORCING_MODELS, main


def model(num, **values):
    return replace(FORCING_MODELS[0], number=num, id=num, short_name=num, values=values)


@pytest.fixture
def toy():
    content = load_content(Path(__file__).parent / "fixtures" / "content")
    for aid in ("ch", "gch"):
        content.axioms[aid] = Axiom(aid, aid, None, "", "", content.root)
    # The fixture has alpha → beta. Ask for its converse twice, then for
    # the weaker consequence gamma ∧ beta → alpha under another assumption.
    rule = content.theorems["alpha-implies-beta"]
    content.theorems["converse"] = replace(
        rule, id="converse", hypotheses=(("beta", True),), conclusion=("alpha", True), axioms=("ch",),
    )
    content.theorems["contrapositive"] = replace(
        rule, id="contrapositive", hypotheses=(("alpha", False),),
        conclusion=("beta", False), axioms=("ch",),
    )
    content.theorems["weaker"] = replace(
        rule, id="weaker", hypotheses=(("gamma", True), ("beta", True)),
        conclusion=("alpha", True), axioms=("gch",),
    )
    # Only s011 has beta without alpha. Treat just its alpha and beta as
    # verified. Its recorded gamma alone cannot provide a negative answer.
    space = content.spaces["s011"]
    space.requires = ("~ch",)
    for prop in ("alpha", "beta"):
        space.values[prop].status = "lean"
    content.spaces["pair"].args = ("s011", "s001")
    return content


def test_distinguish_witness_rule_and_unknown(toy):
    report = compare(toy, [model("a", ch="T"), model("b", ch="F"), model("c", ch="?")])
    key = "contrapositive"
    assert report["targets"][key]["pages"] == [key, "converse"]
    positive, negative, unknown = report["models"].values()
    assert set(positive["supported"]) == {key, "weaker"}
    assert not positive["conditional_spaces"]
    assert set(negative["conditional_spaces"]) == {"s011", "pair"}
    assert negative["counterexamples"] == {key: ["s011"]}
    assert negative["unknown"] == ["weaker"]
    assert not unknown["conditional_spaces"]
    assert unknown["unknown"] == [key, "weaker"]
    assert [p["disagreements"] for p in report["pairs"]] == [1, 0, 0]
    assert report["pairs"][0]["left_to_right"] == [key]
    assert "a vs b" in format_comparison(report)


def test_compare_cli_reports_both_directions_and_accepts_model_letters(toy, monkeypatch, capsys):
    monkeypatch.setattr("topology_by_example.forcing_discovery.load_content", lambda **kwargs: toy)
    assert main(["compare", "B", "1"]) == 0
    text = capsys.readouterr().out
    assert "B vs 1" in text
    assert "Assignments excluded in 1 and realised in B" in text
    assert "[s011]\n    ~alpha beta" in text
    assert main(["compare", "1", "B", "--format", "json"]) == 0
    report = json.loads(capsys.readouterr().out)
    assert report["pairs"][0]["left_to_right"] == ["contrapositive"]
    assert report["models"]["1"]["supported"]["contrapositive"]["rules"]
    with pytest.raises(SystemExit):
        main(["compare", "no-such-model"])
    assert "Unknown model" in capsys.readouterr().err


def test_contradictions_are_errors(toy):
    toy.spaces["s011"].requires = ()
    with pytest.raises(ValueError, match="s011|contrapositive"):
        compare(toy, [model("a", ch="T")])


def test_bounds_on_number_of_witnesses():
    choices = {"x": ["a", "b"], "y": ["a", "c"], "z": ["b", "c"]}
    result = witness_cover(list(choices), choices)
    # One pairwise disjoint list, but no space works for all three.
    assert result == {"cover": {"a": ["x", "y"], "b": ["z"]}, "disjoint": ["x"]}
    choices["x"] = ["a"]
    result = witness_cover(list(choices), choices)
    assert result["disjoint"] == ["x", "z"]
    assert len(result["cover"]) == 2
    assert all(s in choices[k] for s, keys in result["cover"].items() for k in keys)
