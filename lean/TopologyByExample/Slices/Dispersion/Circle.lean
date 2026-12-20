/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Summand
public import TopologyByExample.Spaces.CWCircleBase
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Slices.Dispersion.TailCover

/-!
# The circle as a disjoint summand

Its first homology is nontrivial, its total homology is finitely generated, and
its fundamental group is torsion-free. Rotating the real-line chart supplies
a contractible neighbourhood of each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Pilot

open CWManifolds LocalHomotopy PolishSpaces

private theorem circle_semi : SemiContractible Circle := by
  apply semi_of_weak
  intro x
  obtain ⟨φ⟩ := Circle.nonempty_onePoint_real_homeomorph
  let c := x * (φ ((0 : ℝ) : OnePoint ℝ))⁻¹
  let e (t : ℝ) := c * φ (t : OnePoint ℝ)
  have he : IsOpenEmbedding e := (Homeomorph.mulLeft c).isOpenEmbedding.comp
    (φ.isOpenEmbedding.comp OnePoint.isOpenEmbedding_coe)
  exact ⟨range e, he.isOpen_range.mem_nhds ⟨0, by simp [e, c]⟩,
    he.isEmbedding.toHomeomorph.contractibleSpace_iff.mp
      (inferInstance : ContractibleSpace ℝ)⟩

/-- The circle turns off trivial first homology alone among the four summand signs. -/
theorem circleSummand : Summand Circle True True True False := by
  have := circle_dimAtMostOne
  exact ⟨⟨1⟩, Alpha.firstCountable, inferInstance,
    dimAtMostOne_secondCountable_regular_countableDimensional, CountablePiWeight.of_second,
    iff_true_intro circle_finitelyGeneratedHomology,
    iff_true_intro circle_hasCountableDispersionSet,
    circle_semi, strong_of_paracompact, subparacompact_compact,
    iff_true_intro circle_torsionFreeFundamentalGroup,
    iff_false_intro circle_not_trivialFirstHomology,
    ⟨_, isBasis_countableBasis _, (le_aleph0_iff_set_countable.mpr
      (countable_countableBasis _)).trans aleph0_le_continuum⟩⟩

end TopologyByExample.Pilot
