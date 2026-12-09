/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaPair
public import TopologyByExample.OpenProblems.Solutions.Dimension.TargetReductions

/-!
# Four catalogue problems from a pair of spaces with a positive-dimensional product

Given spaces `C₁` and `S₂` with the properties of `SipachevaSpaces`, Sipacheva's groups
`G₁ = LinFreeBoolean C₁` and `supportSubgroup S₂ ≤ CantorFreeBoolean` satisfy the hypotheses of
`TargetReductions`, so they settle TBE-OP-2815, TBE-OP-0901 and TBE-OP-0243 negatively and
TBE-OP-0676 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension.SipachevaReduction

variable {C₁ : Type} [TopologicalSpace C₁] {S₂ : Set (ℕ → Bool)}

/-- The data of `SipachevaSpaces`, unpacked into a retraction of `G₁ × supportSubgroup S₂` onto
`C₁ × S₂`, together with the instances needed by the reductions. -/
theorem exists_retraction (h : SipachevaSpaces C₁ S₂) :
    TotallySeparatedSpace C₁ ∧ LindelofSpace (LinFreeBoolean C₁) ∧
    ∃ (s : C₁ × S₂ → LinFreeBoolean C₁ × supportSubgroup S₂)
      (r : LinFreeBoolean C₁ × supportSubgroup S₂ → C₁ × S₂),
      Continuous s ∧ Continuous r ∧ ∀ z, r (s z) = z := by
  obtain ⟨a, ha, hac, hbase⟩ := h.exists_tree
  refine ⟨totallySeparatedSpace_of_injective ha hac,
    lindelofSpace_linFreeBoolean h.lindelofSpace_pi, ?_⟩
  by_cases hne : Nonempty (C₁ × S₂)
  · obtain ⟨⟨x₀, y₀⟩⟩ := hne
    refine ⟨Prod.map ιLin inclS₂, Prod.map (retractionG₁ a x₀) (retractionS₂ y₀),
      continuous_ιLin.prodMap continuous_inclS₂,
      (continuous_retractionG₁ ha hac x₀ hbase).prodMap (continuous_retractionS₂ y₀),
      fun z => ?_⟩
    obtain ⟨x, y⟩ := z
    exact Prod.ext (retractionG₁_ιLin a x₀ x) (retractionS₂_inclS₂ y₀ y)
  · have : IsEmpty (C₁ × S₂) := not_nonempty_iff.1 hne
    exact absurd stronglyZeroDimensional_of_isEmpty h.not_stronglyZeroDimensional

/-- TBE-OP-2815 fails, given `SipachevaSpaces`. -/
theorem not_productRFactorizableAndSubgroupSigmaCompact_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductRFactorizableAndSubgroupSigmaCompactRFactorizable := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_productRFactorizableAndSubgroupSigmaCompact (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0901 fails, given `SipachevaSpaces`. -/
theorem not_moscowLindelofGroupProductDimFormula_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ TopologicalGroups.MoscowLindelofGroupProductDimFormula := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_moscowLindelofGroupProductDimFormula (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0676 holds, given `SipachevaSpaces`. -/
theorem moscowTopologicalGroupProductDimExceedsSum_of_spaces (h : SipachevaSpaces C₁ S₂) :
    Opit2Ch57To70.MoscowTopologicalGroupProductDimExceedsSum := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact moscowTopologicalGroupProductDimExceedsSum (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

/-- TBE-OP-0243 fails, given `SipachevaSpaces`. -/
theorem not_dikranjanShakhmatovSubgroupDimMonotonicity_of_spaces (h : SipachevaSpaces C₁ S₂) :
    ¬ TopologicalGroups.DikranjanShakhmatovSubgroupDimMonotonicity := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := exists_retraction h
  exact not_dikranjanShakhmatovSubgroupDimMonotonicity (LinFreeBoolean C₁) CantorFreeBoolean
    (C₁ × S₂) (supportSubgroup S₂) h.not_stronglyZeroDimensional s r hs hr hrs

end TopologyByExample.Dimension.SipachevaReduction
