"""Generate full finite T₀ row proofs for the remaining graph cores.

Use --check for source freshness and --study PATH to compare with a reduction snapshot.
"""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).parent))
import finite_t0_homology_certificates as hom  # noqa: E402
import finite_t0_pi1_certificates as pi  # noqa: E402
import gen_finite_t0_reduced as reduced  # noqa: E402
import gen_finite_t0_witnesses as projected  # noqa: E402
from finite_poset_search import Order  # noqa: E402

CORES = reduced.OUTPUT.with_name("FiniteT0ReducedGraphCores.lean")
ROWS = reduced.OUTPUT.with_name("FiniteT0ReducedGraphs.lean")


def select(path: Path) -> dict[int, Order]:
    from finite_t0_reduce import down_of_encoding, height

    orders = {}
    for record in json.loads(path.read_text())["witnesses"]:
        down = down_of_encoding(record["n"], record["encoding"])
        cores = [sub for _, _, _, sub in reduced.components(down)]
        if all(len(c) <= 4 for c in cores) or any(height(c) > 1 for c in cores):
            continue
        word = int(record["row"][::-1], 2)
        if word in orders:
            raise ValueError(f"duplicate row {word}")
        orders[word] = down
    return orders


GRAPH_ROWS: dict[int, Order] = {
    612368384: (1, 2, 4, 8, 16, 35, 67, 156, 284),
    612368512: (1, 2, 4, 8, 16, 32, 68, 136, 273, 546, 1036, 2060, 4145, 8242),
    612369408: (1, 2, 4, 8, 16, 32, 67, 133, 262, 536, 1064, 2096, 4152, 8248),
    612369536: (1, 2, 4, 8, 16, 32, 64, 128, 272, 544, 1029, 2058, 4161, 8322, 16464, 32928,
        65620, 131240),
    612372480: (1, 2, 4, 8, 19, 35, 76, 140, 268),
    612372608: (1, 2, 4, 8, 19, 35, 76, 140, 268, 524, 1292, 2572),
    612373504: (1, 2, 4, 8, 17, 34, 68, 136, 259, 515, 1036, 2060, 4108),
    612373632: (1, 2, 4, 8, 16, 32, 68, 136, 273, 545, 1042, 2082, 4108, 8204, 16432, 32816),
    612376576: (1, 2, 4, 15, 23),
    612376704: (1, 2, 4, 8, 21, 42, 77, 142),
    612377600: (1, 2, 4, 8, 23, 43, 77, 142),
    612377728: (1, 2, 4, 8, 17, 34, 68, 136, 268, 524, 1039, 2063),
    612380672: (1, 2, 7, 11, 19),
    612380800: (1, 2, 7, 11, 17, 34, 99, 147),
    612381696: (1, 2, 5, 10, 19, 35, 67),
    612381824: (1, 2, 4, 8, 21, 41, 70, 138, 268, 524),
    613416960: (1, 2, 4, 8, 16, 48, 81, 145, 270, 526),
    613417088: (1, 2, 4, 8, 16, 35, 67, 148, 280, 540),
    613417152: (1, 2, 4, 8, 16, 36, 73, 146, 268, 525, 1040, 3090),
    613417984: (1, 2, 4, 8, 16, 33, 66, 131, 259, 524, 1044, 2072, 4124),
    613418112: (1, 2, 4, 8, 16, 33, 66, 131, 259, 524, 1044, 2072, 6168, 10268),
    613418176: (1, 2, 4, 8, 16, 32, 65, 130, 260, 520, 1042, 2084, 4121, 8218, 16416, 49184, 81956),
    613421056: (1, 2, 4, 8, 18, 35, 67, 140, 268, 524),
    613421184: (1, 2, 4, 8, 19, 35, 76, 140, 268, 780),
    613421248: (1, 2, 4, 8, 19, 44, 66, 136, 260, 579, 1292, 2444),
    613422080: (1, 2, 4, 8, 16, 32, 67, 133, 262, 536, 1064, 2096, 4144),
    613422208: (1, 2, 4, 8, 16, 34, 68, 137, 273, 518, 1030, 2072, 4120),
    613422272: (1, 2, 4, 8, 17, 34, 69, 138, 260, 520, 1032, 2308, 4616, 9224, 16645, 33802, 67082),
    613425152: (1, 2, 4, 8, 30, 47),
    613425280: (1, 2, 4, 13, 22, 39),
    613425344: (1, 2, 4, 10, 21, 38, 71),
    613426176: (1, 2, 4, 11, 21, 38, 71),
    613426304: (1, 2, 4, 9, 18, 37, 70, 135),
    613426368: (1, 2, 4, 8, 20, 35, 73, 140, 270),
    613429248: (1, 2, 6, 11, 19, 35),
    613429376: (1, 2, 7, 11, 18, 51),
    613429440: (1, 2, 7, 10, 17, 51, 91),
    613430272: (1, 2, 4, 11, 21, 37, 70, 134),
    613430400: (1, 2, 4, 11, 21, 38, 70),
    613430464: (1, 2, 4, 11, 22, 36, 101, 166),
    614465536: (1, 2, 4, 8, 16, 60, 92),
    614465664: (1, 2, 4, 8, 16, 32, 64, 128, 276, 552, 1092, 2184, 4180, 8360, 16448, 32896,
        82000, 164000),
    614466560: (1, 2, 4, 8, 16, 32, 92, 172, 308, 568),
    614466688: (1, 2, 4, 8, 16, 32, 84, 164, 280, 552, 1076, 2104),
    614469632: (1, 2, 4, 8, 28, 44, 76),
    614469760: (1, 2, 4, 8, 16, 32, 64, 128, 260, 520, 1104, 2208, 4160, 8320, 16448, 32896,
        82000, 164000, 282704, 565408),
    614470656: (1, 2, 4, 8, 20, 40, 76, 140, 268),
    614470784: (1, 2, 4, 8, 16, 32, 68, 136, 276, 552, 1040, 2080, 4112, 8224, 16400, 32800,
        66576, 133152, 266256, 532512, 1064976, 2129952, 4195348, 8390696, 16781328, 33562656,
        67125264, 134250528, 285216784, 570433568, 1140867088, 2281734176, 4311748628, 8623497256,
        17246994448, 34493988896, 85966471184, 171932942368, 292124901396, 584249802792),
    615514112: (1, 2, 4, 8, 16, 62, 94),
    615514240: (1, 2, 4, 8, 28, 46, 78),
    615514304: (1, 2, 4, 8, 28, 46, 72, 206),
    615515136: (1, 2, 4, 8, 22, 42, 76, 142),
    615515264: (1, 2, 4, 8, 24, 38, 74, 140, 270),
    615515328: (1, 2, 4, 8, 22, 42, 78, 136, 392, 652),
    615518208: (1, 2, 4, 14, 22, 38, 70),
    615518336: (1, 2, 4, 8, 28, 44, 72, 204),
    615518400: (1, 2, 4, 8, 18, 44, 72, 132, 396, 716),
    615519232: (1, 2, 4, 10, 20, 38, 70, 134, 262),
    615519360: (1, 2, 4, 8, 16, 44, 84, 152, 280),
    615519424: (1, 2, 4, 8, 16, 38, 74, 140, 264, 528, 1040, 2312, 4624, 9232, 16652, 33808,
        99344, 165392),
    631247872: (1, 2, 4, 8, 16, 44, 84, 152),
    632292544: (1, 2, 4, 8, 16, 34, 80, 140, 276, 538),
    632296448: (1, 2, 4, 8, 22, 42, 76),
    2761949184: (1, 2, 4, 8, 16, 32, 124, 188),
    2761949312: (1, 2, 4, 8, 16, 32, 84, 168, 308, 568),
    2761950208: (1, 2, 4, 8, 16, 32, 68, 136, 272, 544, 1084, 2108),
    2761950336: (1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1028, 2056, 4112, 8224, 16448, 32896,
        65792, 131584, 262416, 524832, 1048900, 2097800, 4194640, 8389280),
    2761953280: (1, 2, 4, 8, 28, 44, 76, 140),
    2761953408: (1, 2, 4, 8, 28, 44, 68, 136, 396, 588),
    2761954304: (1, 2, 4, 8, 20, 40, 76, 140, 268, 524),
    2761954432: (1, 2, 4, 8, 16, 32, 84, 164, 280, 552, 1072, 2096),
    2762997760: (1, 2, 4, 8, 30, 46),
    2762997888: (1, 2, 4, 8, 26, 44, 78),
    2762997952: (1, 2, 4, 8, 20, 42, 76, 142),
    2762998784: (1, 2, 4, 8, 18, 36, 72, 142, 270),
    2762998912: (1, 2, 4, 8, 18, 36, 74, 140, 270),
    2762998976: (1, 2, 4, 8, 18, 38, 78, 136, 392, 652),
    2763001856: (1, 2, 4, 14, 22, 38),
    2763001984: (1, 2, 4, 14, 22, 36, 102),
    2763002048: (1, 2, 4, 14, 20, 34, 102, 182),
    2763002880: (1, 2, 4, 10, 20, 38, 70, 134),
    2763003008: (1, 2, 4, 8, 22, 42, 76, 140),
    2763003072: (1, 2, 4, 8, 22, 44, 72, 202, 332),
    2776630400: (1, 2, 4, 8, 16, 32, 64, 128, 257, 514, 1088, 2176, 4116, 8232, 16452, 32904,
        65617, 131234),
    2776642560: (1, 2, 4, 11, 21, 38),
    2777677824: (1, 2, 4, 8, 16, 32, 70, 138, 268, 560, 1073),
    2777678848: (1, 2, 4, 8, 16, 32, 64, 129, 262, 522, 1036, 2096, 4176, 8289),
    2777679040: (1, 2, 4, 8, 16, 32, 65, 136, 272, 518, 1034, 2096, 4109, 8224, 24608, 41008),
    2777682944: (1, 2, 4, 8, 16, 32, 96, 131, 261, 518, 1048, 2088, 4144),
    2777683136: (1, 2, 4, 8, 16, 36, 67, 137, 276, 520, 1040, 2568, 5136, 8714, 17428),
    2777687040: (1, 2, 4, 8, 24, 40, 72, 131, 261, 526),
    2777687232: (1, 2, 4, 8, 17, 40, 70, 138, 269),
}


