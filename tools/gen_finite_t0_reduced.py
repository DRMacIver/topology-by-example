"""Generate kernel proofs for reduced finite T₀ witnesses with point or four-point circle cores.

Run with --check to verify the generated Lean source without the local search data.
Pass --study PATH to additionally compare all orders and all 32 bits to a reducer snapshot.
"""

from __future__ import annotations

import argparse
from collections.abc import Iterator
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).parent))
import gen_finite_t0_witnesses as projected  # noqa: E402
from finite_poset_search import Order, connected_components  # noqa: E402

OUTPUT = projected.ROOT / "lean/TopologyByExample/Wip/FiniteT0ReducedPointComponents.lean"

# Projected word → down masks when the reduced witness differs from the projected one.
# The words only propose the answers. Every entry gets its own projected proof.
REPLACEMENTS: dict[int, Order] = {
    2097152: (1, 2, 4, 8, 16, 32, 64, 128, 272, 544, 1088, 2176, 4148, 8392),
    2097280: (1, 2, 4, 8, 16, 32, 80, 160, 276, 552, 1045, 2090, 5397, 10794),
    2098176: (1, 2, 4, 8, 16, 32, 65, 130, 260, 520, 1040, 2080, 4103, 8248),
    2098304: (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1028, 2056, 4112, 8224, 16448, 32896, 65792,
        131584, 262464, 524928, 1048912, 2097824, 4260096, 8520192, 17039680, 34079360, 68157776,
        136315552, 269812052, 539624104),
    2101248: (1, 2, 4, 8, 16, 32, 64, 160, 320, 552, 1104),
    2101376: (1, 2, 4, 8, 20, 40, 69, 138),
    2102272: (1, 2, 4, 8, 17, 34, 68, 136, 259, 524),
    2102400: (1, 2, 4, 8, 17, 34, 68, 136, 260, 520, 1284, 2568, 4357, 8714),
    2102656: (1, 2, 5, 10, 17, 34, 65, 130, 273, 546, 1105, 2210, 4161, 8322, 20545, 41090, 69713,
        139426),
    3145728: (1, 2, 4, 8, 24, 40, 71),
    3146880: (1, 2, 4, 8, 18, 36, 72, 136, 270),
    3146944: (1, 2, 4, 8, 18, 36, 72, 140, 328, 652, 1230),
    3149952: (1, 2, 4, 8, 24, 44),
    3150848: (1, 2, 4, 8, 16, 40, 80, 152),
    3679424: (1, 2, 4, 9, 18, 36, 70, 164, 326, 615),
    3682432: (1, 2, 6, 10, 19),
    3683328: (1, 2, 5, 9, 18, 34, 67),
}


CIRCLE_OUTPUT = OUTPUT.with_name("FiniteT0ReducedCircleComponents.lean")
CIRCLE = (1, 2, 7, 11)

# Full word → down masks, in a linear extension of the representative.
CIRCLE_ROWS: dict[int, Order] = {
    631242752: (1, 2, 4, 8, 16, 32, 64, 232, 368),
    631242880: (1, 2, 4, 8, 16, 32, 116, 184),
    631243776: (1, 2, 4, 8, 16, 32, 64, 128, 260, 520, 1040, 2080, 4160, 8320, 16432, 32960,
        65588, 131272),
    631243904: (1, 2, 4, 8, 16, 32, 68, 136, 272, 544, 1076, 2104),
    631246848: (1, 2, 4, 8, 16, 56, 88),
    631246976: (1, 2, 4, 8, 28, 44),
    631248000: (1, 2, 4, 8, 20, 40, 76, 140),
    632291328: (1, 2, 4, 8, 16, 32, 112, 184),
    632291456: (1, 2, 4, 8, 28, 46),
    632291520: (1, 2, 4, 8, 24, 44, 78),
    632292352: (1, 2, 4, 8, 16, 32, 72, 144, 288, 560, 1080),
    632292480: (1, 2, 4, 8, 18, 36, 72, 140, 270),
    632295424: (1, 2, 4, 8, 16, 48, 88, 152),
    632295552: (1, 2, 4, 14, 22),
    632295616: (1, 2, 4, 14, 20, 54),
    632296576: (1, 2, 4, 10, 20, 38, 70),
    632296640: (1, 2, 4, 10, 22, 36, 100, 166),
    2776629248: (1, 2, 4, 8, 16, 32, 76, 176, 269, 562),
    2776629376: (1, 2, 4, 8, 16, 32, 76, 140, 305, 562),
    2776630272: (1, 2, 4, 8, 16, 32, 65, 130, 260, 520, 1040, 2080, 4108, 8240, 16397, 32818),
    2776633344: (1, 2, 4, 8, 19, 35, 76, 140),
    2776633472: (1, 2, 4, 8, 20, 40, 67, 131, 268, 524),
    2776634368: (1, 2, 4, 8, 17, 34, 68, 136, 259, 515, 1036, 2060),
    2776634496: (1, 2, 4, 8, 17, 34, 67, 131, 260, 520, 1284, 2568, 4620, 8460),
    2776637440: (1, 2, 4, 8, 16, 32, 115, 188),
    2776637568: (1, 2, 4, 8, 29, 46),
    2776638592: (1, 2, 4, 8, 17, 34, 68, 136, 269, 526),
    2776641536: (1, 2, 5, 9, 18, 34, 115, 143),
    2776641664: (1, 2, 7, 11),
    2776642688: (1, 2, 5, 10, 19, 35),
    2777677952: (1, 2, 4, 8, 16, 38, 70, 152, 281),
    2777678016: (1, 2, 4, 8, 16, 40, 74, 148, 267, 528, 1556),
    2777678976: (1, 2, 4, 8, 16, 33, 66, 132, 264, 528, 1030, 2054, 4120, 8217),
    2777681920: (1, 2, 4, 8, 24, 40, 72, 131, 259, 524, 1036),
    2777682048: (1, 2, 4, 8, 24, 35, 67, 140, 268),
    2777682112: (1, 2, 4, 8, 18, 37, 74, 132, 264, 645, 1290),
    2777683072: (1, 2, 4, 8, 17, 34, 68, 136, 264, 515, 1027, 2060, 4108),
    2777686016: (1, 2, 4, 8, 16, 56, 95),
    2777686144: (1, 2, 4, 14, 23),
    2777686208: (1, 2, 4, 12, 22, 39),
    2777687168: (1, 2, 4, 9, 18, 36, 70, 135),
    2777690112: (1, 2, 6, 10, 18, 35, 67),
    2777690240: (1, 2, 6, 11, 19),
    2777690304: (1, 2, 7, 10, 27),
    2777691136: (1, 2, 5, 10, 18, 34, 67, 131),
    2777691264: (1, 2, 5, 10, 18, 35, 67),
    2777691328: (1, 2, 5, 11, 18, 50, 83),
}


