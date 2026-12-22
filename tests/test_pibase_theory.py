"""The source layer may ask questions but may not prove them."""

from dataclasses import replace

from topology_by_example.content import Content, Property, Theorem
from topology_by_example.pibase import Atom, PiBase, PiTheorem
from topology_by_example.pibase_theory import check_support, deduce, replays


def test_source_link_does_not_certify_a_rule(tmp_path):
    content = Content(tmp_path)
    pb = PiBase(tmp_path)
    for p, uid in (("a", "P000001"), ("b", "P000002")):
        content.properties[p] = Property(p, p, (), {"pi-base": uid}, f"{p} X", "", tmp_path)
    pb.theorems["T000001"] = PiTheorem("T000001", Atom("P000001", True), Atom("P000002", True), (), "")
    implication = Theorem("rule", "rule", "implication", (), "lean", "proof", None,
                          {"pi-base": ["T000001"]}, (), "", tmp_path,
                          hypotheses=(("a", True),), conclusion=("b", True))
    for unsupported in (replace(implication, axioms=("ch",)),
                        replace(implication, conditions=((None, "extra"),)),
                        replace(implication, status="proved"), replace(implication, conclusion=("b", False))):
        content.theorems["rule"] = unsupported
        rules = replays(content, pb)
        assert not rules[0].support
        assert not check_support(content, replace(rules[0], support=("rule",)))
        assert "b" not in deduce(rules, {"a": True})[0]
    content.theorems["rule"] = replace(implication, cross_ids={})
    rules = replays(content, pb)
    assert rules[0].support == ("rule",)
    assert check_support(content, rules[0])
    facts, conflicts = deduce(rules, {"b": False})
    assert not conflicts
    assert not facts["a"].value
    assert facts["a"].theorem == "T000001"
