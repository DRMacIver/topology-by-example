"""Order inference, verification boundaries, and finite cardinal conventions."""
import re
from pathlib import Path

import pytest

from topology_by_example.cardinals import BRIDGES, FUNCTIONS, NS, RELATIONAL_CARDINAL_LAWS, deduce, read_computations
from topology_by_example.content import Content

LEAN = Path(__file__).resolve().parents[1] / "lean"


def test_finite_sizes_are_not_floored():
    p = deduce(frozenset({"~subsingleton", "~at-least-three-points", "second-countable", "~t1"}))
    assert p.values.keys() == FUNCTIONS.keys()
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


def test_counting_open_families():
    topology = deduce(frozenset({"countably-many-open-sets"}))
    assert topology.order.binary("second-countable")
    assert topology.order.binary("countably-many-regular-open-sets")
    assert topology.order.binary("countably-many-clopen-sets")
    assert topology.order.binary("countable") is None
    assert deduce(frozenset({"countably-many-open-sets", "t0"})).order.binary("countable")
    clopens = deduce(frozenset({"zero-dimensional", "countably-many-clopen-sets"}))
    assert clopens.order.binary("second-countable")
    assert clopens.order.binary("countably-many-open-sets") is None
    compact = deduce(frozenset({"compact", "countable-k-network"}))
    assert compact.order.binary("countably-many-clopen-sets")
    assert compact.order.binary("countably-many-regular-open-sets") is None
    assert deduce(frozenset({"countable-k-network", "noetherian"})).order.binary("countably-many-open-sets")


def test_open_set_counts_on_chains():
    base = frozenset({"hereditarily-connected", "countable"})
    assert deduce(base).values["openSetCount"].exact is None
    assert deduce(base | {"quasi-sober"}).values["openSetCount"].exact == "aleph0"
    chain = base | {"alexandrov", "t0"}
    assert deduce(chain).values["openSetCount"].exact is None
    assert deduce(chain | {"fixed-point-property"}).values["openSetCount"].exact == "aleph0"
    assert deduce(chain | {"~scott"}).values["openSetCount"].exact is None
    assert deduce(chain | {"homogeneous", "~scott"}).values["openSetCount"].exact == "c"


def test_star_degree_bounds_and_guards():
    p = deduce(frozenset({"t1", "countable-extent"}))
    assert p.order.binary("strongly-star-lindelof") is True
    assert p.order.binary("star-lindelof") is True
    assert p.order.binary("lindelof") is None
    assert deduce(frozenset({"countable-extent"})).order.binary("strongly-star-lindelof") is None
    p = deduce(frozenset({"collectionwise-hausdorff", "strongly-star-lindelof"}))
    assert p.order.binary("countable-extent") is True
    p = deduce(frozenset({"star-lindelof", "fully-t4"}))
    assert p.order.binary("lindelof") is True
    assert deduce(frozenset({"weakly-lindelof"})).order.binary("star-lindelof") is True


def test_multiplicity_bounds():
    for basis, small in (
        ("point-countable-base", "separable"),
        ("sigma-disjoint-base", "countable-chain-condition"),
        ("sigma-locally-countable-base", "weakly-lindelof"),
    ):
        assert deduce(frozenset({basis, small})).order.binary("second-countable") is True
        assert deduce(frozenset({basis})).order.binary("second-countable") is None


def test_nodec_covering_degrees():
    p = deduce(frozenset({"weakly-lindelof", "countable-extent", "nodec"}))
    assert p.order.binary("lindelof")
    assert p.order.compare("hereditaryLindelof", "spread") == "="
    assert deduce(frozenset({"countable-spread", "nodec"})).order.binary("hereditarily-lindelof")
    assert deduce(frozenset({"weakly-lindelof", "countable-extent"})).order.binary("lindelof") is None


def test_isolated_points_and_nodec_bounds():
    inputs = {"dense-isolated-points", "countable-chain-condition", "countable-tightness"}
    p = deduce(frozenset(inputs))
    assert p.order.binary("countable-pi-weight")
    assert p.order.binary("countable-pi-character")
    inputs = {"nodec", "countable-extent", "countable-chain-condition"}
    assert deduce(frozenset(inputs)).order.binary("countable-spread")
    for missing in inputs:
        assert deduce(frozenset(inputs - {missing})).order.binary("countable-spread") is None
    inputs = {"t-d", "nodec", "countable-extent", "resolvable"}
    assert deduce(frozenset(inputs)).order.binary("countable-spread")


