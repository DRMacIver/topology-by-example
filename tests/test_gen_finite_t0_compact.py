"""The compressed table must cover the original rows from strictly fewer inputs."""

from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_compact as gen  # noqa: E402


def test_share_homology():
    def block(name, cert):
        return (f"namespace {name}\n\n/-- {name}. -/\ndef code : Code := C\n"
                f"def cert : FCert := {cert}\nend {name}\n")

    a = block("A", "first")
    b = block("B", "first")
    c = block("C", "different")
    refs = "HomologyCert.B.code HomologyCert.B.agrees HomologyCert.BB.code"
    assert gen.share_homology(a + b + c + refs) == (
        a + c + "HomologyCert.A.code HomologyCert.A.agrees HomologyCert.BB.code")


def test_compact_imports_only_used_projected_batches():
    # Check the committed sources even on runners without the old Lean index.
    root = gen.doubles.DIRECTORY
    common = (root / "FiniteT0CompactCommon.lean").read_text()
    imports = set(re.findall(r"^public import TopologyByExample\.Slices\.FiniteT0\."
                             r"Witnesses(.*)$", common, re.M))
    used = set()
    for path in root.glob("FiniteT0Compact*.lean"):
        used.update(re.findall(r"\bWitnesses\.(w\d+)", path.read_text()))
    batches = root.parent / "Slices/FiniteT0/Witnesses"
    expected = set()
    for path in batches.glob("Batch*.lean"):
        if used.intersection(re.findall(r"^def (w\d+) : Code", path.read_text(), re.M)):
            expected.add("." + path.stem)
    assert imports == expected
    assert 0 < len(imports) <= 3


