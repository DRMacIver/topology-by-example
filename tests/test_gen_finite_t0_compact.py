"""The compressed table must prove the same rows from strictly fewer inputs."""

from pathlib import Path
import re
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_compact as gen  # noqa: E402


def test_compact_plan():
    p = gen.plan()
    base = gen.doubles.sources()
    known = base.keys() | gen.doubles.additions(base).keys()
    previous = gen.unions.OUTPUT.read_text()
    additions = previous.split("def additional : List ℕ :=", 1)[1].split("]", 1)[0]
    known.update(map(int, re.findall(r"\d+", additions)))
    assert p.words() == known
    assert p.words() <= gen.doubles.allowed()
    assert len(p.direct) <= 384
    assert all(base[w] == s for w, s in p.direct.items())
    assert all(x in p.direct and gen.doubles.double(x) == w for w, x in p.copies.items())
    data = gen.unions.metrics(p.direct)
    for w, (x, y) in p.pairs.items():
        assert w in gen.unions.candidates({x: data[x], y: data[y]})
    for w, v in p.caps.items():
        assert v in p.direct or v in p.pairs or v in p.copies
        assert gen.unions.caps({v}) == {w: v}
    text = gen.generate(p, seeds=False)
    parts = re.findall(r"def part\d+ : List ℕ :=\s*\[([\d\s,]+)\]", text)
    assert sorted(int(w) for part in parts for w in part.split(",")) == sorted(known)
    assert {int(w) for w in re.findall(r"\.row(\d+)", text)} == p.direct.keys()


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