def test_crowded_nodec_bound_needs_a_negative_fact():
    inputs = {"t0", "nodec", "countable-extent"}
    assert deduce(frozenset(inputs)).order.binary("countable-spread") is None
    for sign, result in [("~", True), ("", None)]:
        p = deduce(frozenset(inputs | {sign + "has-isolated-point"}))
        assert p.order.binary("countable-spread") is result
    assert deduce(frozenset({"van-douwen-d-space", "countable-extent"})).order.binary("lindelof")


def test_weak_and_almost_degrees_remain_distinct():
    p = deduce(frozenset({"countable-chain-condition"}))
    assert p.order.binary("weakly-lindelof")
    assert p.order.binary("almost-lindelof") is None
    assert p.order.binary("lindelof") is None
    assert deduce(frozenset({"regular", "almost-lindelof"})).order.binary("lindelof")
    assert deduce(frozenset({"paracompact", "weakly-lindelof"})).order.binary("lindelof")
    assert deduce(frozenset({"weakly-lindelof", "sigma-locally-finite-base"})).order.binary("second-countable")
    assert deduce(frozenset({"lindelof", "sigma-locally-finite-k-network"})).order.binary("countable-k-network")
    assert not deduce(frozenset({"regular", "~lindelof"})).order.binary("almost-lindelof")


def test_cover_and_network_bounds_keep_their_hypotheses():
    p = deduce(frozenset({"sigma-compact"}))
    assert p.order.binary("omega-lindelof") is True
    assert p.order.binary("hemicompact") is None
    assert p.order.binary("k-lindelof") is None
    p = deduce(frozenset({"weakly-locally-compact", "lindelof"}))
    assert p.order.binary("hemicompact") is True
    assert p.order.binary("k-lindelof") is True
    assert set(p.values["compactCofinality"].proof.facts) == {"lindelof", "weakly-locally-compact"}
    p = deduce(frozenset({"countable-k-network"}))
    assert p.order.binary("countable-network") is True
    assert p.order.binary("k-lindelof") is True
    assert p.order.binary("second-countable") is None
    assert deduce(frozenset({"countable-k-network", "locally-compact"})).order.binary("second-countable")


def test_compact_cover_negative_bridge_and_unbounded_cardinals():
    p = deduce(frozenset({"~countable", "anticompact"}))
    assert p.order.binary("sigma-compact") is False
    assert p.order.binary("hemicompact") is False
    assert p.order.compare("compactCofinality", "compactCoveringNumber") == "="
    assert p.order.compare("omegaLindelofDegree", "kLindelofDegree") == "="
    assert p.order.compare("networkWeight", "kNetworkWeight") == "="
    assert p.order.binary("omega-lindelof") is None
    with pytest.raises(ValueError, match="inconsistent cardinal bounds"):
        deduce(frozenset({"~sigma-compact", "hemicompact"}))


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


def test_separation_domains():
    from topology_by_example.cardinals import Rule, deduce_reference

    rule = Rule("weight", "2^max(aleph0,closedPseudocharacter)", "Test", needs=(("pseudocharacter", "c"),))
    assert set(rule.required_properties) == {"t1", "t2"}
    for infer in (deduce, deduce_reference):
        with pytest.raises(ValueError, match="T₂"):
            infer(frozenset({"t1"}), (("closedPseudocharacter", "=", "aleph0", "Example.psic"),))
        with pytest.raises(ValueError, match="functionally Hausdorff"):
            infer(frozenset({"t1", "t2", "urysohn"}), (("iWeight", "=", "aleph0", "Example.iw"),))
        compact = infer(frozenset({"t1", "t2", "urysohn", "functionally-hausdorff",
                                   "compact", "gdelta-diagonal"}))
        for key in ("weight", "networkWeight", "iWeight", "regularDiagonalDegree", "diagonalDegree"):
            assert compact.values[key].exact == "aleph0"
        assert compact.order.binary("separable-compression")
        p = infer(frozenset({"t1", "~t2", "first-countable"}))
        assert p.values["pseudocharacter"].exact == "aleph0"
        assert p.values["closedPseudocharacter"].domain == "Undefined outside T₂"
        assert p.values["iWeight"].domain == "Functional Hausdorffness unknown"
        assert infer(frozenset({"~functionally-hausdorff"})).values["iWeight"].domain == (
            "Undefined outside functionally Hausdorff spaces")
        assert p.order.binary("countable-closed-pseudocharacter") is None
        q = infer(frozenset({"t1", "t2", "lindelof", "gdelta-points"}))
        assert q.order.binary("countable-closed-pseudocharacter")
        assert NS + "closedPseudocharacter_le_of_bounds" in q.values["closedPseudocharacter"].proof.results
        assert "t2" in q.values["closedPseudocharacter"].proof.facts
        a = infer(frozenset({"regular", "almost-hereditarily-lindelof"}))
        assert a.values["hereditaryLindelof"].exact == "aleph0"
        assert a.order.binary("countable-chain-condition")


