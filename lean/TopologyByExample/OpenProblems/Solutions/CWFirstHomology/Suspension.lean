/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CWComplexes
public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.SuspensionCells

/-!
# The suspension of the real projective plane

The suspension is simply connected, but its second integral homology is cyclic of order two.
This gives positive answers to TBE-OP-4966 and TBE-OP-4976.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.ProjectiveSuspension

open CWManifolds CWComplexes FrontierMined

local instance : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

local instance : CWComplexSpace RealProjectivePlane := realProjectivePlane_cwComplexSpace

local instance : SimplyConnectedSpace (Suspension RealProjectivePlane) :=
  Suspension.simplyConnected

/-- The suspension isomorphism and degree-one Hurewicz compute the second homology. -/
def secondHomology :
    SingularHomology ℤ (Suspension RealProjectivePlane) 2 ≃ₗ[ℤ] ZMod 2 := by
  let x : RealProjectivePlane := Classical.arbitrary _
  have := realProjectivePlane_abelianFundamentalGroup
  let e := Classical.choice (realProjectivePlane_fundamentalGroupMulEquiv x)
  let h : SingularHomology ℤ RealProjectivePlane 1 ≃+ ZMod 2 :=
    MulEquiv.toAdditiveLeft ((abelianFundamentalGroupMulEquivH1 x).symm.trans e)
  exact (Suspension.homologyEquiv ℤ (n := 1) le_rfl).trans h.toIntLinearEquiv

/-- There is nontrivial integral homology torsion in degree two. -/
theorem not_torsionFreeHomology :
    ¬TorsionFreeHomologySpace (Suspension RealProjectivePlane) := by
  intro h
  have he := h.out 2 (secondHomology.symm 1) 2 (by decide) (by
    rw [← map_nsmul, show (2 : ℕ) • (1 : ZMod 2) = 0 by decide, map_zero])
  exact one_ne_zero (secondHomology.symm.injective (he.trans (map_zero _).symm))

/-- TBE-OP-4966. The fundamental group is torsion-free but the homology is not. -/
theorem proved4966 :
    CompactConnectedCwComplexesRowMUA2x005TorsionFreeFundamentalGroupAndNotToH3894A4 :=
  ⟨Suspension RealProjectivePlane, inferInstance, inferInstance, inferInstance,
    Suspension.cwComplexSpace, simplyConnected_torsionFreeFundamentalGroup,
    not_torsionFreeHomology⟩

/-- TBE-OP-4976. First homology vanishes even though higher homology has torsion. -/
theorem proved4976 :
    CompactConnectedCwComplexesRowMUA2x015TrivialFirstHomologyAndNotTorsionFrH879AE5 :=
  ⟨Suspension RealProjectivePlane, inferInstance, inferInstance, inferInstance,
    Suspension.cwComplexSpace, not_torsionFreeHomology, simplyConnected_trivialFirstHomology⟩

end TopologyByExample.OpenProblems.Solutions.ProjectiveSuspension
