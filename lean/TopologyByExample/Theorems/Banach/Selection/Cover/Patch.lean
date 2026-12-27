/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Banach.Selection.Cover.Spike
import Mathlib.Tactic.Linarith

/-!
# Replacing a tail of an array by prescribed labels

Mask out unwanted entries in the first finitely many rows and
supply one label per row in the rest. When the large entries
survive the mask, this gives a nearby point of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.BanachCK

namespace TopologyByExample.Banach.CoverSelection

variable {ι : Type*} [TopologicalSpace ι] [DiscreteTopology ι]

open Classical in
/-- Retain entries of the first N rows on A, and copy the other
array in later rows. -/
def patch (z w : Grid ι) (A : Set (ℕ × ι)) (N : ℕ) : Grid ι :=
  C0.ofCofinite (fun p ↦ if p.1 < N then if p ∈ A then z p else 0 else w p) (by
    refine C0.tendsto_cofinite_zero_iff_finite.mpr fun ε hε ↦
      ((C0.finite_norm_ge z hε).union (C0.finite_norm_ge w hε)).subset ?_
    intro p hp
    simp only [mem_ofPred_eq] at hp
    split at hp
    · split at hp
      · exact Or.inl hp
      · exact (hε.not_ge (by simpa using hp)).elim
    · exact Or.inr hp)

open Classical in
/-- Formula for the patched array. -/
theorem patch_apply (z w : Grid ι) (A : Set (ℕ × ι)) (N n : ℕ) (i : ι) :
    patch z w A N (n, i) =
      if n < N then if (n, i) ∈ A then z (n, i) else 0 else w (n, i) := rfl

/-- The row constraints survive masking and replacing the tail. -/
theorem patch_mem_rows {z w : Grid ι} (hz : z ∈ Rows ι) (hw : w ∈ Rows ι)
    (A : Set (ℕ × ι)) (N : ℕ) : patch z w A N ∈ Rows ι := by
  constructor
  · rintro ⟨n, i⟩
    rw [patch_apply]
    split_ifs <;> first | exact hz.1 _ | exact hw.1 _ | exact le_rfl
  · intro n s
    by_cases hn : n < N
    · refine (Finset.sum_le_sum fun i _ ↦ ?_).trans (hz.2 n s)
      rw [mass, mass, patch_apply, ite_eq_left hn]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
      split <;> [exact le_rfl; exact hz.1 _]
    · simpa only [mass, patch_apply, ite_eq_right hn] using hw.2 n s

variable [DecidableEq ι]

/-- Supplying a spike in the tail forces unbounded rescaled entries. -/
theorem patch_spike_mem {z : Grid ι} (hz : z ∈ Rows ι)
    (A : Set (ℕ × ι)) (N : ℕ) (i : ℕ → ι) : patch z (spike i) A N ∈ Target ι := by
  refine ⟨patch_mem_rows hz (spike_mem i).1 A N, fun r ↦ ?_⟩
  obtain ⟨k, hk⟩ := exists_nat_gt r
  let n := k + N
  have hr : r < (n + 1 : ℝ) := by unfold n; push_cast; linarith
  have he : ¬ n < N := by unfold n; omega
  refine ⟨n, i n, ?_⟩
  rw [mass, patch_apply, ite_eq_right he, ← mass, mass_spike, ite_eq_left rfl]
  exact hr

omit [DecidableEq ι] in
/-- The perturbation is small if the tail and the masked entries are small. -/
theorem dist_patch_le {z w : Grid ι} (hz : z ∈ Rows ι) (hw : w ∈ Rows ι)
    {ε : ℝ} (hε : 0 ≤ ε) {A : Set (ℕ × ι)} (ha : ∀ p, ε ≤ ‖z p‖ → p ∈ A)
    {N : ℕ} (hN : ∀ n ≥ N, 1 / (n + 1 : ℝ) ≤ ε) :
    dist (patch z w A N) z ≤ ε := by
  rw [dist_eq_norm]
  apply (C0.norm_le hε).mpr
  rintro ⟨n, i⟩
  change ‖patch z w A N (n, i) - z (n, i)‖ ≤ ε
  rw [patch_apply]
  split
  · split
    · simpa using hε
    · rename_i hi
      simpa using (lt_of_not_ge fun h ↦ hi (ha _ h)).le
  · rename_i hn
    have h := hN n (le_of_not_gt hn)
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> linarith [entry_le hz n i, entry_le hw n i,
      hz.1 (n, i), hw.1 (n, i)]

end TopologyByExample.Banach.CoverSelection