def graph_cores() -> list[Order]:
    candidates = {sub for down in GRAPH_ROWS.values()
                  for _, _, _, sub in reduced.components(down) if len(sub) > 4}
    cores = []
    for sub in sorted(candidates, key=lambda c: (len(c), c)):
        if not any(projected.isomorphism(c, sub) is not None for c in cores):
            cores.append(sub)
    return cores


def target(core: Order) -> pi.Target:
    # Removing the spanning tree leaves one generator per remaining edge.
    rank = sum(x.bit_count() - 1 for x in core) - len(core) + 1
    if rank == 1:
        return pi.targets()["free1"]
    assert rank in (2, 3, 5)
    name = f"free{rank}"
    sc, fin = pi._infinite(f"{name}_infinite")
    return pi.Target(name, pi.gc.Pres(rank, []), (False, False, False, True),
                     (sc, pi._no(f"not_comm_of_ne {name}_not_commute"),
                      fin, pi._yes(f"{name}_torsionFree")))


def header(imports: list[str], title: str, description: str) -> str:
    return projected.HEADER + "\n" + "\n".join(
        f"public import TopologyByExample.Wip.FiniteT0{mod}" for mod in imports
    ) + f"""

/-!
# {title}

{description}

Generated by `tools/gen_finite_t0_graphs.py`. Regenerate this file with that script.

The generator was written by Codex (OpenAI's AI model) using certificate generators by
Claude (Anthropic's AI model), both working under the direction of David R. MacIver,
who reviews this work and is responsible for it.
-/

@[expose] public section
"""


