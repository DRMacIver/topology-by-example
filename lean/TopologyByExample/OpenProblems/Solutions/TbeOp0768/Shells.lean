/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0768.Parameters

/-!
# TBE-OP-0768. Counting grid locations in square shells

At scale k place k² small balls above a k by k grid. The points with the
same supremum distance q from a given integer location inject into the
boundary of a square with 2q+1 integer positions per axis. This controls the
sum of interactions with the coarse level, uniformly in the finer location.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0768

open Finset Metric
open scoped ENNReal

/-- Distance between two natural numbers. -/
def gap (a b : ℕ) : ℕ := max (a - b) (b - a)

/-- Supremum distance of a grid index from a rounded location. -/
def shell {k : ℕ} (a b : ℕ) (i : Fin k × Fin k) : ℕ :=
  max (gap i.1 a) (gap i.2 b)

private theorem shell_le {k a b : ℕ} (ha : a ≤ k) (hb : b ≤ k) (i : Fin k × Fin k) :
    shell a b i ≤ k := by
  unfold shell gap
  omega

/-- Exactly the cell at the chosen location lies in the zero shell. -/
theorem shell_eq_zero_iff {k a b : ℕ} (i : Fin k × Fin k) :
    shell a b i = 0 ↔ i.1.val = a ∧ i.2.val = b := by
  unfold shell gap
  omega

private theorem shell_zero (k a b : ℕ) :
    #{i : Fin k × Fin k | shell a b i = 0} ≤ 1 := by
  apply card_le_one.mpr
  intro i hi j hj
  have hi' := (shell_eq_zero_iff i).mp (mem_filter.mp hi).2
  have hj' := (shell_eq_zero_iff j).mp (mem_filter.mp hj).2
  exact Prod.ext (Fin.ext (hi'.1.trans hj'.1.symm)) (Fin.ext (hi'.2.trans hj'.2.symm))

private theorem shell_card (k a b q : ℕ) (hq : 0 < q) :
    #{i : Fin k × Fin k | shell a b i = q} ≤ 8 * q := by
  let large := range (2 * q + 1)
  let small := Ico 1 (2 * q)
  have hsub : small ×ˢ small ⊆ large ×ˢ large := by
    intro p hp
    simp only [small, large, mem_product, mem_Ico, mem_range] at hp ⊢
    omega
  have axis (i o : ℕ) (hi : gap i o ≤ q) : i + q - o < 2 * q + 1 ∧
      (1 ≤ i + q - o → i + q - o < 2 * q → gap i o < q) := by
    unfold gap at *
    omega
  have inj (i j o : ℕ) (hi : gap i o ≤ q) (hj : gap j o ≤ q)
      (heq : i + q - o = j + q - o) : i = j := by
    unfold gap at *
    omega
  let f (i : Fin k × Fin k) := (i.1.val + q - a, i.2.val + q - b)
  have hle : #{i : Fin k × Fin k | shell a b i = q} ≤
      #(large ×ˢ large \ small ×ˢ small) := by
    apply card_le_card_of_injOn f
    · intro i hi
      have hi := (mem_filter.mp hi).2
      obtain ⟨h₁, h₂⟩ := max_le_iff.mp (show max _ _ ≤ q from hi.le)
      obtain ⟨hu, hv⟩ := axis _ _ h₁
      obtain ⟨hw, hz⟩ := axis _ _ h₂
      simp only [mem_coe, f, small, large, mem_sdiff, mem_product, mem_Ico, mem_range]
      exact ⟨⟨hu, hw⟩, fun h => (not_lt_of_ge hi.ge)
        (max_lt (hv h.1.1 h.1.2) (hz h.2.1 h.2.2))⟩
    · intro i hi j hj heq
      have hi := (mem_filter.mp hi).2
      have hj := (mem_filter.mp hj).2
      obtain ⟨h₁, h₂⟩ := max_le_iff.mp (show max _ _ ≤ q from hi.le)
      obtain ⟨h₃, h₄⟩ := max_le_iff.mp (show max _ _ ≤ q from hj.le)
      simp only [f, Prod.mk.injEq] at heq
      exact Prod.ext (Fin.ext (inj _ _ _ h₁ h₃ heq.1)) (Fin.ext (inj _ _ _ h₂ h₄ heq.2))
  rw [card_sdiff_of_subset hsub, card_product, card_product] at hle
  simp only [large, small, Nat.card_Ico, card_range] at hle
  have hid : (2 * q + 1) * (2 * q + 1) = (2 * q - 1) * (2 * q - 1) + 8 * q := by
    zify [show 1 ≤ 2 * q by omega]
    ring
  omega

/-- Uniform majorant for the interactions of a cell with a fixed finer cell.
There is a separate estimate for shell zero. -/
def shellWeight (k q : ℕ) : ℝ := if q = 0 then 16 * k else 16 * k / q

/-- Shell weights are nonnegative. -/
theorem shellWeight_nonneg (k q : ℕ) : 0 ≤ shellWeight k q := by
  unfold shellWeight
  split <;> positivity

private theorem shell_sum (k a b q : ℕ) (hq : 0 < q) :
    ∑ i : Fin k × Fin k with shell a b i = q, shellWeight k (shell a b i) ≤
      128 * (k : ℝ) := by
  let s : Finset (Fin k × Fin k) := {i | shell a b i = q}
  have hcard : (#s : ℝ) ≤ 8 * (q : ℝ) := by exact_mod_cast shell_card k a b q hq
  calc
    _ = ∑ _i ∈ s, shellWeight k q := sum_congr rfl fun i hi =>
      congrArg _ (mem_filter.mp hi).2
    _ ≤ 8 * (q : ℝ) * shellWeight k q := by
      rw [sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right hcard (shellWeight_nonneg _ _)
    _ = 128 * (k : ℝ) := by
      rw [shellWeight, ite_eq_right hq.ne']
      have h : (0 : ℝ) < q := by exact_mod_cast hq
      field_simp
      ring

/-- Summing the shell majorant over the coarser grid costs at most a constant
times the number of coarse cells. The rounded location may be on the outer edge. -/
theorem sum_shellWeight {k a b : ℕ} (hk : 0 < k) (ha : a ≤ k) (hb : b ≤ k) :
    ∑ i : Fin k × Fin k, shellWeight k (shell a b i) ≤ 1000 * (k : ℝ)^2 := by
  have hm : ∀ i ∈ (univ : Finset (Fin k × Fin k)), shell a b i ∈ range (k + 1) :=
    fun i _ => mem_range.mpr (Nat.lt_succ_of_le (shell_le ha hb i))
  rw [← sum_fiberwise_of_maps_to hm, sum_range_succ']
  apply le_trans (b := (∑ _i ∈ range k, 128 * (k : ℝ)) + 16 * k)
  · refine add_le_add (sum_le_sum fun q _ => shell_sum k a b _ (Nat.succ_pos q)) ?_
    let s : Finset (Fin k × Fin k) := {i | shell a b i = 0}
    have hcard : (#s : ℝ) ≤ 1 := by exact_mod_cast shell_zero k a b
    calc
      _ = ∑ _i ∈ s, 16 * (k : ℝ) := sum_congr rfl fun i hi => by
        rw [(mem_filter.mp hi).2, shellWeight, ite_eq_left rfl]
      _ ≤ _ := by
        rw [sum_const, nsmul_eq_mul]
        exact mul_le_of_le_one_left (by positivity) hcard
  · rw [sum_const, card_range, nsmul_eq_mul]
    have h : (1 : ℝ) ≤ k := by exact_mod_cast hk
    nlinarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0768