def components(down: Order) -> Iterator[tuple[int, str, list[int], Order]]:
    """Yield the component mask, beat trace, retained labels and induced core."""
    adjacency = tuple(a | b for a, b in zip(down, projected.ups_of(down), strict=True))
    for mask in connected_components(adjacency, (1 << len(down)) - 1):
        labels = projected.bits(mask)
        steps, core = projected.dismantle(projected.restrict(down, labels))
        kept = [labels[i] for i in projected.bits(core)]
        trace = projected.pair_list((labels[i], labels[j]) for i, j in steps)
        yield mask, trace, kept, projected.restrict(down, kept)


def pieces(down: Order, *, circles: bool = False) -> list[str] | None:
    """Give a partition with a beat deletion trace on the original labels."""
    result = []
    found_circle = False
    for mask, trace, kept, sub in components(down):
        if len(kept) == 1:
            code, proof = "pointCode", "pointData"
        elif circles and sub == CIRCLE:
            code, proof = "circle4Code", "circleData"
            found_circle = True
        else:
            return None
        mask_core = sum(1 << i for i in kept)
        result.append(f"⟨{mask}, {trace}, {mask_core}, {code}, {projected.nat_list(kept)}, {proof}⟩")
    return result if found_circle == circles else None


def full_word(word: int, count: int) -> int:
    """Combine the projected coordinates with the nine homotopy coordinates of a sum of points."""
    one = count == 1
    data = (one, True, True, True, True, one, one, True, True)
    low = word % (1 << 22)
    return low + sum(b << i for i, b in enumerate(data, 22)) + ((word >> 22) << 31)


def check_snapshot(path: Path, witnesses: dict[int, Order], *, circles: bool = False) -> None:
    """Check the exact family, allowing only relabellings within each row."""
    from finite_t0_reduce import down_of_encoding

    seen = set()
    for record in json.loads(path.read_text())["witnesses"]:
        down = down_of_encoding(record["n"], record["encoding"])
        if pieces(down, circles=circles) is None:
            continue
        word = int(record["row"][::-1], 2)
        if word in seen or word not in witnesses:
            raise ValueError(f"unexpected row {word}")
        if projected.isomorphism(witnesses[word], down) is None:
            raise ValueError(f"different witness for {word}")
        seen.add(word)
    if seen != witnesses.keys():
        raise ValueError(f"missing rows {witnesses.keys() - seen}")


def append_row(body: list[str], claims: list[str], code: str, word: int, parts: list[str]) -> None:
    name = f"row{word}"
    claims.append(name)
    entries = ",\n   ".join(parts)
    body.append(projected.wrap(f"""/-- Clopen components of `{code}` and their dismantlings. -/
def {name}Pieces : List Piece :=
  [{entries}]

theorem {name}_partition : {code}.piecesOK {code}Ups
    {name}Pieces = true := by decide +kernel

theorem {name} : {code}.RealisesWord32 {word} :=
  {code}.realisesWord32_of_realisesWord {code}_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK {name}_partition) (by decide +kernel)
"""))