FREE_FIVE = """
namespace TopologyByExample.GroupCert.Examples

/-- The free group of rank five. -/
def free5 : Pres := ⟨5, []⟩

/-- Send the first generator to one and all others to zero. -/
def free5Z : ZRep := ⟨[1, 0, 0, 0, 0]⟩

theorem free5Z_check : free5Z.check free5 = true := by decide +kernel

theorem free5_infinite : Infinite free5.Group :=
  ZRep.infinite free5Z_check (w := [0]) (by decide +kernel)

/-- A permutation representation detecting a noncommuting pair. -/
def free5Sym3 : PermRep :=
  ⟨3, 2, [9, 33, 36, 36, 36], [18, 33, 36, 36, 36]⟩

theorem free5Sym3_check : free5Sym3.check free5 = true := by decide +kernel

theorem free5_not_commute :
    free5.elem [0] * free5.elem [2] ≠ free5.elem [2] * free5.elem [0] :=
  PermRep.not_commute free5Sym3_check (i := 0) (by decide) (by decide +kernel)

theorem free5_torsionFree : TorsionFree free5.Group := free5.torsionFree_of_rels_eq_nil rfl

end TopologyByExample.GroupCert.Examples
"""


def generate_cores(cores: list[Order]) -> str:
    em = pi.gc.Emitter()
    em.add(header(["FullPi1CertBridge", "FullAsphericalCertGraph", "FullHomologyCertValues"],
                  "Homotopy data of connected graph cores",
                  """The edge-path presentations are free after deleting the spanning tree.
Height one gives asphericity. Integral chain certificates compute homology."""))
    em.add(FREE_FIVE)
    em.add("""namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false
""")
    for i, core in enumerate(cores):
        em.add(hom.lean_fast_certificate(f"Graph{i}", core, f"Graph core {i}.")[0])
    em.add("""end TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples
""")
    for i, core in enumerate(cores):
        name = f"graph{i}"
        tg = target(core)
        model = pi.Model(name, "", f"graph core {i}", core, tg.lean)
        cert = pi.certify(model, tg)
        assert cert.order == core
        pi.emit_body(em, cert)
        values = ", ".join(map(pi.lean_bool, tg.values))
        em.add(f"""/-- The nine homotopy coordinates of graph core {i}. -/
def {name}Data : ComponentHomotopyData {name}Code :=
  .ofFast ⟨{values}⟩ true {name}_pi1Values
    (iff_of_true (asphericalSpace_of_heightAtMostOne
      (show HeightAtMostOne {name}Code.Space by decide +kernel)) rfl)
    HomologyCert.Graph{i}.ok HomologyCert.Graph{i}.low_ok
""")
    em.add(pi.FOOTER)
    return em.render()