def test_bad_computation(tmp_path):
    (tmp_path / "cardinals.yaml").write_text("- [missing, size, '=', aleph1, X.size]")
    with pytest.raises(ValueError, match="missing"):
        read_computations(Content(tmp_path))


def test_conditional_computation_passes_space_hypotheses(tmp_path):
    from topology_by_example import catalogue
    from topology_by_example.cardinals import direct_values
    from topology_by_example.content import Axiom, Property, Space

    c = Content(tmp_path)
    for key in ["ch", "tree-hyp"]:
        c.axioms[key] = Axiom(key, key, None, "", "", tmp_path, lean="P")
    c.spaces["base"] = Space("base", "B", (), {}, None, (), ("ch",), None, "", tmp_path)
    c.spaces["sub"] = Space("sub", "S", (), {}, "op", ("base",), ("~tree-hyp",),
                            {"type": "Example.S"}, "", tmp_path)
    for pid in ["second-countable", "weight-at-most-c"]:
        c.properties[pid] = Property(pid, pid, (), {}, "Q", "", tmp_path)
    (tmp_path / "cardinals.yaml").write_text("- [sub, weight, '=', c, Example.weight]")
    direct_values(c)
    args = ["required_pos_ch", "required_neg_tree_2d_hyp"]
    value = c.spaces["sub"].values
    assert value["second-countable"].lean == "Example.weight"
    term = f"(Example.weight {' '.join(args)})"
    assert term + ".ge" in value["second-countable"].lean_proof
    assert term + ".le" in value["weight-at-most-c"].lean_proof
    claim = next(catalogue.computation_claims(c))
    assert claim["label"] == "sub/weight/c"
    assert claim["proof"] == "Example.weight"
    assert claim["args"] == args
    assert [v[1] for v in claim["vars"]] == args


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


def test_partial_order_on_symbolic_parameters():
    p = deduce(frozenset(), (("density", "=", "dominating", "X.d"),))
    assert p.values["density"].exact == "dominating"
    assert p.order.compare("dominating", "sepCountable") == "?"
    assert p.order.compare("dominating", "c") == "≤"
    assert p.order.compare("dominatingReal", "c") == ">"
    assert p.order.compare("dominatingReal", "power") == "≤"
    assert p.order.compare("uniformWeight", "powerOne") == "≤"
    assert p.order.compare("boundingStar", "dominating") == "≤"
    assert p.order.compare("boundingStar", "densityZeroCof") == "≤"
    assert p.order.compare("densityZeroCof", "c") == "≤"
    assert p.order.compare("ordinalFanCof", "powerOne") == "≤"
    assert p.order.compare("ordinalFanCof", "c") == "?"
    assert p.order.compare("uniformCharacter", "uniformWeight") == "≤"
    assert p.order.compare("power", "doublePowerOne") == "≤"
    assert p.order.compare("powerOne", "power") == "≤"
    assert p.order.compare("aleph2", "c") == "?"
    assert p.order.compare("aleph2", "succC") == "≤"
    assert p.order.compare("succC", "powerOne") == "?"
    assert p.order.compare("powerOne", "doublePowerOne") == "<"
    assert p.order.compare("c", "doublePower") == "<"
    assert p.order.binary("density-at-most-c") is True
    assert p.order.binary("separable") is False


def test_tower_compactum_bounds():
    p = deduce(frozenset({"t1"}), (
        ("size", "=", "c", "X.cardinality"),
        ("density", "=", "tower", "X.density"),
        ("weight", "=", "tower", "X.weight"),
    ))
    assert p.order.compare("aleph1", "tower") == "≤"
    assert p.order.compare("tower", "bounding") == "≤"
    assert p.order.compare("bounding", "dominating") == "≤"
    assert p.order.compare("density", "size") == "≤"
    assert p.order.binary("separable") is False
    assert p.order.binary("weight-at-most-c") is True
    assert p.values["density"].exact == "tower"


