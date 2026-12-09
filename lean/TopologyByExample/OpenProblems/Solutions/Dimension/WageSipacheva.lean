/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageExample
public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaPair

/-!
# Wage's spaces satisfy the hypotheses of Sipacheva's construction

`sipachevaSpaces_wage`: the refined Cantor space `wageC₁` and the subspace `wageS₂` of the Cantor
space form a `SipachevaSpaces` pair: the identity map to the Cantor space is an injective
continuous tree coding with a base of tree-closed open sets, all finite powers of `wageC₁` are
Lindelöf, and `wageC₁ × wageS₂` is not strongly zero-dimensional.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-- A set whose image in the Cantor space is closed is tree-closed for the identity coding. -/
theorem treeClosed_of_isClosed_image {F : Set wageC₁}
    (hF : IsClosed ((toRefined wageData).symm '' F)) :
    TreeClosed (toRefined wageData).symm F := by
  intro y hy
  have hny : (toRefined wageData).symm y ∉ (toRefined wageData).symm '' F := by
    rintro ⟨z, hz, he⟩
    exact hy ((toRefined wageData).symm.injective he ▸ hz)
  obtain ⟨N, hN⟩ := mem_nhds_cantor_iff.mp (hF.isOpen_compl.mem_nhds hny)
  refine ⟨N, fun z hz hzF => hN (PiNat.mem_cylinder_iff.mpr hz) ⟨z, hzF, rfl⟩⟩

/-- **Wage's spaces form a pair as required by Sipacheva's free Boolean group construction.** -/
theorem sipachevaSpaces_wage : SipachevaSpaces wageC₁ wageS₂ where
  exists_tree := by
    obtain ⟨hc, B, hB, hBc⟩ := exists_isTopologicalBasis_wageC₁
    refine ⟨(toRefined wageData).symm, (toRefined wageData).symm.injective, hc,
      fun x U hU => ?_⟩
    obtain ⟨F, hFB, hxF, hFU⟩ := hB.mem_nhds_iff.mp hU
    exact ⟨F, (hBc F hFB).1.isOpen, treeClosed_of_isClosed_image (hBc F hFB).2, hxF, hFU⟩
  lindelofSpace_pi := lindelofSpace_pi_wageC₁
  not_stronglyZeroDimensional := not_stronglyZeroDimensional_wage

end TopologyByExample.Dimension.Wage
