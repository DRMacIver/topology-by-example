/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsPatterns

/-!
# Thinning an uncountable sequence of finite sets

Only countably many of the disjoint petals of a Δ-system can meet
a specified countable set. This will be applied to both the factor
values and the coordinates of a basic open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

/-- An uncountable set of indices has cardinality at least ℵ₁. -/
theorem large_iff {T : Set Ω} : ℵ₁ ≤ #T ↔ ¬ T.Countable := by
  rw [aleph_one_le_iff, ← not_le, le_aleph0_iff_set_countable]

/-- Countably many colours leave an uncountable monochromatic set. -/
theorem thin {α : Type} [Countable α] {T : Set Ω} (ht : ¬ T.Countable) (c : Ω → α) :
    ∃ U ⊆ T, (¬ U.Countable) ∧ ∀ a ∈ U, ∀ b ∈ U, c a = c b := by
  obtain ⟨i, hi⟩ := Morita.exists_fiber_card_le isRegular_aleph_one
    (large_iff.mpr ht) c (mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  exact ⟨_, inter_subset_left, large_iff.mp hi, fun _ ha _ hb ↦
    (show _ = i from ha.2).trans (show _ = i from hb.2).symm⟩

/-- Thin to a Δ-system, with no restriction on repetitions of the root. -/
theorem delta {α : Type} [DecidableEq α] {T : Set Ω} (ht : ¬ T.Countable)
    (F : Ω → Finset α) :
    ∃ U ⊆ T, (¬ U.Countable) ∧ ∃ R : Finset α,
      U.Pairwise fun a b ↦ Disjoint (F a \ R) (F b \ R) := by
  obtain ⟨U, hu, hc, R, -, hd⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (large_iff.mpr ht) F
  exact ⟨U, hu, large_iff.mp hc, R, hd⟩

/-- Any countable exceptional set misses a late petal of a Δ-system. -/
theorem late_petal {α : Type} {T : Set Ω} (ht : ¬ T.Countable)
    (F : Ω → Finset α) (hd : T.Pairwise fun a b ↦ Disjoint (F a) (F b))
    {E : Set α} (hc : E.Countable) (r : Ω) :
    ∃ b ∈ T, r < b ∧ ∀ y ∈ F b, y ∉ E := by
  have hs (y : α) : {b ∈ T | y ∈ F b}.Subsingleton := by
    intro b hb c hc
    exact Classical.byContradiction fun hn ↦ Finset.disjoint_left.mp
      (hd hb.1 hc.1 hn) hb.2 hc.2
  have h := (OmegaOne.countable_Iic r).union (hc.biUnion fun y _ ↦ (hs y).countable)
  obtain ⟨b, hb, hn⟩ := not_subset.mp (fun hh ↦ ht (h.mono hh))
  exact ⟨b, hb, lt_of_not_ge (fun h ↦ hn (Or.inl h)),
    fun y hy hm ↦ hn (Or.inr (mem_biUnion hm ⟨hb, hy⟩))⟩

end TopologyByExample.DiamondRows
