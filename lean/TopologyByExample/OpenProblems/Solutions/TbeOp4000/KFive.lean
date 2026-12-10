/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.Angles
import Mathlib.Tactic

/-!
# Five points and ten paths in the plane

An almost embedding of the complete graph on five vertices would send independent
edges to disjoint paths. Angle lifts along the edges give integer equations, one per
independent pair. Their sum contradicts parity.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public noncomputable section

open Real Function
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4000

private abbrev V := Fin 5

private def orderSign (i j : V) : ℤ := if i < j then -1 else 1

private def anchor (p : V → ℂ) (i k : V) : ℝ :=
  if i < k then (p i - p k).arg else (p k - p i).arg + π

private theorem anchor_coe (p : V → ℂ) (hp : Injective p) {i k : V} (hik : i ≠ k) :
    (anchor p i k : Real.Angle) = (p i - p k).arg := by
  by_cases h : i < k
  · simp [anchor, h]
  · rw [anchor, ite_eq_right h, Angle.coe_add]
    simpa only [neg_sub] using (Complex.arg_neg_coe_angle (sub_ne_zero.mpr (hp.ne hik.symm))).symm

private theorem anchor_swap (p : V → ℂ) {i k : V} (hik : i ≠ k) :
    anchor p i k - anchor p k i = (orderSign i k : ℝ) * π := by
  rcases lt_or_gt_of_ne hik with h | h <;>
    simp [anchor, orderSign, h, h.not_gt]

private theorem integer_step (p : V → ℂ) (hp : Injective p) {i j k : V}
    (hik : i ≠ k) (hjk : j ≠ k) (e : Path (p i) (p j)) (g : C(I, ℝ))
    (h : ∀ t, (g t : Real.Angle) = (e t - p k).arg) :
    ∃ n : ℤ, g 1 - g 0 = anchor p j k - anchor p i k + n * (2 * π) := by
  have he : ((g 1 - g 0 - (anchor p j k - anchor p i k) : ℝ) : Real.Angle) = 0 := by
    simp only [Angle.coe_sub, anchor_coe p hp hjk, anchor_coe p hp hik, h, Path.target,
      Path.source, sub_self]
  obtain ⟨n, hn⟩ := Angle.coe_eq_zero_iff.mp he
  rw [zsmul_eq_mul] at hn
  exact ⟨n, by linarith⟩

private def independent (i j k l : V) : Prop :=
  i < j ∧ k < l ∧ i ≠ k ∧ i ≠ l ∧ j ≠ k ∧ j ≠ l

private instance (i j k l : V) : Decidable (independent i j k l) := by
  unfold independent
  infer_instance

private theorem parity (n : V → V → V → ℤ)
    (h : ∀ i j k l, independent i j k l →
      2 * (n i j k - n i j l + n k l j - n k l i) +
        (orderSign j k - orderSign i k - orderSign j l + orderSign i l) = 0) : False := by
  have h0123 := h 0 1 2 3 (by decide)
  have h0213 := h 0 2 1 3 (by decide)
  have h0312 := h 0 3 1 2 (by decide)
  have h0124 := h 0 1 2 4 (by decide)
  have h0214 := h 0 2 1 4 (by decide)
  have h0412 := h 0 4 1 2 (by decide)
  have h0134 := h 0 1 3 4 (by decide)
  have h0314 := h 0 3 1 4 (by decide)
  have h0413 := h 0 4 1 3 (by decide)
  have h0234 := h 0 2 3 4 (by decide)
  have h0324 := h 0 3 2 4 (by decide)
  have h0423 := h 0 4 2 3 (by decide)
  have h1234 := h 1 2 3 4 (by decide)
  have h1324 := h 1 3 2 4 (by decide)
  have h1423 := h 1 4 2 3 (by decide)
  norm_num [orderSign] at h0123 h0213 h0312 h0124 h0214 h0412 h0134
  norm_num [orderSign] at h0314 h0413 h0234 h0324 h0423 h1234 h1324 h1423
  have he : 4 * (n 0 1 2 - n 0 1 4 + n 0 2 1 - n 0 2 4
      + n 0 3 1 - n 0 3 4 + n 0 4 1 - n 0 4 3
      - n 1 2 0 + n 1 2 3 - n 1 3 0 + n 1 3 2 - n 1 4 0 + n 1 4 2
      - n 2 3 0 + n 2 3 4 - n 2 4 0 + n 2 4 3 - n 3 4 0 + n 3 4 2) + 10 = 0 := by
    linear_combination 2 * h0123 + h0213 + 2 * h0312 + 2 * h0124 + h0214 +
      2 * h0412 + 2 * h0134 + h0314 + 2 * h0413 + 2 * h0234 +
      h0324 + 2 * h0423 + 2 * h1234 + h1324 + 2 * h1423
  omega

