"""Order inference, verification boundaries, and finite cardinal conventions."""
import pytest

from topology_by_example.cardinals import NS, deduce, read_computations
from topology_by_example.content import Content


def test_finite_sizes_are_not_floored():
    p = deduce(frozenset({"~subsingleton", "~at-least-three-points", "second-countable", "~t1"}))
    assert len(p.values) == 15
    assert p.values["size"].exact == "2"
    assert set(p.values["size"].proof.facts) == {"~subsingleton", "~at-least-three-points"}
    assert p.values["weight"].exact == "aleph0"
    assert p.values["pseudocharacter"].domain
    assert p.order.binary("finite")
    assert not p.order.binary("countably-infinite")
    assert p.order.binary("countable")


def test_only_infinite_when_just_countable_and_not_finite():
    assert deduce(frozenset({"countable"})).values["size"].exact is None
    assert deduce(frozenset({"countable", "~finite"})).values["size"].exact == "aleph0"


def test_two_sided_bounds_are_not_collapsed_by_ch():
    p = deduce(frozenset({"~first-countable", "weight-at-most-c"}))
    chi = p.values["character"]
    assert chi.exact is None
    assert chi.label("character") == "ℵ₁ ≤ χ ≤ 𝔠"
    assert set(chi.proof.facts) == {"~first-countable", "weight-at-most-c"}
    assert p.order.compare("aleph1", "c") == "≤"
    assert p.order.compare("aleph0", "character") == "<"
    assert p.order.compare("density", "character") == "?"


def test_composition_and_converse_bridges():
    p = deduce(frozenset({"separable", "first-countable", "t2", "t1"}))
    assert p.order.binary("cardinality-at-most-c")
    assert p.order.binary("countable-pi-weight")
    assert p.order.binary("second-countable") is None
    assert p.order.binary("gdelta-points")
    assert NS + "piWeight_le_of_density_piCharacter" in p.values["piWeight"].proof.results
    assert deduce(frozenset({"separable", "first-countable"})).order.binary("cardinality-at-most-c") is None


def test_direct_computations_and_discrete_space():
    p = deduce(frozenset({"discrete", "t1"}), (("size", "=", "power", "Example.size"),))
    for key in ["density", "cellularity", "spread", "extent", "lindelofDegree", "networkWeight"]:
        assert p.values[key].exact == "power"
        assert "Example.size" in p.values[key].proof.results
    assert p.order.binary("cardinality-c") is False
    assert p.order.binary("separable") is False


def test_vacuous_and_contradictory_values_are_rejected():
    with pytest.raises(ValueError, match="T₁"):
        deduce(frozenset(), (("pseudocharacter", "=", "aleph0", "Example.psi"),))
    with pytest.raises(ValueError, match="inconsistent"):
        deduce(frozenset({"second-countable", "~separable"}))
    with pytest.raises(ValueError, match="inconsistent"):
        deduce(frozenset({"~cardinality-c"}), (("size", "=", "c", "Example.size"),))
    unknown = deduce(frozenset())
    assert unknown.values["pseudocharacter"].domain
    assert unknown.values["density"].label("density") == "Currently unknown"


def test_bad_computation(tmp_path):
    (tmp_path / "cardinals.yaml").write_text("- [missing, size, '=', aleph1, X.size]")
    with pytest.raises(ValueError, match="missing"):
        read_computations(Content(tmp_path))


def test_successor_ceilings_and_unflooring():
    p = deduce(frozenset(), (("networkWeight", "=", "c", "Example.nw"),))
    assert p.values["size"].lower.term == "c"
    assert "Example.nw" in p.values["size"].proof.results
    q = deduce(frozenset(), (("density", "<", "aleph1", "Example.d"),))
    assert q.order.binary("separable")
    with pytest.raises(ValueError, match="inconsistent"):
        deduce(frozenset({"finite", "~finite"}))


def test_browser_comparisons():
    from pathlib import Path
    import subprocess

    from topology_by_example.site.jscheck import node

    if not node():
        pytest.skip("Node.js unavailable")
    source = Path(__file__).resolve().parents[1] / "src/topology_by_example/site/static/site.js"
    subprocess.run([node(), "-e", """
        const f = require(process.argv[1]).cardinalMatches;
        const assert = require('node:assert/strict');
        for (const [op, expected] of Object.entries({
          '<': '<', '≤': '<≤=', '=': '=', '≥': '=≥>', '>': '>', '': '<≤=≥>?'
        })) {
          assert.equal(Array.from('<≤=≥>?').filter(x => f(x, op)).join(''), expected);
        }
    """, str(source)], check=True)


def test_continuum_hypotheses_and_provenance():
    bounds = {"~first-countable", "weight-at-most-c"}
    assert deduce(frozenset(bounds)).values["character"].exact is None
    p = deduce(frozenset(bounds | {"@ch"}))
    assert p.values["character"].exact == "aleph1"
    assert p.values["character"].proof.axioms == ("ch",)
    assert not p.values["density"].proof.axioms or p.values["density"].upper.term == "aleph1"
    assert p.order.binary("density-at-most-c")
    q = deduce(frozenset({"~@ch", "cardinality-aleph-one"}))
    assert q.order.binary("cardinality-less-than-c")
    assert q.order.paths["aleph1", "c"][1].axioms == ("~ch",)
    assert deduce(frozenset({"cardinality-aleph-one"})).order.binary("cardinality-less-than-c") is None
    with pytest.raises(ValueError, match="inconsistent"):
        deduce(frozenset({"@ch", "~@ch"}))
