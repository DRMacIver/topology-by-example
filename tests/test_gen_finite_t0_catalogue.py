"""The executable catalogue must match the certified construction plan."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_catalogue as catalogue  # noqa: E402


def test_concrete_catalogue():
    gen = catalogue.compact
    plan = gen.plan()
    recipes = catalogue.recipes(plan)
    assert catalogue.OUTPUT.read_text() == catalogue.generate(plan)
    assert recipes.keys() <= gen.doubles.allowed()
    seen = set()
    kinds = Counter()
    for w, term in recipes.items():
        if w in gen.MARKED_EXTENSIONS or w in plan.rigid:
            x = (gen.MARKED_EXTENSIONS | plan.rigid)[w]
            assert x in seen
            assert term == f".rigid row{x} {gen.CHECK}"
            kinds["rigid"] += 1
        elif w in plan.circles or w in plan.spheres:
            x = (plan.circles | plan.spheres)[w]
            assert x in seen
            args = f"{str(w in plan.circles).lower()} {str(bool(w & 128)).lower()}"
            assert term == f"SphereProduct.certified {args} row{x} {gen.CHECK}"
            kinds["product"] += 1
        elif w in gen.FIXED_WEDGES or w in gen.MARKED_WEDGES:
            x, y = (gen.FIXED_WEDGES | gen.MARKED_WEDGES)[w]
            assert x in seen and y in seen
            if w in gen.FIXED_WEDGES:
                assert term.startswith(f"FixedWedge.certified {gen.row(plan.direct[x])} ")
                assert gen.row(plan.direct[y]) in term
            else:
                assert term.startswith(f"FixedWedge.markedCertified {gen.row(plan.direct[x])} ")
                assert f"euler{x}\n    row{y} " in term
            kinds["wedge"] += 1
        elif w in gen.STRUCTURAL:
            if w == 3833594880:
                assert term == "HigmanAspherical.doubleTwinsModel"
            elif w in {3833603072, 3833603200}:
                assert term == f"HigmanAspherical.FreeSeam.witnessModel {str(bool(w & 128)).lower()}"
            elif w == 337126592:
                x = gen.ATTACHMENT_SUMMAND
                assert x in seen
                assert term == f"DoubleCylinder.KleinAttachment.wedgeModel {gen.row(plan.direct[x])}"
            elif w == 345515200:
                assert term == "DoubleCylinder.KleinAttachment.asphericalModel"
            else:
                assert term == gen.STRUCTURAL[w][1] + "Model"
            kinds["structural"] += 1
        elif w in plan.direct:
            assert term == ".ofCode " + gen.row(plan.direct[w])
            kinds["code"] += 1
        elif w in plan.pairs:
            x, y = plan.pairs[w]
            assert x in seen and y in seen
            if x in gen.MARKED or y in gen.MARKED:
                assert term.startswith(f"FastSum.distinctSum row{x} row{y}")
            else:
                assert term.startswith(f"Certified.pair (t := {w})")
                assert gen.row(plan.direct[x]) in term and gen.row(plan.direct[y]) in term
            kinds["pair"] += 1
        else:
            op, x = next((op, edges[w]) for op, edges in (
                ("cap", plan.caps), ("double", plan.copies), ("twins", plan.twins)) if w in edges)
            assert x in seen
            assert term == f".{op} row{x} {gen.CHECK}"
            kinds[op] += 1
        seen.add(w)
    assert kinds == dict(code=144, pair=157, double=252, twins=444, cap=1026, rigid=27,
                         product=72, wedge=30, structural=18)
    for edges in (plan.caps, plan.unary(), gen.MARKED_EXTENSIONS):
        assert all(target in seen for target, source in edges.items() if source in seen)