def generate() -> tuple[str, dict[int, Order]]:
    body = [projected.HEADER, """public import TopologyByExample.Slices.FiniteT0.Witnesses
public import TopologyByExample.Slices.FiniteT0.MapSearchCode
public import TopologyByExample.Wip.FiniteT0FullCode

/-!
# Finite T₀ witnesses with dismantlable components

Each component is certified by a sequence of beat deletions ending at one point.
The empty partition handles the empty space. The projected certificates supply the
order and map properties, and the partition determines the remaining nine coordinates.

Generated by `tools/gen_finite_t0_reduced.py`. Regenerate this file with that script.

The generator was written by Codex (OpenAI's AI model) using the projected witness generator
by Claude (Anthropic's AI model), both working under the direction of David R. MacIver,
who reviews this work and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.ReducedPointComponents

open MapSearch
"""]
    orders = {}
    claims = []
    old = projected.parse_witnesses()
    gen = projected.Generator(old)
    for index, witness in enumerate(old):
        u = witness.word
        down = REPLACEMENTS.get(u, witness.downs)
        parts = pieces(down)
        if parts is None:
            assert u not in REPLACEMENTS
            continue
        word = full_word(u, len(parts))
        assert word not in orders
        orders[word] = down
        if u in REPLACEMENTS:
            item = gen.emit(index, projected.Witness(u, f"reduced {word}", down))
            assert not item.cores
            body.append(item.text)
            code = item.name
        else:
            code = f"Witnesses.w{index:03d}"
        append_row(body, claims, code, word, parts)
    assert REPLACEMENTS.keys() <= {w.word for w in old}
    chain = " <|\n    ".join(f".cons {name}.mem" for name in claims)
    body.append(projected.wrap(f"""/-- Full words certified by the component partitions. -/
def words : List ℕ := {projected.nat_list(orders)}

theorem allRealised : AllRealised32 words :=
  {chain} <|
    .nil

theorem lowerBound : {len(orders)} ≤ realisedRows.ncard :=
  le_ncard_of_allRealised32 allRealised (by decide +kernel) (by decide +kernel)

end TopologyByExample.FinitePoset.ReducedPointComponents
"""))
    return "\n".join(body), orders


def generate_circles(point_count: int) -> str:
    body = [projected.HEADER, """public import TopologyByExample.Wip.FiniteT0ReducedPointComponents
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph
public import TopologyByExample.Wip.FiniteT0FullHomologyCertExamples
public import TopologyByExample.Wip.FiniteT0FullHomologyCertValues
public import TopologyByExample.Wip.FiniteT0FullPi1CertCircle

/-!
# Finite T₀ witnesses with circle components

Each space dismantles to a sum of four-point circles and points with at least one circle.
For the circle, height one gives asphericity. The edge-path presentation and integral
chain certificate supply the remaining homotopy properties.

Generated by `tools/gen_finite_t0_reduced.py`. Regenerate this file with that script.

The generator was written by Codex (OpenAI's AI model) using the projected witness generator
by Claude (Anthropic's AI model), both working under the direction of David R. MacIver,
who reviews this work and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.ReducedCircleComponents

open MapSearch Pi1Cert.Examples HomologyCert.Examples

/-- The nine homotopy coordinates of the four-point circle. -/
def circleData : ComponentHomotopyData circle4Code :=
  .ofCert ⟨false, true, false, true⟩ true circle4_pi1Values
    (iff_of_true (asphericalSpace_of_heightAtMostOne
      (show HeightAtMostOne circle4Code.Space by decide +kernel)) rfl)
    circle_sound (by decide +kernel)
"""]
    claims = []
    gen = projected.Generator([])
    for index, (word, down) in enumerate(CIRCLE_ROWS.items()):
        parts = pieces(down, circles=True)
        assert parts is not None
        u = word % (1 << 22) + ((word >> 31) << 22)
        item = gen.emit(index, projected.Witness(u, f"reduced {word}", down))
        assert not item.cores
        body.append(item.text)
        append_row(body, claims, item.name, word, parts)
    chain = " <|\n    ".join(f".cons {name}.mem" for name in claims)
    total = len(CIRCLE_ROWS) + point_count
    body.append(projected.wrap(f"""/-- Full words with at least one circle component. -/
def words : List ℕ := {projected.nat_list(CIRCLE_ROWS)}

theorem allRealised : AllRealised32 words :=
  {chain} <|
    .nil

theorem lowerBound : {total} ≤ realisedRows.ncard :=
  le_ncard_of_allRealised32 (ReducedPointComponents.allRealised.append allRealised)
    (by decide +kernel) (by decide +kernel)

end TopologyByExample.FinitePoset.ReducedCircleComponents
"""))
    return "\n".join(body)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--study", type=Path)
    args = parser.parse_args()
    source, orders = generate()
    if args.study:
        check_snapshot(args.study, orders)
        check_snapshot(args.study, CIRCLE_ROWS, circles=True)
    for path, text in [(OUTPUT, source), (CIRCLE_OUTPUT, generate_circles(len(orders)))]:
        if args.check:
            if not path.exists() or path.read_text() != text:
                raise SystemExit(f"stale generated file {path}")
        else:
            path.write_text(text)
    print(f"{len(orders) + len(CIRCLE_ROWS)} full words")


if __name__ == "__main__":
    main()
