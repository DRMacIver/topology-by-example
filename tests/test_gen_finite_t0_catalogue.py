"""The executable catalogue must match the certified construction plan."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_catalogue as catalogue  # noqa: E402
import gen_finite_t0_witnesses as projected  # noqa: E402


def test_full_rows_project_to_witness_table():
    # The projected table keeps the first 22 coordinates and the final Euler bit.
    words = catalogue.compact.doubles.allowed()
    assert all(0 <= w < 1 << 32 for w in words)
    projections = {(w & ((1 << 22) - 1)) | ((w >> 31) << 22) for w in words}
    assert len(projections) == 230
    assert projections == {w.word for w in projected.parse_witnesses()}


def test_concrete_catalogue():
    gen = catalogue.compact
    initial = gen.plan()
    plan, costs = catalogue.smaller_plan(initial)
    assert initial.words() == plan.words()
    assert costs.keys() == initial.words()
    assert len(costs) == 2260
    assert sum(n < 200 for n, _ in costs.values()) >= 1976
    for word, size in [(2081956032, 84), (2081955968, 86), (2081955840, 87),
                       (2081957056, 130), (2081956992, 132), (2081956864, 133)]:
        assert costs[word][0] == size
    assert all(0 <= m <= n <= 1000 for n, m in costs.values())
    for w, down in catalogue.seifert.rows().items():
        assert plan.direct[w].namespace == "SeifertRows"
        assert costs[w] == (len(down), sum(not any(i != j and mask >> i & 1
                                                   for j, mask in enumerate(down))
                                          for i in range(len(down))))
    assert costs[3298304192] == (156, 20)
    assert costs[3298305216] == (214, 78)
    assert costs[3834642624] == (163, 21)
    assert costs[1687692480] == (226, 82)
    assert costs[1150821568] == (326, 118)
    assert costs[3835175104] == (82, 10)
    assert costs[3835176128] == (113, 41)
    assert costs[3297779904] == (154, 20)
    assert costs[3297780928] == (211, 77)
    assert costs[3297771520] == (237, 32)
    assert costs[3291481088] == (176, 73)
    assert costs[3833602176] == (80, 10)
    assert costs[3834651776] == (113, 42)
    assert costs[2776642688] == (6, 4)
    assert costs[2776641664] == (10, 4)
    assert costs[75505792] == (28, 10)
    assert costs[75506816] == (36, 18)
    assert costs[75506688] == (84, 56)
    assert costs[75505664] == (140, 56)
    assert costs[1150297280] == (323, 117)
    for w, down in catalogue.small_groups.rows().items():
        assert plan.direct[w].namespace == "SmallGroups"
        assert costs[w][0] == len(down)
    for w, down in catalogue.small_groups.eight_rows().items():
        assert plan.direct[w].namespace == "SmallGroupsEight"
        assert costs[w][0] == len(down)
    for index in range(len(catalogue.paired.FAMILIES)):
        for w, down in catalogue.paired.rows(index).items():
            assert plan.direct[w].namespace == f"PairedOrders{index}"
            assert costs[w][0] == len(down)
    assert costs[77079744] == (66, 34)
    assert costs[2224562368] == (23, 7)
    assert costs[2224563392] == (33, 17)
    direct = catalogue.direct_wedges(plan)
    assert direct.keys() == gen.MARKED_WEDGES.keys() | {270017728, 2761434304, 2216174784}
    assert costs[2761434304][0] == 208
    assert costs[613950656] == (121, 63)
    assert costs[1150288064] == (167, 27)
    assert costs[1152385216] == (156, 21)
    assert costs[1151337600] == (430, 158)
    assert costs[1686118528] == (190, 32)
    assert costs[1686119552] == (348, 190)
    assert costs[1687167168] == (191, 32)
    assert costs[1687167104] == (192, 33)
    assert costs[1687168192] == (538, 285)
    assert costs[1419256000] == (167, 25)
    assert costs[1419257024] == (309, 167)
    assert costs[1149239424] == (330, 52)
    assert costs[345515200] == (877, 449)
    assert costs[337126592] == (983, 507)
    assert costs[337125568] == (984, 507)
    assert costs[345514176] == (878, 449)
    assert costs[3221233664] == (98, 28)
    assert costs[3221234688] == (150, 80)
    assert costs[34612416] == (928, 486)
    assert costs[2165318848] == (230, 126)
    assert costs[2760910016] == (88, 48)
    assert costs[2216174784] == (155, 80)
    assert costs[76555456] == (179, 93)
    assert costs[270017728][0] == 166
    assert costs[1410868416][0] == 170
    assert costs[1343759552][0] == 214
    recipes = catalogue.recipes(plan)
    assert catalogue.OUTPUT.read_text() == catalogue.generate(initial)
    root = catalogue.OUTPUT.with_name("FiniteT0Compact.lean")
    assert root.read_text() == gen.classification(initial)
    assert "Catalogue.exhaustive" in root.read_text()
    assert recipes.keys() == gen.doubles.allowed()
    seen = set()
    kinds = Counter()
    for w, term in recipes.items():
        if w in plan.fences:
            x = plan.fences[w]
            assert x in seen and w == gen.rigid(x)
            down = gen.unions.codes({x: plan.direct[x]}, projected=True)[x]
            peaks, valleys, visits = catalogue.fence(down)
            assert [peaks[i] for i in visits] == list(range(len(down)))
            assert len(peaks) == len(valleys)
            for i, j in enumerate(valleys):
                assert down[peaks[i]] & (1 << j)
                if i + 1 < len(peaks):
                    assert down[peaks[i + 1]] & (1 << j)
            base = len(down) + 2 * len(peaks)
            assert costs[w] == (2 * base - costs[x][1], base)
            assert term.startswith(f"Fence.certified (n := {len(peaks)}) {gen.row(plan.direct[x])}")
            kinds["fence"] += 1
        elif w in gen.MARKED_EXTENSIONS or w in plan.rigid:
            x = (gen.MARKED_EXTENSIONS | plan.rigid)[w]
            assert x in seen
            op = "Rigidify.completeRigid" if x & 64 else ".rigid"
            assert term == f"{op} row{x} {gen.CHECK}"
            if w in costs:
                n, m = costs[x]
                assert x & 64 and gen.rigid(x) == w
                assert costs[w] == ((4 * n - m, 2 * n) if x & 8192 else (7 * n, 4 * n))
            kinds["rigid"] += 1
        elif w in plan.fans:
            x, k = plan.fans[w]
            assert x in seen and k in (1, 2, 3)
            assert (x & 64 or k == 3) and not x & (256 | 2048 | 4096)
            if k == 1:
                assert x & 1024 and w == x ^ 1024
            else:
                assert w == (x & ~192) | 1048576 | (128 if k == 2 else 0)
            n, m = costs[x]
            assert costs[w] == (n + k, m + k - 1)
            assert term == f"Fan.certified {k} row{x} {gen.CHECK}"
            kinds["fan"] += 1
        elif w in plan.circles or w in plan.spheres:
            x = (plan.circles | plan.spheres)[w]
            assert x in seen
            args = f"{str(w in plan.circles).lower()} {str(bool(w & 128)).lower()}"
            if w & 64:
                circle = w in plan.circles
                op = f"SphereProduct.separatedCertified {str(circle).lower()}"
                assert term == f"{op} row{x} {gen.CHECK}"
                assert x & 1088 == 1088
                assert w == gen.rigid((gen.circle if circle else gen.sphere)(x, True))
                n, m = costs[x]
                base = (6 if circle else 9) * n
                assert costs[w] == (2 * base - 2 * m, base)
            elif (x & 1088 == 1088 if w & 128 else not x & 128):
                op = f"SphereProduct.layeredCertified {args} {str(bool(w & 1024)).lower()}"
                assert term == f"{op} row{x} {gen.CHECK}"
                if w in costs:
                    n, m = costs[x]
                    f = 4 if w in plan.circles else 6
                    assert costs[w] == ((2 * f * n - 2 * m, f * n) if w & 1024 else (f * n, 2 * m))
            else:
                assert term == f"SphereProduct.certified {args} row{x} {gen.CHECK}"
            kinds["product"] += 1
        elif w in catalogue.WEDGES:
            x, y = catalogue.WEDGES[w]
            assert x in seen and y in seen
            if w in catalogue.HOMOLOGY_WEDGES:
                assert w in direct and y & ~x & (1 << 29)
                assert term.startswith(f"FixedWedge.homologyWedge (FixedWedge.choosePoint row{y} ")
                assert gen.row(plan.direct[x]) in term and "Code.uncut_sound" in term
                assert costs[w] == tuple(a + b - 1 for a, b in zip(costs[x], costs[y]))
            elif w in gen.FIXED_WEDGES:
                op = "fixedDirect" if w in direct else "certified"
                assert term.startswith(f"FixedWedge.{op} {gen.row(plan.direct[x])} ")
                if w in direct:
                    assert "Code.uncut_sound" in term
                    assert costs[w] == tuple(a + b - 1 for a, b in zip(costs[x], costs[y]))
                assert gen.row(plan.direct[y]) in term
            elif w in direct:
                assert term.startswith(f"FixedWedge.directWedge {gen.row(plan.direct[x])}\n")
                assert f"FixedWedge.choosePoint row{y} " in term
                assert "Code.uncut_sound" in term
                assert costs[w] == tuple(a + b - 1 for a, b in zip(costs[x], costs[y]))
                if "torsionObstruction" in term:
                    assert y & ~x & (1 << 26)
                else:
                    op = "modelSizeObstruction" if y in gen.FENCED_SEEDS else "sizeObstruction"
                    assert op in term
                    assert costs[x][0] > costs[y][0]
            else:
                assert term.startswith(f"FixedWedge.markedCertified {gen.row(plan.direct[x])} ")
                assert f"euler{x}\n    row{y} " in term
            kinds["wedge"] += 1
        elif w in catalogue.SPLIT_WEDGES and w in plan.direct:
            name, n, m = catalogue.SPLIT_WEDGES[w]
            assert term == name and costs[w] == (n, m)
            kinds["structural"] += 1
        elif w in gen.STRUCTURAL and w in plan.direct and (
                plan.direct[w].namespace not in catalogue.SMALL_ORDERS):
            if w == 3833594880:
                assert term == "HigmanAspherical.doubleTwinsModel"
            elif gen.STRUCTURAL[w][1].startswith("("):
                name, *args = gen.STRUCTURAL[w][1][1:-1].split()
                assert term.split() == [name + "Model", *args]
                assert args[-1] == str(bool(w & 128)).lower()
            elif w == 337126592:
                x = gen.ATTACHMENT_SUMMAND
                assert x in seen
                right = gen.row(plan.direct[x])
                assert term == (f"DoubleCylinder.KleinAttachment.wedgeModel {right}\n"
                                f"    {gen.CHECK} attachmentWalk")
            elif w == 345515200:
                assert term == "DoubleCylinder.KleinAttachment.asphericalModel"
            else:
                assert term == gen.STRUCTURAL[w][1] + "Model"
            kinds["structural"] += 1
        elif w in plan.direct and w in catalogue.DECORATED_MODELS:
            assert term == gen.row(plan.direct[w])
            if w & 1024:
                assert w - 1024 in plan.direct
                kinds["sparse"] += 1
            else:
                assert w + 128 in plan.direct
                kinds["duplicate"] += 1
        elif w in plan.direct:
            assert term == ".ofCode " + gen.row(plan.direct[w])
            kinds["code"] += 1
        elif w in plan.pairs:
            x, y = plan.pairs[w]
            assert x in seen and y in seen
            if catalogue.distinct_sum(x, y) == w:
                assert x & 8192 and not (x | y) & 1
                assert any((y & ~x) & (1 << bit) for bit in (24, 25, 26, 29, 30))
                assert (x | y) & (1 << 31) or x & y & (1 << 28)
                if w in costs:
                    assert costs[w] == tuple(a + b for a, b in zip(costs[x], costs[y]))
                assert term == f"FastSum.distinctSum row{x} row{y} {gen.CHECK}"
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
    assert kinds == dict(code=203, sparse=18, duplicate=2, pair=712, double=252, twins=92,
                         cap=132, rigid=11, fan=664, fence=7, product=116, wedge=31, structural=20)
    for edges in (plan.caps, plan.unary(), gen.MARKED_EXTENSIONS):
        assert all(target in seen for target, source in edges.items() if source in seen)


def test_size_check_reads_built_models(monkeypatch, capsys):
    import json
    from types import SimpleNamespace

    import pytest

    plan = SimpleNamespace(words=lambda: {17, 18, 19})
    monkeypatch.setattr(catalogue, "smaller_plan", lambda p: (p, {17: (6, 4), 18: (10, 4)}))
    sizes = {17: 6, 18: 10}

    def export(args, *, cwd, **kwargs):
        assert (cwd / "lakefile.toml").exists()
        assert args[:4] == ["lake", "env", "lean", "--run"]
        assert Path(args[4]).is_file()
        assert args[5:] == ["--all-sizes"]
        return SimpleNamespace(stdout="".join(
            json.dumps({"word": w, "size": n}) + "\n" for w, n in sizes.items()))

    monkeypatch.setattr(catalogue.subprocess, "run", export)
    with pytest.raises(ValueError, match="every catalogue word"):
        catalogue.check_sizes(plan)
    plan.words = lambda: {17, 18}
    catalogue.check_sizes(plan)
    assert "Lean enumerated 2 witnesses" in capsys.readouterr().out
    sizes[19] = 9
    with pytest.raises(ValueError, match="unexpected"):
        catalogue.check_sizes(plan)
    del sizes[19]
    sizes[18] = 11
    with pytest.raises(ValueError, match="Word 18 has 11 points"):
        catalogue.check_sizes(plan)


def test_fence_can_revisit_a_peak():
    import pytest

    # Three incomparable minima below a common maximum force a repeated visit.
    peaks, valleys, visits = catalogue.fence((1, 2, 4, 15))
    assert len(peaks) == len(valleys) == 5
    assert peaks.count(3) == 2
    assert [peaks[i] for i in visits] == list(range(4))
    with pytest.raises(ValueError, match="components"):
        catalogue.fence((1, 2))


def test_bundle_attachment_certificates():
    import gen_finite_t0_bundle_attachment as attachment

    for suffix, text in attachment.generate().items():
        path = catalogue.compact.doubles.DIRECTORY / f"FiniteT0FastBundle{suffix}.lean"
        assert path.read_text() == text


def test_higman_double_certificates():
    import gen_finite_t0_bundle_attachment as attachment

    for suffix, text in attachment.generate_double().items():
        path = catalogue.compact.doubles.DIRECTORY / f"FiniteT0FastDouble{suffix}.lean"
        assert path.read_text() == text


def test_distinct_sum_obstructions():
    # The rationally acyclic pair has Euler number two. Mixing zero and nonzero also
    # guarantees a nonzero sum. Two unspecified nonzero numbers may cancel.
    x = 1419256000
    y = 2144871616
    assert catalogue.distinct_sum(x, y) == 1150288064
    assert catalogue.distinct_sum(y, x) is None
    assert catalogue.distinct_sum(x, x) is None
    assert catalogue.distinct_sum(x, y | 1) is None
    assert catalogue.distinct_sum(x ^ 8192, y) is None
    assert catalogue.distinct_sum(x ^ (1 << 28), y) is None
    assert catalogue.distinct_sum(x, 2200962240) == 3145920
