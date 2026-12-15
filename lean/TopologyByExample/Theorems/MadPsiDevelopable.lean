/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MADPsiSpace
public import TopologyByExample.Theorems.Develop

/-!
# Ψ-spaces are developable

For every family `𝒜` of subsets of `ℕ`, the Ψ-space `PsiSpace 𝒜` is developable: at level `n`, an
isolated point `m` is assigned the set `{m}`, and an added point `p_A` the basic neighbourhood
`{p_A} ∪ (A ∖ {0, …, n - 1})`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

open PsiSpace

variable {𝒜 : Set (Set ℕ)}

/-- The Ψ-space of any family of subsets of `ℕ` is developable. -/
theorem developable_psiSpace : Develop.Developable (PsiSpace 𝒜) := by
  refine ⟨fun n x ↦ PsiSpace.casesOn x (fun m ↦ {PsiSpace.nat m})
    (fun A ↦ basic A (Finset.range n)), ?_, ?_⟩
  · intro n x
    cases x with
    | nat m => exact ⟨isOpen_singleton_nat m, rfl⟩
    | point A => exact ⟨isOpen_basic A _, mem_basic A _⟩
  · intro x U hU
    cases x with
    | nat m =>
      refine ⟨m + 1, ?_⟩
      intro y hy
      cases y with
      | nat m' =>
        have : m = m' := by simpa using hy
        subst this
        simpa using mem_of_mem_nhds hU
      | point A =>
        exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self m)) (inl_mem_basic_iff.mp hy).2
    | point A =>
      obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hU
      refine ⟨F.sup id + 1, ?_⟩
      intro y hy
      cases y with
      | nat m' => exact absurd hy (by simp)
      | point B =>
        have hBA : A = B := inr_mem_basic_iff.mp hy
        subst hBA
        refine Subset.trans ?_ hF
        rintro z (hz | ⟨m, hm, rfl⟩)
        · exact Or.inl hz
        · refine Or.inr ⟨m, ⟨hm.1, fun hmF ↦ hm.2 ?_⟩, rfl⟩
          simp only [Finset.coe_range, mem_Iio]
          have := Finset.le_sup (f := id) hmF
          simp only [id] at this
          omega

end TopologyByExample.SatX2
