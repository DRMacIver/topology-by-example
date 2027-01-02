/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Nonmeagre
public import TopologyByExample.Forcing.AlphaModels.TowerHitting
public import TopologyByExample.Theorems.AlphaHitting
import TopologyByExample.Theorems.LeafBundle030

/-!
# Two hitting principles below the bounding number

The principle for nonmeagre families follows from the one for ω-hitting
families. Under 𝔟 = 𝔠 the latter is equivalent to the universal implication
from α₂ to α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

open TallIdeal Filter
open RearrangementNumber (isMeagre_eventually_misses_blocks)

/-- A typical binary sequence takes both values infinitely often on a prescribed
infinite set. We use a countable family of these requirements at once. -/
theorem omegaSplitting_of_nonmeagre {I : Set (Set ℕ)} (h : ¬ IsMeagre (codes I)) :
    OmegaSplitting I := by
  intro A ha
  choose m hm he using fun i (n : ℕ) ↦ (ha i).exists_gt n
  let bad (i : ℕ) (b : Bool) :=
    {x : ℕ → Bool | ∀ᶠ n in atTop, ¬ ∀ j, n ≤ j → j < m i n + 1 → x j = b}
  have hb : IsMeagre (⋃ i, ⋃ b, bad i b) :=
    isMeagre_iUnion fun i ↦ isMeagre_iUnion fun b ↦
      isMeagre_eventually_misses_blocks (fun n ↦ m i n + 1) (fun _ _ ↦ b)
  obtain ⟨x, hx, hn⟩ := not_subset.mp (mt hb.mono h)
  have ht (i : ℕ) (b : Bool) (k : ℕ) : ∃ j ∈ A i, k < j ∧ x j = b := by
    by_contra! hf
    apply hn
    refine mem_iUnion₂.mpr ⟨i, b, ?_⟩
    filter_upwards [eventually_ge_atTop k] with n hk hu
    exact hf _ (hm i n) (hk.trans_lt (he i n)) (hu _ (he i n).le (Nat.lt_succ_self _))
  refine ⟨decode x, hx, fun i ↦ ⟨infinite_of_forall_exists_gt fun k ↦ ?_,
    infinite_of_forall_exists_gt fun k ↦ ?_⟩⟩
  · obtain ⟨j, hj, hkj, hjx⟩ := ht i true k
    exact ⟨j, ⟨hj, hjx⟩, hkj⟩
  obtain ⟨j, hj, hkj, hjx⟩ := ht i false k
  exact ⟨j, ⟨hj, fun h ↦ Bool.false_ne_true (hjx.symm.trans h)⟩, hkj⟩

/-- The hypothesis used with α₂ implies the one used with α₁.₅. -/
theorem HittingBelowBounding.nonmeagre (h : HittingBelowBounding) :
    NonmeagreHittingBelowBounding := by
  intro I hi
  have hh := (omegaSplitting_of_nonmeagre hi).omegaHitting
  have hc : OmegaHitting {A ∈ I | A.Infinite} := by
    intro Y hy
    obtain ⟨B, hb, hs⟩ := hh Y hy
    exact ⟨B, ⟨hb, (hs 0).mono inter_subset_right⟩, hs⟩
  obtain ⟨G, hg, hG, hhit⟩ := h {A ∈ I | A.Infinite} (fun _ hb ↦ hb.2) hc
  exact ⟨G, hg.trans (sep_subset _ _), hG, hhit⟩

/-- When 𝔟 is the continuum, failure of the small hitting principle yields
a countable counterexample to the implication from α₂ to α₁. -/
theorem exists_two_not_one_of_not_hittingBelowBounding (hbc : boundingNumber = 𝔠)
    (h : ¬ HittingBelowBounding) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ Space .two X ∧ ¬ Space .one X := by
  unfold HittingBelowBounding at h
  push Not at h
  obtain ⟨H, -, hω, hG⟩ := h
  have hd : boundingNumber = dominatingNumber := le_antisymm boundingNumber_le_dominatingNumber
    (dominatingNumber_le_continuum.trans hbc.ge)
  have hc : #H ≤ boundingNumber := (mk_set_le H).trans (by simp [hbc])
  exact exists_two_not_one_of_omegaHitting hd hc hω hG

/-- An exact hitting criterion for the second collapse under 𝔟 = 𝔠. -/
theorem hittingBelowBounding_iff (hbc : boundingNumber = 𝔠) :
    HittingBelowBounding ↔ ∀ (X : Type) [TopologicalSpace X], Space .two X → Space .one X := by
  refine ⟨fun h _ _ ↦ one_of_two_of_hittingBelowBounding h, fun h ↦ ?_⟩
  by_contra hn
  obtain ⟨X, t, -, h₂, h₁⟩ := exists_two_not_one_of_not_hittingBelowBounding hbc hn
  exact h₁ (h X h₂)

end TopologyByExample.Alpha
