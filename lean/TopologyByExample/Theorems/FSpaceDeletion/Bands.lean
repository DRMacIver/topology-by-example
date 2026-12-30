/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Data.Set.Countable
import Mathlib.Tactic.Positivity

/-!
# Separated open bands meeting a countable family uncountably

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FSpaceDeletion

variable {X : Type*} {g : X → ℝ}

private theorem band {B : Set X} {b : ℝ} (hb : 0 < b)
    (h : ¬ (B ∩ g ⁻¹' Ioo 0 b).Countable) :
    ∃ a : Ioi (0 : ℝ), a.val < b ∧ ¬ (B ∩ g ⁻¹' Ioo a.val b).Countable := by
  by_contra! hn
  let t (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have ht (n : ℕ) : 0 < t n := by unfold t; positivity
  have hc (n : ℕ) : (B ∩ g ⁻¹' Ioo (min (t n) (b / 2)) b).Countable :=
    hn ⟨_, lt_min (ht n) (half_pos hb)⟩ ((min_le_right _ _).trans_lt (half_lt_self hb))
  apply h
  refine (countable_iUnion hc).mono ?_
  rintro x ⟨hx, hx', hx''⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx'
  exact mem_iUnion.mpr ⟨n, hx, (min_le_left _ _).trans_lt hn, hx''⟩

private theorem sequence (B : ℕ → Set X) (h : ∀ n, ∀ b : ℝ, 0 < b →
    ¬ (B n ∩ g ⁻¹' Ioo 0 b).Countable) :
    ∃ r : ℕ → ℝ, StrictAnti r ∧
      ∀ n, ¬ (B (n / 2) ∩ g ⁻¹' Ioo (r (n + 1)) (r n)).Countable := by
  choose f hf hu using fun (n : ℕ) (b : Ioi (0 : ℝ)) ↦ band b.property (h (n / 2) _ b.property)
  let a : ℕ → Ioi (0 : ℝ) := Nat.rec ⟨1, zero_lt_one⟩ f
  exact ⟨fun n ↦ (a n).val, strictAnti_nat_of_succ_lt fun n ↦ hf n (a n),
    fun n ↦ hu n (a n)⟩

/-- Each member of a sequence meets both inverse images in uncountably
many points if it meets all small positive levels uncountably. -/
theorem bands (B : ℕ → Set X) (h : ∀ n, ∀ b : ℝ, 0 < b →
    ¬ (B n ∩ g ⁻¹' Ioo 0 b).Countable) :
    ∃ A C : Set ℝ, IsOpen A ∧ IsOpen C ∧ Disjoint A C ∧
      (∀ n, ¬ (B n ∩ g ⁻¹' A).Countable) ∧
      (∀ n, ¬ (B n ∩ g ⁻¹' C).Countable) := by
  obtain ⟨r, hr, hu⟩ := sequence B h
  let A := ⋃ n : ℕ, Ioo (r (2 * n + 1)) (r (2 * n))
  let C := ⋃ n : ℕ, Ioo (r (2 * n + 2)) (r (2 * n + 1))
  refine ⟨A, C, isOpen_iUnion fun _ ↦ isOpen_Ioo, isOpen_iUnion fun _ ↦ isOpen_Ioo,
    disjoint_left.mpr ?_, ?_, ?_⟩
  · intro x ha hc
    obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp ha
    obtain ⟨j, hj, hj'⟩ := mem_iUnion.mp hc
    rcases le_or_gt i j with h | h
    · exact (hr.antitone (show 2 * i + 1 ≤ 2 * j + 1 by omega)).not_gt (hi.trans hj')
    exact (hr.antitone (show 2 * j + 2 ≤ 2 * i by omega)).not_gt (hj.trans hi')
  · intro n hc
    apply hu (2 * n)
    rw [show 2 * n / 2 = n by omega]
    refine hc.mono ?_
    intro x hx
    exact ⟨hx.1, show g x ∈ A from mem_iUnion.mpr ⟨n, hx.2⟩⟩
  intro n hc
  apply hu (2 * n + 1)
  rw [show (2 * n + 1) / 2 = n by omega]
  refine hc.mono ?_
  intro x hx
  exact ⟨hx.1, show g x ∈ C from mem_iUnion.mpr ⟨n, hx.2⟩⟩

end TopologyByExample.FSpaceDeletion
