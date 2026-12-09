/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.Precompact
public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaTargets
public import TopologyByExample.OpenProblems.Solutions.Dimension.RetractObstruction
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageSipacheva

/-!
# A Lindelöf group times a precompact group that is not `ℝ`-factorizable

For spaces `C₁` and `S₂` with the properties of `SipachevaSpaces`, O. Sipacheva's groups
`G₁ = LinFreeBoolean C₁` (Lindelöf and Hausdorff) and `H = supportSubgroup S₂` (a subgroup of the
Cantor group, hence precompact and Hausdorff) have a product that is not `ℝ`-factorizable
(`not_isRFactorizableGroup_prod`). Wage's spaces provide such `C₁` and `S₂`
(`Wage.sipachevaSpaces_wage`), so `exists_lindelof_precompact_not_isRFactorizableGroup` gives a
Lindelöf Hausdorff group and a precompact Hausdorff group with a non-`ℝ`-factorizable product.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025), main theorem and Lemma 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable {C₁ : Type} [TopologicalSpace C₁] {S₂ : Set (ℕ → Bool)}

/-- Sipacheva's group `G₁` is Hausdorff and Lindelöf, and `G₁ × H` is not `ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_prod (h : SipachevaSpaces C₁ S₂) :
    T2Space (LinFreeBoolean C₁) ∧ LindelofSpace (LinFreeBoolean C₁) ∧
      ¬ IsRFactorizableGroup (LinFreeBoolean C₁ × supportSubgroup S₂) := by
  obtain ⟨_, hL, s, r, hs, hr, hrs⟩ := exists_retraction h
  have := nonarchimedeanGroup_subgroup (supportSubgroup S₂)
  exact ⟨inferInstance, hL, not_isRFactorizableGroup_of_retract h.not_stronglyZeroDimensional
    hs hr hrs⟩

/-- **A Lindelöf group and a precompact group with a non-`ℝ`-factorizable product.** -/
theorem exists_lindelof_precompact_not_isRFactorizableGroup :
    ∃ (G H : Type) (_ : Group G) (_ : Group H) (_ : TopologicalSpace G)
      (_ : TopologicalSpace H), IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      IsPrecompactGroup H ∧ T2Space H ∧ ¬ IsRFactorizableGroup (G × H) := by
  obtain ⟨h1, h2, h3⟩ := not_isRFactorizableGroup_prod Wage.sipachevaSpaces_wage
  exact ⟨_, _, _, _, _, _, inferInstance, h1, h2,
    isPrecompactGroup_supportSubgroup Wage.wageS₂, inferInstance, h3⟩

end TopologyByExample.Dimension.SipachevaReduction