def test_first_singular_and_successor():
    p = deduce(frozenset({"t1"}), (
        ("size", "=", "alephOmegaSucc", "X.size"),
        ("tightness", "=", "alephOmega", "X.tightness"),
    ))
    assert p.order.compare("aleph2", "tightness") == "<"
    assert p.order.compare("tightness", "size") == "<"
    assert p.order.compare("tightness", "c") == "?"
    assert p.order.compare("size", "c") == "?"
    assert p.order.binary("countable-tightness") is False
    assert p.order.binary("cardinality-aleph-one") is False
    assert p.values["size"].exact == "alephOmegaSucc"
    assert p.values["tightness"].exact == "alephOmega"
    q = deduce(frozenset(), (("alephOmega", "<", "density", "X.large"),))
    assert q.order.compare("alephOmegaSucc", "density") == "≤"


@pytest.mark.parametrize("size", ["aleph2", "alephOmega", "alephOmegaSucc", "powerOne"])
def test_direct_size_above_aleph_one(tmp_path, size):
    from topology_by_example.cardinals import direct_values
    from topology_by_example.content import Property, Space

    c = Content(tmp_path)
    c.spaces["x"] = Space("x", "X", (), {}, None, (), (), {"type": "X"}, "", tmp_path)
    pid = "cardinality-aleph-one"
    c.properties[pid] = Property(pid, pid, (), {}, "Q", "", tmp_path)
    (tmp_path / "cardinals.yaml").write_text(f"- [x, size, '=', {size}, X.size]")
    direct_values(c)
    v = c.spaces["x"].values[pid]
    assert v.bool_value is False
    assert v.lean == "X.size"
    assert "X.size.symm" in v.lean_proof


def test_powers_and_successors_under_ch():
    p = deduce(frozenset({"@ch"}), (("density", "=", "dominating", "X.d"),))
    assert p.values["density"].exact == "aleph1"
    assert p.values["density"].proof.axioms == ("ch",)
    for a, b in [("cofContinuum", "aleph1"), ("aleph2", "succC"),
                 ("powerOne", "power"), ("doublePowerOne", "doublePower")]:
        assert p.order.compare(a, b) == "="
        assert "ch" in (p.order.paths[a, b][1] + p.order.paths[b, a][1]).axioms
    q = deduce(frozenset({"~@ch"}))
    assert q.order.compare("aleph2", "c") == "≤"
    assert q.order.compare("aleph2", "succC") == "<"
    assert q.order.compare("powerOne", "power") == "≤"


def test_conditional_rules_require_all_hypotheses():
    for missing in ("compact", "t2"):
        p = deduce(frozenset({"compact", "t2", "t1"} - {missing}))
        assert p.order.compare("weight", "networkWeight") != "="
        assert p.order.compare("character", "pseudocharacter") != "="
    p = deduce(frozenset({"compact", "t2", "t1"}))
    assert p.order.compare("weight", "networkWeight") == "="
    assert p.order.compare("character", "pseudocharacter") == "="
    assert set(p.order.paths["weight", "networkWeight"][1].facts) == {"compact", "t2"}
    p = deduce(frozenset({"scattered", "countable-tightness"}))
    assert p.order.binary("countable-pi-character")
    assert p.order.compare("spread", "hereditaryDensity") == "="


def test_finite_page_startup():
    """A finite calculator shares the profile controls' styling but has no order table."""
    from pathlib import Path
    import subprocess

    from topology_by_example.site.jscheck import node

    if not node():
        pytest.skip("Node.js unavailable")
    source = Path(__file__).resolve().parents[1] / "src/topology_by_example/site/static/site.js"
    subprocess.run([node(), "-e", """
        const assert = require('node:assert/strict');
        const values = {n:47, r:47, a:6, b:42, q:45, e:42};
        const output = {}, handlers = {};
        const form = {
          id: 'finite-test',
          elements: {namedItem: k => ({valueAsNumber: values[k]})},
          querySelector: () => output,
          addEventListener: (name, fn) => { handlers[name] = fn; }
        };
        global.window = {addEventListener() {}};
        global.location = {hash: ''};
        global.document = {
          querySelectorAll: s => ['#finite-test', '.profile-controls'].includes(s) ? [form] : [],
          querySelector: () => null, getElementById: () => null, addEventListener() {}
        };
        require(process.argv[1]);
        assert.ok(output.textContent && !output.textContent.startsWith('Impossible.'));
        values.n = values.r = 46;
        handlers.input();
        assert.match(output.textContent, /^Impossible/);
    """, str(source)], check=True)