def test_compact_plan():
    p = gen.plan()
    original = gen.doubles.sources()
    known = original.keys() | gen.doubles.additions(original).keys()
    previous = gen.unions.OUTPUT.read_text()
    additions = previous.split("def additional : List ℕ :=", 1)[1].split("]", 1)[0]
    known.update(map(int, re.findall(r"\d+", additions)))

    def legacy(words, *, connected_only=False):
        return gen.closure(words, connected_only=connected_only, rigidify=False)

    earlier = legacy(known, connected_only=True)
    assert len(earlier) == 1617
    assert earlier <= p.words()
    previous = gen.torsion.previous_sources()
    base = {w: s for w, s in previous.items() if not s.namespace.startswith("FastExtensions")}
    before = {w: s for w, s in base.items() if not s.namespace.startswith("FastWedges")}
    prev = legacy(before.keys() | gen.unions.candidates(gen.unions.metrics(before)).keys(),
                  connected_only=True)
    assert prev <= p.words()
    wedges = legacy(base.keys() | gen.unions.candidates(gen.unions.metrics(base)).keys(),
                    connected_only=True)
    assert wedges <= p.words()
    returns = legacy(base.keys() | gen.unions.candidates(gen.unions.metrics(base)).keys())
    assert len(returns - wedges) == 41
    assert returns <= p.words()
    extended = legacy(previous.keys() | gen.unions.candidates(gen.unions.metrics(previous)).keys())
    assert len(extended - returns) == 10
    assert extended <= p.words()
    spheres = {3833594880, 3833593856}
    assert spheres <= p.words() - extended
    base = gen.sources()
    old = {w: s for w, s in base.items()
           if w not in gen.low_dim.ROWS and s.namespace not in {
                               "FastDoubleRows", "FastPinnedDouble",
                               "FastFreeCross", "FastPerfectRows", "FastKleinRows",
                               "FastTorsionRows", "FastFixedRows", "FastAttachmentRows",
                               "FastPuncturedRows", "FastBundleRows", "FastJoinRows",
                               "FastFixedCircle", "FastFixedAbelian"}}
    prior = legacy(old.keys() | gen.unions.candidates(gen.unions.metrics(old)).keys())
    assert len(prior - extended - spheres) == 72
    assert prior <= p.words()
    marked = gen.closure(prior)
    assert len(marked - prior) == 8
    assert {3834643648, 3833595008} <= marked - prior
    assert all(w >> 22 & 511 == 402 for w in marked - prior)
    products = gen.closure(marked | {v for x in marked for ab in (False, True)
                                     if (v := gen.sphere(x, ab)) is not None})
    assert products <= p.words()
    assert sum(bool(w & 128) for w in products - marked) == 45
    assert len(products - marked) == 87
    circles = gen.closure(products | {v for x in marked for ab in (False, True)
                                      if (v := gen.circle(x, ab)) is not None})
    assert circles <= p.words()
    assert len(circles - products) == 20
    assert {w >> 22 for w in circles - products} == {516, 658}
    free = gen.closure(circles | {3833603072, 3833603200})
    assert free <= p.words()
    assert len(free - circles) == 10
    assert all(w >> 22 == 914 and w & 8192 for w in free - circles)
    paired = gen.closure(free | {1686119424, 1686119552, 3835692032, 3835692160})
    assert paired <= p.words()
    assert len(paired - free) == 20
    assert {(w >> 22, bool(w & (1 << 21))) for w in paired - free} == {
        (402, False), (914, True)}
    klein = gen.closure(paired | {75506688, 75506816})
    assert klein <= p.words()
    assert len(klein - paired) == 10
    assert all(w >> 22 == 18 and w & 8192 for w in klein - paired)
    torsion = {w for w in gen.doubles.allowed() if (w >> 22 & 511) == 274 and not w & (1 << 19)}
    assert len(torsion) == 60
    assert torsion <= p.words() - klein
    fixed = gen.closure(set(gen.FIXED_WEDGES)) - klein - torsion
    assert len(fixed) == 12
    assert all(w & (1 << 19) and (w >> 22) in {528, 64} for w in fixed)
    attached = gen.closure({345515200, 337126592}) - klein - torsion - fixed
    punctured = gen.closure({2081957056}) - klein - torsion - fixed - attached
    prior = klein | torsion | fixed | attached | punctured
    degree = gen.closure({1419256000}) - prior
    assert len(degree) == 6
    assert degree <= p.words()
    remaining = p.words() - prior - degree
    circle_rows = {w for w in gen.doubles.allowed()
                   if (w >> 22 & 511) in {146, 150} and w & (1 << 19)}
    assert circle_rows <= remaining
    assert len(circle_rows) == 18
    abelian = {w for w in gen.doubles.allowed() if (w >> 22 & 511) == 4 and w & (1 << 19)}
    assert len(abelian) == 12
    assert abelian <= remaining
    low = gen.closure(set(gen.low_dim.ROWS)) - prior - degree
    assert len(low) == 11
    assert all(w & (1 << 12) and not w & (3 << 19) for w in low)
    joins = remaining - circle_rows - abelian - low
    assert joins == {w for w in gen.doubles.allowed()
                     if (w >> 22 & 511) in {18, 274, 402} and w & (1 << 19)}
    assert len(joins) == 36
    assert len(degree) == 6
    assert all(w & (1 << 19) and w >> 22 == 338 for w in degree)
    assert len(punctured) == 6
    assert all(w & (1 << 19) and w >> 22 == 496 for w in punctured)
    assert len(attached) == 12
    assert all(w & (1 << 19) and (w >> 22) in {80, 82} for w in attached)
    assert all(w in p.direct for pair in gen.FIXED_WEDGES.values() for w in pair)
    assert len(torsion & p.direct.keys()) == 8
    assert all(w & (1 << 19) or w & (1 << 12) for w in gen.doubles.allowed() - p.words())
    assert {75506688, 75506816} <= p.direct.keys()
    assert {3833603072, 3833603200} <= p.direct.keys()
    assert all(gen.circle(x, bool(w & 128)) == w for w, x in p.circles.items())
    assert all(gen.sphere(x, bool(w & 128)) == w for w, x in p.spheres.items())
    assert all(w & (1 << 13) and not w & (3 << 19) for w in products - marked)
    extra = wedges - prev
    assert len(extra) == 94
    assert all((w >> 22) & 511 in (272, 336, 400) for w in extra)
    new = prev - earlier
    assert len(new) == 96
    assert sum((w >> 22) & 511 == 18 for w in new) == 50
    assert sum((w >> 22) & 511 == 498 for w in new) == 6
    assert sum((w >> 22) & 511 in (272, 400, 402) for w in new) == 40
    assert p.words() == gen.doubles.allowed()
    join_seeds = {2224563392, 77079744, 3835176128, 1687692480, 3298305216, 1150821568}
    assert p.direct.keys() & joins == join_seeds
    circle_seeds = {2778211520, 2761434304, 613950656}
    assert p.direct.keys() & circle_rows == circle_seeds
    abelian_seeds = {18359488, 2165843136}
    assert p.direct.keys() & abelian == abelian_seeds
    assert p.direct.keys() & low == gen.low_dim.ROWS.keys()
    double = {1686118528, 1686119552, 1687167168, 1687167104, 1687168192}
    assert double <= p.direct.keys()
    other = p.direct.keys() - double - join_seeds - circle_seeds - abelian_seeds - low
    assert len(other - set(gen.SMALL_SEEDS)) <= 196
    assert {2181047424, 33563776} <= p.spheres.keys()
    assert all(base[w] == s for w, s in p.direct.items())
    assert all(gen.doubles.double(x, connected_only=False) == w for w, x in p.copies.items())
    assert all(gen.twin(x) == w for w, x in p.twins.items())
    assert all(gen.rigid(x) == w for w, x in p.rigid.items())
    # Former standalone certificates for these rigid witnesses cost a
    # separate homology and automorphism check on at least 100 vertices.
    assert {2182096064, 3222283456} <= p.rigid.keys()
    assert all(not (x & 4096) for w, x in p.rigid.items() if w & 1024)
    edges = p.caps | p.unary()
    for w in p.words():
        path = set()
        while w not in p.direct and w not in p.pairs:
            assert w not in path
            path.add(w)
            w = edges[w]
    data = gen.unions.metrics(p.direct)
    for w, (x, y) in p.pairs.items():
        assert w in gen.unions.candidates({x: data[x], y: data[y]})
    for w, v in p.caps.items():
        assert v in p.words() and v not in p.caps
        assert gen.unions.caps({v}) == {w: v}
    text = gen.generate(p, seeds=False)
    assert "theorem lowerBound : 2260 ≤ realisedRows.ncard" in text
    assert "assert_standard_axioms witness" in text
    assert "assert_standard_axioms realised_iff" in text
    parts = re.findall(r"def part\d+ : List ℕ :=\s*\[([\d\s,]+)\]", text)
    words = [int(w) for part in parts for w in part.split(",")]
    assert sorted(words) == sorted(p.words())
    keys = [2 * (w | 1024) + int(not (w & 1024)) for w in words]
    assert all(x < y for x, y in zip(keys, keys[1:]))
    assert text.count("FixedWedge.unitEuler ") == len({x for x, _ in gen.MARKED_WEDGES.values()})
    coded = p.direct.keys() - gen.STRUCTURAL.keys() - gen.FIXED_WEDGES.keys()
    assert {int(w) for w in re.findall(r"\.row(\d+)", text)} == coded - gen.MARKED
    assert {int(w) for w in re.findall(r"private theorem marked(\d+)", text)} == gen.MARKED
    assert len(gen.MARKED_WEDGES) == 28
    assert "FastTorsionWedges" not in text and "FastWedges" not in text
    assert "FastExtensions" not in text
    assert text.count("FastSum.distinct_pair") == sum(
        x in gen.MARKED or y in gen.MARKED for x, y in p.pairs.values())
    assert {int(w) for w in re.findall(r"private theorem fixed(\d+)", text)} == gen.FIXED_WEDGES.keys()
    for x, y in gen.FIXED_WEDGES.values():
        assert f"FixedWedge.wedge_word {gen.row(p.direct[x])} {gen.row(p.direct[y])}" in text
    assert f"KleinAttachment.wedgeRow {gen.row(p.direct[gen.ATTACHMENT_SUMMAND])}" in text
    assert "withCap HigmanAspherical.double_twins" in text