def pieces(down: Order, cores: list[Order]) -> list[str]:
    return named_pieces(down, [(f"graph{i}", c) for i, c in enumerate(cores)])


def named_pieces(down: Order, cores: list[tuple[str, Order]]) -> list[str]:
    """Record the embedding of each named core in the original order."""
    result = []
    for mask, trace, kept, sub in reduced.components(down):
        if len(kept) == 1:
            code, proof = "pointCode", "pointData"
        elif sub == reduced.CIRCLE:
            code, proof = "circle4Code", "ReducedCircleComponents.circleData"
        else:
            for name, core in cores:
                iso = projected.isomorphism(core, sub)
                if iso is not None:
                    kept = [kept[j] for j in iso]
                    code, proof = f"{name}Code", f"{name}Data"
                    break
            else:
                raise ValueError(f"missing graph core {sub}")
        mask_core = sum(1 << i for i in kept)
        result.append(f"⟨{mask}, {trace}, {mask_core}, {code}, {projected.nat_list(kept)}, {proof}⟩")
    return result


def generate_rows(cores: list[Order]) -> str:
    body = [header(["ReducedCircleComponents", "ReducedGraphCores"],
                   "Finite T₀ witnesses with graph cores",
                   """Beat deletions reduce each connected component to a graph.
Each partition records the embedding of the certified graph back into the witness."""),
            """namespace TopologyByExample.FinitePoset.ReducedGraphs

open MapSearch Pi1Cert.Examples
"""]
    claims = []
    gen = projected.Generator([])
    for index, (word, down) in enumerate(GRAPH_ROWS.items()):
        u = word % (1 << 22) + ((word >> 31) << 22)
        item = gen.emit(index, projected.Witness(u, f"reduced {word}", down))
        assert not item.cores
        body.append(item.text)
        reduced.append_row(body, claims, item.name, word, pieces(down, cores))
    chain = " <|\n    ".join(f".cons {name}.mem" for name in claims)
    total = len(reduced.generate()[1]) + len(reduced.CIRCLE_ROWS) + len(GRAPH_ROWS)
    body.append(projected.wrap(f"""/-- Full words with a graph core of more than four points. -/
def words : List ℕ := {projected.nat_list(GRAPH_ROWS)}

theorem allRealised : AllRealised32 words :=
  {chain} <|
    .nil

theorem lowerBound : {total} ≤ realisedRows.ncard :=
  le_ncard_of_allRealised32
    ((ReducedPointComponents.allRealised.append ReducedCircleComponents.allRealised).append
      allRealised) (by decide +kernel) (by decide +kernel)

end TopologyByExample.FinitePoset.ReducedGraphs
"""))
    return "\n".join(body)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--study", type=Path)
    args = parser.parse_args()
    if args.study:
        orders = select(args.study)
        if orders.keys() != GRAPH_ROWS.keys():
            raise ValueError(f"changed rows {orders.keys() ^ GRAPH_ROWS.keys()}")
        for word, down in orders.items():
            if projected.isomorphism(GRAPH_ROWS[word], down) is None:
                raise ValueError(f"different witness for {word}")
    cores = graph_cores()
    for path, text in [(CORES, generate_cores(cores)), (ROWS, generate_rows(cores))]:
        if args.check:
            if not path.exists() or path.read_text() != text:
                raise SystemExit(f"stale generated file {path}")
        else:
            path.write_text(text)
    print(f"{len(GRAPH_ROWS)} full words using {len(cores)} additional cores")


if __name__ == "__main__":
    main()
