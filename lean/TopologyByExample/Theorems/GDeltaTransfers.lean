/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DyadicStepFunctionsProperties
public import TopologyByExample.Theorems.SeparationMore

/-!
# Second countable spaces in which closed sets are `Gδ`

In a second countable space every closed set is a `Gδ` set as soon as the complements of the members
of one subbase are `Gδ` sets. So the class of second countable spaces with this property is closed
under countable powers and spaces of dyadic step functions.

## Main statements

* `TopologyByExample.GDeltaSpace.of_subbasis`: the criterion.
* `TopologyByExample.gDeltaSpace_pi_nat`, `TopologyByExample.DyadicSteps.gDeltaSpace`: the two
  constructions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample

variable {X : Type*} [t : TopologicalSpace X]

/-- In a second countable space it is enough to know that the complements of the members of a
subbase are `Gδ` sets. -/
theorem GDeltaSpace.of_subbasis [SecondCountableTopology X] {S : Set (Set X)}
    (hS : t = generateFrom S) (h : ∀ s ∈ S, IsGδ sᶜ) : GDeltaSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  obtain ⟨T, hT, hTK⟩ := (isTopologicalBasis_of_subbasis hS).open_eq_sUnion hK.isOpen_compl
  obtain ⟨T', hT', hsub, he⟩ := isOpen_sUnion_countable T fun s hs ↦
    (isTopologicalBasis_of_subbasis hS).isOpen (hT hs)
  rw [← compl_compl K, hTK, ← he, compl_sUnion]
  refine .sInter (forall_mem_image.mpr fun s hs ↦ ?_) (hT'.image _)
  obtain ⟨F, ⟨hF, hFS⟩, rfl⟩ := hT (hsub hs)
  change IsGδ (⋂₀ F)ᶜ
  rw [compl_sInter, sUnion_image]
  exact .biUnion hF fun s hs ↦ h s (hFS hs)

/-- A countable power of a second countable space whose closed sets are `Gδ` has the same
property. -/
theorem gDeltaSpace_pi_nat [SecondCountableTopology X] [GDeltaSpace X] : GDeltaSpace (ℕ → X) := by
  refine .of_subbasis pi_eq_generateFrom ?_
  rintro _ ⟨s, i, hs, rfl⟩
  have h : ((i : Set ℕ).pi s)ᶜ = ⋃ a ∈ i, (fun x : ℕ → X ↦ x a) ⁻¹' (s a)ᶜ := by
    ext x
    simp [Set.mem_pi]
  rw [h]
  exact .biUnion i.finite_toSet fun a ha ↦
    (GDeltaSpace.out (hs a ha).isClosed_compl).preimage (continuous_apply a)

/-- The dyadic step functions with values in a second countable space whose closed sets are `Gδ`
form a space with the same property. -/
theorem DyadicSteps.gDeltaSpace [SecondCountableTopology X] [GDeltaSpace X] :
    GDeltaSpace (DyadicSteps X) := by
  have := DyadicSteps.secondCountableTopology_iff.mpr ‹SecondCountableTopology X›
  refine .of_subbasis rfl ?_
  rintro _ ⟨C, U, r, hC, hU, rfl⟩
  obtain ⟨V, hV, hVU⟩ := isGδ_iff_eq_iInter_nat.mp (GDeltaSpace.out hU.isClosed_compl)
  let W : ℕ → Set X := fun n ↦ ⋂ k ∈ Finset.range (n + 1), V k
  have hW (n) : IsOpen (W n) := isOpen_biInter_finset fun k _ ↦ hV k
  have hUW (n) : Uᶜ ⊆ W n := hVU ▸ fun x hx ↦ mem_iInter₂.mpr fun k _ ↦ mem_iInter.mp hx k
  have h : (DyadicSteps.many C U r)ᶜ = ⋂ n : ℕ,
      DyadicSteps.many C (W n) (DyadicSteps.coins.real C - (r + 1 / (n + 1))) := by
    ext g
    simp only [DyadicSteps.many, mem_compl_iff, mem_ofPred_eq, not_lt, mem_iInter]
    have hc := DyadicSteps.coins_inter_compl C g U
    constructor
    · intro hg n
      have h1 : DyadicSteps.coins.real (C ∩ g ⁻¹' Uᶜ) ≤ DyadicSteps.coins.real (C ∩ g ⁻¹' W n) :=
        measureReal_mono (inter_subset_inter_right _ (preimage_mono (hUW n)))
      have h2 : (0 : ℝ) < 1 / (n + 1) := by positivity
      linarith
    · intro hg
      obtain ⟨m, hm⟩ := g.exists_level
      have hk (a : Fin m → Bool) : ∀ᶠ n in Filter.atTop,
          g (DyadicSteps.extend a) ∈ W n → g (DyadicSteps.extend a) ∈ Uᶜ := by
        by_cases ha : g (DyadicSteps.extend a) ∈ Uᶜ
        · exact .of_forall fun _ _ ↦ ha
        · obtain ⟨k, hk⟩ : ∃ k, g (DyadicSteps.extend a) ∉ V k := by
            rw [hVU, mem_iInter, not_forall] at ha
            exact ha
          filter_upwards [Filter.eventually_ge_atTop k] with n hn h
          exact (hk (mem_iInter₂.mp h k (Finset.mem_range.mpr (Nat.lt_succ_of_le hn)))).elim
      have hl := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_add r
      rw [add_zero] at hl
      refine ge_of_tendsto hl ?_
      filter_upwards [Filter.eventually_all.mpr hk] with n hn
      have h1 : DyadicSteps.coins.real (C ∩ g ⁻¹' W n) ≤ DyadicSteps.coins.real (C ∩ g ⁻¹' Uᶜ) := by
        refine measureReal_mono (inter_subset_inter_right _ fun t ht ↦ ?_)
        have he := hm (DyadicSteps.extend (DyadicSteps.initial m t)) t (by simp)
        have h2 := hn (DyadicSteps.initial m t)
        rw [he] at h2
        exact h2 ht
      linarith [hg n]
  rw [h]
  exact .iInter_of_isOpen fun n ↦ DyadicSteps.isOpen_many hC (hW n) _

end TopologyByExample