def test_part_opens_only_local_or_shared_namespaces():
    line = "open MapSearch Pi1Cert.Examples ReducedWeakCores"
    assert gen.scoped_opens(line, {gen.PREFIX + "ReducedCosets5.row1377313984"}) == (
        "open MapSearch Pi1Cert.Examples"
    )
    assert gen.scoped_opens(line, {gen.PREFIX + "ReducedWeakCores.core"}) == line


def test_scoped_options_stay_with_their_declarations():
    lines = [
        "@[expose] public section", "namespace A", "set_option maxHeartbeats 0 in",
        "theorem x : True := trivial", "set_option maxRecDepth 20000 in",
        "/-- A definition. -/", "def y := 1", "end A",
    ]
    assert gen.prune(lines, {3, 5, 6}, {5, 6}) == "\n".join([lines[1], *lines[4:]])


def test_compact_column_checks():
    check = gen.CHECK
    for name, original, packed in [
        ("Rigid", 4, 3), ("AutomorphismFixedPointProperty", 4, 3),
        ("AutomorphismsCommute", 7, 5), ("FixedPointProperty", 3, 3),
    ]:
        args = "(g := w007G)" + (" (k := w007K)" if packed == 5 else "")
        source = f"(Code.not_order{name}_of_lists {args}" + ("\n  " + check) * original + ")"
        result = gen.column_checks(source)
        assert result.count(check) == packed
        assert f"Code.not_order{name}_of_columns {args}" in result
    source = "theorem w002_ups : w002.upsOK w002Ups = true := by decide +kernel"
    assert "Code.upsOK_of_transposeOK" in gen.column_checks(source)