private theorem spare : ∀ i j k : V, ∃ l : V, i ≠ l ∧ j ≠ l ∧ k ≠ l := by decide

/-- In a drawing of the complete graph on five distinct vertices in the plane, some
two independent edges intersect. -/
theorem no_kFive_almost_embedding (p : Fin 5 → ℂ) (edge : ∀ i j, Path (p i) (p j))
    (hinj : Injective p)
    (hdis : ∀ i j k l : Fin 5, i < j → k < l → i ≠ k → i ≠ l → j ≠ k → j ≠ l →
      ∀ s t : I, edge i j s ≠ edge k l t) : False := by
  classical
  have avoid (i j k : V) (hij : i < j) (hik : i ≠ k) (hjk : j ≠ k) :
      ∀ s, edge i j s ≠ p k := by
    obtain ⟨l, hil, hjl, hkl⟩ := spare i j k
    rcases lt_or_gt_of_ne hkl with h | h
    · simpa using (fun s => hdis i j k l hij h hik hil hjk hjl s 0)
    · simpa using (fun s => hdis i j l k hij h hil hik hjl hjk s 1)
  have hg (i j k : V) : ∃ g : C(I, ℝ), i < j → i ≠ k → j ≠ k →
      ∀ t, (g t : Real.Angle) = (edge i j t - p k).arg := by
    by_cases h : i < j ∧ i ≠ k ∧ j ≠ k
    · obtain ⟨g, hg⟩ := exists_argument (edge i j) (avoid i j k h.1 h.2.1 h.2.2)
      exact ⟨g, fun _ _ _ => hg⟩
    · exact ⟨0, fun hij hik hjk => (h ⟨hij, hik, hjk⟩).elim⟩
  choose g hg using hg
  have hn (i j k : V) : ∃ n : ℤ, i < j → i ≠ k → j ≠ k →
      g i j k 1 - g i j k 0 = anchor p j k - anchor p i k + n * (2 * π) := by
    by_cases h : i < j ∧ i ≠ k ∧ j ≠ k
    · obtain ⟨n, hn⟩ := integer_step p hinj h.2.1 h.2.2 (edge i j) (g i j k)
        (hg i j k h.1 h.2.1 h.2.2)
      exact ⟨n, fun _ _ _ => hn⟩
    · exact ⟨0, fun hij hik hjk => (h ⟨hij, hik, hjk⟩).elim⟩
  choose n hn using hn
  apply parity n
  rintro i j k l ⟨hij, hkl, hik, hil, hjk, hjl⟩
  have he := square_increment (edge i j) (edge k l) (hdis i j k l hij hkl hik hil hjk hjl)
    _ _ _ _ (hg i j k hij hik hjk) (hg i j l hij hil hjl) (hg k l i hkl hik.symm hil.symm)
    (hg k l j hkl hjk.symm hjl.symm)
  rw [hn i j k hij hik hjk, hn i j l hij hil hjl, hn k l j hkl hjk.symm hjl.symm,
    hn k l i hkl hik.symm hil.symm] at he
  have hz : ((2 * (n i j k - n i j l + n k l j - n k l i) +
      (orderSign j k - orderSign i k - orderSign j l + orderSign i l) : ℤ) : ℝ) * π = 0 := by
    push_cast
    linear_combination he - anchor_swap p hjk + anchor_swap p hik + anchor_swap p hjl -
      anchor_swap p hil
  exact_mod_cast (mul_eq_zero.mp hz).resolve_right pi_ne_zero

end TopologyByExample.OpenProblems.Solutions.TbeOp4000
