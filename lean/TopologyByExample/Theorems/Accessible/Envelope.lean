/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Speed
public import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith

/-!
# Smoothing the positive part of a slow walk

Take the upper envelope of cones of small slope based at nearby
vertices and lowered by two units. Slow variation guarantees that
a maximizing cone is never at the edge of the search window.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- Variation by at most four on a window of radius `2 N`. -/
structure Paced (p : ℕ → ℤ) (N : ℕ) : Prop where
  /-- The horizontal error budget. -/
  osc : ∀ i j, i ≤ j + 2 * N → j ≤ i + 2 * N → p i ≤ p j + 4
  /-- The central part stays fixed. -/
  flat : ∀ i ≤ N, p i = 0

variable {p : ℕ → ℤ} {N : ℕ} {δ : ℝ}

theorem Paced.neg (h : Paced p N) : Paced (fun i ↦ -p i) N := by
  refine ⟨fun i j hi hj ↦ ?_, fun i hi ↦ by rw [h.flat _ hi, neg_zero]⟩
  have := h.osc j i hj hi
  omega

theorem Slow.paced {u : ℤ → ℤ} (hu : Slow u (2 * N) 4) :
    Paced (left u) N ∧ Paced (right u) N := by
  constructor
  · refine ⟨fun i j hi hj ↦ ?_, fun i hi ↦ hu.center _ (by omega)⟩
    have := hu.osc (-(i : ℤ)) (-j) (by omega)
    unfold left
    omega
  refine ⟨fun i j hi hj ↦ ?_, fun i hi ↦ hu.center _ (by omega)⟩
  have := hu.osc i j (by omega)
  unfold right
  omega

/-- Data of a nonnegative envelope on one leg. -/
structure Envelope (p : ℕ → ℤ) (N : ℕ) (δ : ℝ) (A : ℕ → ℝ) : Prop where
  /-- Shifted data at the vertex itself. -/
  lower : ∀ i, (p i : ℝ) - 2 ≤ A i
  /-- Clip at zero. -/
  nonneg : ∀ i, 0 ≤ A i
  /-- A nearby witness to each positive value. -/
  witness : ∀ i, 0 < A i → ∃ j, j ≤ i + N ∧ i ≤ j + N ∧ A i ≤ (p j : ℝ) - 2
  /-- Small adjacent increments. -/
  close : ∀ i j, i ≤ j + 1 → j ≤ i + 1 → A i ≤ A j + δ

private def cone (p : ℕ → ℤ) (δ : ℝ) (i j : ℕ) :=
  (p j : ℝ) - 2 - δ * |(i : ℝ) - j|

private theorem cone_diff (hδ : 0 < δ) (p : ℕ → ℤ) {i j : ℕ}
    (hi : i ≤ j + 1) (hj : j ≤ i + 1) (k : ℕ) :
    cone p δ i k ≤ cone p δ j k + δ := by
  have h₁ : (i : ℝ) ≤ j + 1 := by exact_mod_cast hi
  have h₂ : (j : ℝ) ≤ i + 1 := by exact_mod_cast hj
  have h₃ : |(j : ℝ) - k| ≤ |(i : ℝ) - k| + 1 := by
    rw [abs_le]
    constructor <;> linarith [le_abs_self ((i : ℝ) - k), neg_le_abs ((i : ℝ) - k)]
  unfold cone
  linarith [mul_le_mul_of_nonneg_left h₃ hδ.le]

private theorem cone_best (h : Paced p N) (hδ : 0 < δ) (hN : 4 < δ * N) (i : ℕ) :
    ∃ j, j < i + N ∧ i < j + N ∧
      ∀ k, k ≤ i + N → i ≤ k + N → cone p δ i k ≤ cone p δ i j := by
  obtain ⟨j, hj, hm⟩ := Finset.exists_max_image (Finset.Icc (i - N) (i + N))
    (cone p δ i) ⟨i, Finset.mem_Icc.mpr ⟨by omega, by omega⟩⟩
  obtain ⟨hj, hj'⟩ := Finset.mem_Icc.mp hj
  have hb (k) (hk : k ≤ i + N) (hk' : i ≤ k + N) :=
    hm k (Finset.mem_Icc.mpr ⟨by omega, hk⟩)
  refine ⟨j, ?_, ?_, hb⟩
  all_goals
    have hu := hb i (by omega) (by omega)
    have ho : (p j : ℝ) ≤ p i + 4 := by
      exact_mod_cast h.osc j i (by omega) (by omega)
    have hd : |(i : ℝ) - j| < N := by
      by_contra! hn
      simp only [cone, sub_self, abs_zero, mul_zero, sub_zero] at hu
      linarith [mul_le_mul_of_nonneg_left hn hδ.le]
    have h₁ : (j : ℝ) < i + N := by linarith [(abs_lt.mp hd).1]
    have h₂ : (i : ℝ) < j + N := by linarith [(abs_lt.mp hd).2]
    first | exact_mod_cast h₁ | exact_mod_cast h₂

theorem exists_envelope (h : Paced p N) (hδ : 0 < δ) (hN : 4 < δ * N) :
    ∃ A, Envelope p N δ A := by
  choose f hf hg hh using cone_best h hδ hN
  let A (i : ℕ) := max 0 (cone p δ i (f i))
  refine ⟨A, ⟨fun i ↦ ?_, fun i ↦ le_max_left _ _, fun i hi ↦ ?_, fun i j hi hj ↦ ?_⟩⟩
  · have hv := hh i i (by omega) (by omega)
    exact (show (p i : ℝ) - 2 ≤ cone p δ i (f i) by simpa [cone] using hv).trans (le_max_right _ _)
  · have hc : 0 < cone p δ i (f i) := (lt_max_iff.mp hi).resolve_left (lt_irrefl _)
    refine ⟨f i, (hf i).le, (hg i).le, ?_⟩
    rw [show A i = _ from max_eq_right hc.le]
    exact sub_le_self _ (mul_nonneg hδ.le (abs_nonneg _))
  · have hv := hh j (f i) (by have := hf i; omega) (by have := hg i; omega)
    apply max_le
    · exact add_nonneg (le_max_left _ _) hδ.le
    exact (cone_diff hδ p hi hj _).trans (add_le_add_left (hv.trans (le_max_right _ _)) _)

end TopologyByExample.Accessible
