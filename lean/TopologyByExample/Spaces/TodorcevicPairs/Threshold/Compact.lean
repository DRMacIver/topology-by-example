/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Threshold.Properties
import Mathlib.Topology.MetricSpace.Perfect

/-!
# Compact subsets of the spaces of sheets

Projection to the scale sends a compact set to a bounded collection of
increasing functions. Its ranks are bounded strictly below the bounding
number. The perfect set theorem now applies to the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Threshold

local notation "Γ" => BoundingIndex
variable {n : ℕ}

/-- Every compact subset of the space of sheets is countable. -/
theorem countable_of_isCompact {K : Set (Space n)} (hk : IsCompact K) : K.Countable := by
  let p (x : Space n) := Scale.f x.rank
  have hp : Continuous p := continuous_pi fun k ↦
    (continuous_apply (.inl (k + 1))).comp inducing.continuous
  have hP := hk.image hp
  choose g hg using fun k ↦ (hP.image (continuous_apply k)).finite_of_discrete.bddAbove
  have he : ∃ a : Γ, ¬Scale.f a ≤ᶠ[Filter.atTop] g := by
    by_contra! h
    apply Scale.unbounded
    exact ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  obtain ⟨a, ha⟩ := he
  have hsub : p '' K ⊆ Scale.f '' Iio a := by
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨x.rank, ?_, rfl⟩
    change x.rank < a
    by_contra! h
    apply ha
    have hle : Scale.f a ≤ᶠ[Filter.atTop] Scale.f x.rank := by
      rcases h.eq_or_lt with e | hlt
      · rw [e]
      exact (Scale.eventually_lt hlt).mono fun _ h' ↦ h'.le
    exact hle.trans (Filter.Eventually.of_forall fun k ↦
      hg k (mem_image_of_mem _ (mem_image_of_mem p hx)))
  have hlt : #(p '' K) < 𝔠 := ((mk_le_mk_of_subset hsub).trans mk_image_le).trans_lt
    ((cardinal_initial_boundingIndex a).trans_le boundingNumber_le_continuum)
  have hc : (p '' K).Countable := by
    by_contra hn
    obtain ⟨f, hf, -, hi⟩ := hP.isClosed.exists_nat_bool_injection_of_not_countable hn
    have h := (mk_range_eq f hi).symm.trans_le (mk_le_mk_of_subset hf)
    rw [mk_arrow, mk_bool, mk_nat, lift_uzero, lift_aleph0, two_power_aleph0] at h
    exact hlt.not_ge h
  let code (x : Space n) := (x.sheet, p x)
  have hi : Function.Injective code := by
    rintro ⟨i, b⟩ ⟨j, c⟩ h
    exact congrArg₂ Space.mk (congrArg Prod.fst h) (Scale.injective (congrArg Prod.snd h))
  have hc' : ((univ : Set (Fin (n + 1))) ×ˢ (p '' K)).Countable := countable_univ.prod hc
  apply (hc'.preimage (f := code) hi).mono
  intro x hx
  change x.sheet ∈ (univ : Set _) ∧ p x ∈ p '' K
  exact ⟨mem_univ _, mem_image_of_mem p hx⟩

end TopologyByExample.TodorcevicPairs.Threshold
