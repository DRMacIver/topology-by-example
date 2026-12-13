"""Certify a rigid semiregular witness from the aspherical Higman block model."""

from __future__ import annotations

import argparse

import finite_t0_higman_blocks as blocks
from finite_poset_search import upper_sets
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
from gen_finite_t0_regular import rational_proof

OUTPUT = finite.DIRECTORY / "FiniteT0FastHigman.lean"
WORD = 2090345664
NAMESPACE = "TopologyByExample.FinitePoset.FastHigman"


def extension(core: tuple[int, ...]) -> tuple[int, ...]:
    """Separate principal upsets by the maximal points above them."""
    up = upper_sets(core)
    maxima = sum(u for u in up if u.bit_count() == 1)
    # If i is not above j but every maximum above i lies above j,
    # a new point immediately above i distinguishes their upsets.
    sites = [i for i, u in enumerate(up)
             if any(not u & maxima & ~v and not (v >> i) & 1 for v in up)]
    # Mark one block to break the cyclic symmetry.
    assert 33 not in sites
    sites.append(33)
    return core + tuple(core[j] | (1 << (len(core) + i)) for i, j in enumerate(sites))


def generate() -> str:
    down = tuple(blocks.encode(blocks.build_higman()).rows)
    (_, trace, kept, core), = finite.reduced.components(down)
    header = finite.graphs.header(
        ["FullHigmanAsphericalTop", "FullHomologyCertValues", "FastPerm", "FastPairs"],
        "A rigid semiregular space with Higman's fundamental group",
        """Dismantling the four blocks leaves a 97-point core. Transfer asphericity
and the fundamental group along this equivalence and compute homology on
the core. Adding 49 maximal points gives a rigid semiregular extension.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_higman.py")
    header = header.replace("module\n", "module\n\npublic import "
                            "TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
    cert, _ = finite.hom.lean_fast_certificate(
        "BlocksCore", core, "The beat core of the cyclic arrangement of four blocks.")
    mask = sum(1 << i for i in kept)
    nl = finite.projected.nat_list
    transfer = """end TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.FinitePoset.FastHigman
open Pi1Cert HigmanAspherical HomologyCert.BlocksCore

set_option maxRecDepth 20000
/-- Upper sets of the original 161-point order. -/
def ups : List ℕ := UPSLIST

theorem ups_ok : higmanBlocksCode.upsOK ups = true :=
  Code.upsOK_of_transposeOK (by decide +kernel)

theorem dis_ok : higmanBlocksCode.checkDismantle ups (2 ^ higmanBlocksCode.n - 1)
    TRACE MASK = true := by decide +kernel

theorem emb_ok : higmanBlocksCode.embedCheck code EMB MASK = true := by decide +kernel

theorem hom : Nonempty (ContinuousMap.HomotopyEquiv code.Space higmanBlocksCode.Space) := by
  obtain ⟨e, he⟩ := Code.exists_equiv_of_embedCheck emb_ok
  exact ⟨(homeomorphOfOrderEquiv e he).toHomotopyEquiv.trans
    (homotopyEquivOfDismantles (Code.dismantles_univ ups_ok dis_ok)).symm⟩

theorem pi : (⟨false, false, false, true⟩ : Pi1Values).Agrees code.Space := by
  obtain ⟨e⟩ := hom
  have v := higmanBlocks_pi1Values
  exact {
    simplyConnected := e.simplyConnectedSpace_iff.trans v.simplyConnected
    abelianFundamentalGroup :=
      (CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).trans
        v.abelianFundamentalGroup
    finiteFundamentalGroup :=
      (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).trans v.finiteFundamentalGroup
    torsionFreeFundamentalGroup :=
      (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans
        v.torsionFreeFundamentalGroup }

theorem asph : AsphericalSpace code.Space := by
  obtain ⟨e⟩ := hom
  exact (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).mpr inferInstance

/-- The homotopy coordinates of the core. -/
def blocksData : ComponentHomotopyData code :=
  .ofFast ⟨false, false, false, true⟩ true pi (iff_of_true asph rfl) ok low_ok

open MapSearch

/-- Code of the common core for the homotopy checks. -/
abbrev blocksCode := HomologyCert.BlocksCore.code

/-- The same order for the fixed-point argument. -/
abbrev core00 := blocksCode
"""
    transfer = (transfer.replace("UPSLIST", nl(upper_sets(down))).replace("TRACE", str(trace))
                .replace("MASK", str(mask)).replace("EMB", nl(kept)))
    body = [header, """namespace TopologyByExample.FinitePoset.HomologyCert

open Code

set_option linter.longDeclaration false
""", cert, finite.projected.wrap(transfer), rational_proof("core00", "BlocksCore")]
    text = finite.row_body(body, NAMESPACE, [("blocks", core)], {WORD: extension(core)}, [WORD],
                           fixed=(finite.projected.CoreClass(0, core),), compact_maps=True)
    return compact.reuse_upper_sets(compact.column_checks(text))


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    text = generate()
    if args.check:
        if OUTPUT.read_text() != text:
            raise SystemExit(f"stale generated file {OUTPUT}")
    else:
        OUTPUT.write_text(text)


if __name__ == "__main__":
    main()
