/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChainCoupling
import Mathlib.Order.Preorder.Finite

/-!
# Cumulative changes of weights on chains

Apply a function fixing zero to the successive cumulative masses along a
chain. The resulting increments telescope on every lower set, including
ones with elements outside the support. This description uses the same
formula on all faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologyByExample.McCord

namespace TopologyByExample.PL

variable {P : Type*} [PartialOrder P] [Fintype P] {w : P → ℝ} {f g : ℝ → ℝ}

open Classical in
/-- The strict lower set of a vertex as a finite set. -/
def lower (i : P) : Finset P := Finset.univ.filter (· < i)

@[simp]
theorem mem_lower {i j : P} : j ∈ lower i ↔ j < i := by
  classical
  simp [lower]

/-- Mass strictly below a vertex. -/
def prior (w : P → ℝ) (i : P) : ℝ := ∑ j ∈ lower i, w j

/-- The increment of `f` over each vertex's share of the total mass. -/
def increment (f : ℝ → ℝ) (w : P → ℝ) (i : P) : ℝ :=
  f (prior w i + w i) - f (prior w i)

theorem increment_pos (hf : StrictMono f) (w : P → ℝ) (i : P) :
    0 < increment f w i ↔ 0 < w i := by
  rw [increment, sub_pos, hf.lt_iff_lt, lt_add_iff_pos_right]

theorem chain_increment (hf : StrictMono f) (hw : ChainMass w) :
    ChainMass (increment f w) where
  nonneg i := sub_nonneg.mpr (hf.monotone (le_add_of_nonneg_right (hw.nonneg i)))
  comparable _ _ hi hj :=
    hw.comparable ((increment_pos hf _ _).mp hi) ((increment_pos hf _ _).mp hj)

/-- On a lower set, the increments telescope to the transformed mass. -/
theorem sum_increment_lower (hf : f 0 = 0) (hw : ChainMass w) (s : Finset P)
    (hs : ∀ ⦃i j⦄, i ∈ s → j < i → j ∈ s) :
    ∑ i ∈ s, increment f w i = f (∑ i ∈ s, w i) := by
  classical
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    rcases s.eq_empty_or_nonempty with rfl | hs'
    · simp [hf]
    obtain ⟨a, ha, hm⟩ := s.exists_maximal hs'
    have he : ∀ ⦃i j⦄, i ∈ s.erase a → j < i → j ∈ s.erase a := by
      intro i j hi hj
      obtain ⟨hne, hi'⟩ := Finset.mem_erase.mp hi
      refine Finset.mem_erase.mpr ⟨?_, hs hi' hj⟩
      rintro rfl
      exact hj.not_ge (hm hi' hj.le)
    rw [← Finset.sum_erase_add _ _ ha, ← Finset.sum_erase_add s w ha,
      ih _ (Finset.erase_ssubset ha) he, increment]
    rcases (hw.nonneg a).eq_or_lt with hz | hp
    · rw [← hz, add_zero, sub_self, add_zero, add_zero]
    have hl : lower a ⊆ s.erase a := by
      intro j hj
      have hj' := mem_lower.mp hj
      exact Finset.mem_erase.mpr ⟨hj'.ne, hs ha hj'⟩
    have hm' : prior w a = ∑ j ∈ s.erase a, w j := by
      refine Finset.sum_subset hl fun j hj hn ↦ ?_
      obtain ⟨hne, hj'⟩ := Finset.mem_erase.mp hj
      refine le_antisymm (not_lt.mp fun h ↦ hn (mem_lower.mpr (lt_of_le_of_ne ?_ hne)))
        (hw.nonneg _)
      exact (hw.comparable h hp).elim id (hm hj')
    rw [hm', add_sub_cancel]

theorem sum_increment (hf : f 0 = 0) (hw : ChainMass w) :
    ∑ i, increment f w i = f (∑ i, w i) :=
  sum_increment_lower hf hw _ fun _ _ _ _ ↦ Finset.mem_univ _

theorem prior_increment (hf : f 0 = 0) (hw : ChainMass w) (i : P) :
    prior (increment f w) i = f (prior w i) :=
  sum_increment_lower hf hw _ fun _ _ hj hk ↦ mem_lower.mpr (hk.trans (mem_lower.mp hj))

theorem increment_comp (hf : f 0 = 0) (hw : ChainMass w) (g : ℝ → ℝ) :
    increment g (increment f w) = increment (g ∘ f) w := by
  funext i
  rw [increment, prior_increment hf hw i, increment, add_sub_cancel]
  rfl

theorem increment_id (w : P → ℝ) : increment id w = w := by
  funext i
  simp [increment]

end TopologyByExample.PL