def test_finite_calculator():
    from pathlib import Path
    import subprocess

    from topology_by_example.site.jscheck import node

    if not node():
        pytest.skip("Node.js unavailable")
    source = Path(__file__).resolve().parents[1] / "src/topology_by_example/site/static/site.js"
    subprocess.run([node(), "-e", """
        const f = require(process.argv[1]).finiteRealisation;
        const assert = require('node:assert/strict');
        for (let n = 0; n < 8; ++n) for (let r = 0; r < 8; ++r)
          for (let a = 0; a < 6; ++a) for (let b = 0; b < 6; ++b)
          for (let q = 0; q < 6; ++q) for (let e = 0; e < 6; ++e) {
            const possible = n === 0 ? r+a+b+q+e === 0 :
              a>0 && b>0 && a<=q && b<=q && q+(a<q?1:0)+(b<q?1:0)<=r &&
              e<=b && r+(b-e)<=n && (n<=r || b<r || e<b);
            assert.equal(f(n,r,a,b,q,e).possible, possible);
          }
        assert.equal(f(47,47,6,42,45,42).possible, true);
        assert.equal(f(46,46,6,42,45,42).possible, false);
        assert.equal(f(49,47,6,42,45,40).possible, true);
        assert.equal(f(48,47,6,42,45,40).possible, false);
        assert.equal(f(6,5,5,5,5,5).possible, false);
        assert.equal(f(NaN,0,0,0,0,0).possible, undefined);
    """, str(source)], check=True)


def test_cited_theorems_are_declared_in_the_module_given():
    """An emitted proof imports just the given modules, so each must declare the theorem cited."""
    from topology_by_example.query_kb import _make_mod_resolver

    modules_for, _ = _make_mod_resolver()
    cited = [(law.id, law.lean, [law.lean_module]) for law in RELATIONAL_CARDINAL_LAWS]
    cited += [(prop, bridge.proof, modules_for(bridge.proof)) for prop, bridge in BRIDGES.items()]
    missing = []
    for source, text, modules in cited:
        for theorem in re.findall(r"TopologyByExample\.[\w.]*\w", text):
            name = re.sub(r"\.(mpr?|symm|trans|le|ge)$", "", theorem).rsplit(".", 1)[1]
            declaration = re.compile(rf"^(?:protected )?(?:theorem|lemma) (?:\w+\.)*{re.escape(name)}\b", re.M)
            files = [LEAN / (module.replace(".", "/") + ".lean") for module in modules if module]
            if not any(declaration.search(f.read_text(encoding="utf-8")) for f in files):
                missing.append((source, theorem, modules))
    assert not missing


def test_order_is_the_closure_of_what_was_added():
    """Each comparison an order holds has the proof that joining its parts one by one gives, also
    where it is added after others were read, with the same proof object, or closes a cycle."""
    import random

    from topology_by_example.cardinals import Order, Trail

    def joined(*trails):
        return Trail(*(tuple(dict.fromkeys(x for t in trails for x in getattr(t, part)))
                       for part in ("facts", "results", "axioms")))

    class Plain:
        def __init__(self, order):
            self.paths = dict(order.paths)

        def add(self, a, b, proof, strict):
            paths = self.paths
            if (a, b) in paths and (paths[a, b][0] or not strict):
                return
            if (b, a) in paths and (strict or paths[b, a][0]):
                raise ValueError
            for x, px in [(x, p) for (x, y), p in paths.items() if y == a]:
                for y, py in [(y, p) for (x_, y), p in paths.items() if x_ == b]:
                    is_strict = strict or px[0] or py[0]
                    if (x, y) not in paths or (is_strict and not paths[x, y][0]):
                        paths[x, y] = is_strict, joined(px[1], proof, py[1])

    rng = random.Random(20261222)
    refused = 0
    for _ in range(150):
        order = Order()
        plain = Plain(order)
        names = rng.sample(sorted({a for a, _ in order.paths}), 7)
        proofs = [Trail()] + [Trail(tuple(rng.sample("pqrstu", rng.randint(0, 3))), tuple(rng.sample("RST", rng.randint(0, 3))),
                                    tuple(rng.sample("AB", rng.randint(0, 2)))) for _ in range(5)]
        for _ in range(rng.randint(1, 25)):
            (a, b), proof, strict = rng.sample(names, 2), rng.choice(proofs), rng.random() < 0.3
            errors = []
            for which in (order, plain):
                try:
                    which.add(a, b, proof, strict)
                except ValueError:
                    errors.append(which)
            assert errors in ([], [order, plain])
            refused += bool(errors)
            if rng.random() < 0.5:
                assert order.paths == plain.paths
        assert order.paths == plain.paths
    assert refused > 50