def test_group_literals():
    source = """def edge : Pres := ⟨1, [[0]]⟩
def d : Derivation :=
  ⟨[[[0]]],
   [[⟨[], 0, false⟩]]⟩
def t : Tietze := ⟨[[0]], [[0]], [], [], [], []⟩
def alias : Pres := edge
"""
    assert gen.group_literals(source) == """def edge : Pres := groupCert% "[1, [[0]]]"
def d : Derivation :=
  groupCert% "[[[[0]]],
   [[[[], 0, false]]]]"
def t : Tietze := groupCert% "[[[0]], [[0]], [], [], [], []]"
def alias : Pres := edge
"""


def test_partition_reuses_local_transpose():
    local = ("theorem row124_partition : w013.piecesOK w013Ups\n"
             "    row124Pieces = true := by decide +kernel")
    external = local.replace("w013", "Witnesses.w013")
    assert "Bool.and_intro w013_ups" in gen.reuse_upper_sets(local)
    assert gen.reuse_upper_sets(external) == external


def test_partition_keeps_shared_subproofs_together():
    roots = [{"a", "u", "base"}, {"b", "u", "base"}, {"c", "base"}, {"d", "base"}]
    shared = {"bound"}
    costs = {k: 1 for k in shared.union(*roots)}
    common, left, right = gen.partition(roots, shared, costs, 2, limit=2)
    assert common == {"base", "bound"}
    assert left == {"a", "b", "u"}
    assert right == {"c", "d"}
    assert all(root <= common | left or root <= common | right for root in roots)
    assert not (left & right or common & (left | right))


def test_partition_keeps_heartbeat_explanation():
    lines = ["@[expose] public section", "set_option maxHeartbeats 0 in",
             "-- Large table.", "theorem x : True := trivial"]
    assert gen.prune(lines, {3}, {3}) == "\n".join(lines[1:])
    assert gen.prune(lines, {3}, set()) == ""


def test_long_literal():
    src = "def x : Pres := ⟨2, [[" + ", ".join(["1"] * 25) + "]]⟩\n"
    out = gen.group_literals(src)
    assert max(map(len, out.splitlines())) <= 100
    assert "".join(out.split()) == 'defx:Pres:=groupCert%"[2,[[' + ",".join(["1"] * 25) + ']]]"'


def test_packed_component_embeddings():
    src = ("theorem row124_partition : w013.piecesOK w013Ups\n"
           "    row124Pieces = true := by decide +kernel\n"
           "    (emb := w013Emb) (by decide +kernel) core03_fpp")
    result = gen.reuse_upper_sets(src, packed=True)
    assert "Code.piecesOK_of_packed w013_ups (by decide +kernel)" in result
    assert "(emb := w013Emb) (Code.embedCheck_of_packed (by decide +kernel)) core03_fpp" in result
