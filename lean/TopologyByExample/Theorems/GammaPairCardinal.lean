/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPair
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# The cardinality of an uncountable γ-subspace under CH

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.GammaPair

open SelectionPrinciples Cardinal CardinalCharacteristics

/-- Countable spaces satisfy the Gerlits–Nagy selection property. -/
theorem gerlitsNagy_of_countable (X : Type) [TopologicalSpace X] [Countable X] :
    GerlitsNagy X := by
  intro U hU
  obtain ⟨E, hf, _, he⟩ := exhaustion (countable_univ : (univ : Set X).Countable)
  choose V hv hs using fun n ↦ (hU n).2.finite_subset (hf n).toFinset
  refine ⟨V, hv, range_mem_gammaCovers_of_eventually V (fun n ↦ (hU n).1.isOpen _ (hv n))
    (fun n hn ↦ (hU n).1.not_univ (hn ▸ hv n)) ?_⟩
  intro x
  filter_upwards [he x (mem_univ _)] with n hn
  exact hs n ((hf n).mem_toFinset.mpr hn)

/-- Under CH, any uncountable subspace of Cantor space has cardinality 𝔭. -/
theorem cardinal_eq_p (hCH : continuum.{0} = aleph 1) (S : Set Bits) [Uncountable S] :
    #S = pseudoIntersectionNumber := by
  rw [pseudoIntersectionNumber_eq_aleph_one_of_ch hCH]
  refine le_antisymm ?_ (aleph_one_le_iff.mpr aleph0_lt_mk)
  rw [← hCH]
  exact (mk_le_of_injective (Subtype.val_injective (p := (· ∈ S)))).trans
    (by simp only [Bits, mk_arrow, lift_id, mk_bool, mk_nat, continuum, le_refl])

/-- The pair theorem supplies a metrizable γ-space of size 𝔭 under CH. -/
theorem exists_gerlitsNagy_cardinal_p (hCH : continuum.{0} = aleph 1) :
    ∃ S : Set Bits, GerlitsNagy S ∧ #S = pseudoIntersectionNumber := by
  obtain ⟨X, Y, hx, hy, hxy⟩ := exists_pair_subspaces hCH
  by_cases h : Countable X
  · by_cases h' : Countable Y
    · exact (hxy (gerlitsNagy_of_countable _)).elim
    have : Uncountable Y := not_countable_iff.mp h'
    exact ⟨Y, hy, cardinal_eq_p hCH Y⟩
  have : Uncountable X := not_countable_iff.mp h
  exact ⟨X, hx, cardinal_eq_p hCH X⟩

end TopologyByExample.GammaPair
