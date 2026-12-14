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


def test_compact_plan():
    p = gen.plan()
    assert all(gen.doubles.double(x, connected_only=False) == w for w, x in p.copies.items())
    assert all(gen.twin(x) == w for w, x in p.twins.items())
    assert all(gen.rigid(x) == w for w, x in p.rigid.items())
    assert all(not (x & 4096) for w, x in p.rigid.items() if w & 1024)
    # every word reaches a direct or paired witness without a cycle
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
    # the generated table lists exactly the planned words, in its sort order
    text = gen.generate(p, seeds=False)
    parts = re.findall(r"def part\d+ : List ℕ :=\s*\[([\d\s,]+)\]", text)
    words = [int(w) for part in parts for w in part.split(",")]
    assert sorted(words) == sorted(p.words())
    keys = [2 * (w | 1024) + int(not (w & 1024)) for w in words]
    assert all(x < y for x, y in zip(keys, keys[1:]))
    coded = p.direct.keys() - gen.STRUCTURAL.keys() - gen.FIXED_WEDGES.keys()
    assert {int(w) for w in re.findall(r"\.row(\d+)", text)} == coded - gen.MARKED
    assert {int(w) for w in re.findall(r"private theorem marked(\d+)", text)} == gen.MARKED
    assert {int(w) for w in re.findall(r"private theorem fixed(\d+)", text)} == gen.FIXED_WEDGES.keys()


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
