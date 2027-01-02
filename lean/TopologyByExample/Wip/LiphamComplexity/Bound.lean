/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Codes
public import TopologyByExample.Axioms.CichonDiagram
import Mathlib.Tactic.Choose

/-!
# The covering number bound

If all binary colourings admit monochromatic cuts with countably many possible
open anchors in an analytic space connected after finite deletions of marks, then the
covering number of the meagre ideal is the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open Cardinal CardinalCharacteristics PiNat

local instance : PolishSpace Colouring := {}

private theorem no_isolated_colouring : ¬HasIsolatedPoint Colouring := by
  rintro ⟨c, hc⟩
  obtain ⟨_, ⟨t, n, rfl⟩, hct, hsub⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open
      (mem_singleton c) hc
  rw [← mem_cylinder_iff_eq.mp hct] at hsub
  have he := mem_singleton_iff.mp (hsub (update_mem_cylinder c n (!c n)))
  have H := congrFun he n
  rw [Function.update_self] at H
  exact (Bool.not_eq_self _).mp H

/-- A family of ℵ₁ meagre sets covering the binary colourings witnesses
`cov(ℳ) = ℵ₁`. -/
theorem cov_eq_of_meagre_cover {M : OmegaOne → Set Colouring}
    (hm : ∀ α, IsMeagre (M α)) (hcov : ∀ c, ∃ α, c ∈ M α) :
    meagreCoveringNumber = ℵ₁ := by
  refine le_antisymm ?_ aleph_one_le_meagreCoveringNumber
  rw [← meagreCoveringNumberOf_eq_baire _ no_isolated_colouring]
  have hle : meagreCoveringNumberOf Colouring ≤ #(range M) := by
    apply csInf_le'
    refine ⟨range M, ?_, ?_, rfl⟩
    · rintro _ ⟨α, rfl⟩
      exact hm α
    · rw [sUnion_range]
      exact eq_univ_of_forall fun c ↦ mem_iUnion.mpr (hcov c)
  refine (hle.trans mk_range_le).trans_eq ?_
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
  rw [mk_toType, Ordinal.card_omega]

variable {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X]
  {d : ℕ → X} {ι : Type*} [Countable ι]

/-- The obstruction with countably many possible pairs of anchors. -/
theorem cov_eq_of_cuts (a : ι → Anchors d)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X))
    (hcut : ∀ c, ∃ i b, c ∈ (a i).colours b) :
    meagreCoveringNumber = ℵ₁ := by
  choose M hm he using fun i b ↦ (a i).cover_colours b hx ht
  refine cov_eq_of_meagre_cover (M := fun α ↦ ⋃ i, ⋃ b, M i b α) (fun α ↦
    isMeagre_iUnion fun i ↦ isMeagre_iUnion fun b ↦ hm i b α) (fun c ↦ ?_)
  obtain ⟨i, b, hi⟩ := hcut c
  rw [← he i b] at hi
  obtain ⟨α, hα⟩ := mem_iUnion.mp hi
  exact ⟨α, mem_iUnion₂.mpr ⟨i, b, hα⟩⟩

/-- Under MA(ℵ₁) one colouring simultaneously splits all such cuts. -/
theorem exists_splitting_colouring (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    (a : ι → Anchors d)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ c, ∀ i b, c ∉ (a i).colours b := by
  by_contra! h
  exact maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one hMA
    (cov_eq_of_cuts a hx ht h)

end TopologyByExample.LiphamComplexity
