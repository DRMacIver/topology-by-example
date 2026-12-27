/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Barycentric
import Mathlib.Tactic.Linarith

/-!
# Averaging a distance bound

An upper bound on the support also bounds the weighted
average. At a distinguished vertex the improvement can be
retained with its barycentric coefficient.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

open McCord (Realization compactSpace_realization)

namespace Poly

variable {P Q R : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  [PartialOrder R] [Fintype R]

/-- The expectation of a real function of the vertices. -/
def avg (x : Poly P) (f : P → ℝ) : ℝ := ∑ i, x.weight i * f i

theorem avg_const (x : Poly P) (c : ℝ) : avg x (fun _ ↦ c) = c := by
  rw [avg, ← Finset.sum_mul, x.sum_weight, one_mul]

theorem avg_sub (x : Poly P) (f g : P → ℝ) :
    avg x (fun i ↦ f i - g i) = avg x f - avg x g := by
  simp only [avg, mul_sub, Finset.sum_sub_distrib]

theorem avg_mono {x : Poly P} {f g : P → ℝ} (h : ∀ i, 0 < x.weight i → f i ≤ g i) :
    avg x f ≤ avg x g := by
  refine Finset.sum_le_sum fun i _ ↦ ?_
  rcases (x.weight_nonneg i).eq_or_lt with hi | hi
  · simp [← hi]
  · exact mul_le_mul_of_nonneg_left (h _ hi) hi.le

theorem avg_le {x : Poly P} {f : P → ℝ} {c : ℝ} (h : ∀ i, 0 < x.weight i → f i ≤ c) :
    avg x f ≤ c := (avg_mono (g := fun _ ↦ c) h).trans_eq (avg_const x c)

theorem avg_le_at {x : Poly P} {f : P → ℝ} {c : ℝ} (h : ∀ i, 0 < x.weight i → f i ≤ c)
    (p : P) : avg x f ≤ c - x.weight p * (c - f p) := by
  have hn (i : P) : 0 ≤ x.weight i * (c - f i) := by
    rcases (x.weight_nonneg i).eq_or_lt with hi | hi
    · simp [← hi]
    · exact mul_nonneg hi.le (sub_nonneg.mpr (h _ hi))
  have hs : x.weight p * (c - f p) ≤ avg x (fun i ↦ c - f i) :=
    Finset.single_le_sum (fun i _ ↦ hn i) (Finset.mem_univ p)
  rw [avg_sub x (fun _ ↦ c) f, avg_const] at hs
  linarith

theorem Bary.gap_avg {f : Poly P → Poly Q} (hf : Bary f) (x : Poly P) (z : Poly Q) :
    gap (f x) z ≤ avg x (fun i ↦ gap (f (pt i)) z) := by
  calc
    gap (f x) z ≤ ∑ j, ∑ i, x.weight i * |(f (pt i)).weight j - z.weight j| := by
      refine Finset.sum_le_sum fun j _ ↦ ?_
      have he : (f x).weight j - z.weight j =
          avg x (fun i ↦ (f (pt i)).weight j - z.weight j) := by
        rw [avg_sub x (fun i ↦ (f (pt i)).weight j) (fun _ ↦ z.weight j),
          avg_const, hf x j]
        rfl
      rw [he, avg]
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ ↦ ?_)
      rw [abs_mul, abs_of_nonneg (x.weight_nonneg i)]
    _ = avg x (fun i ↦ gap (f (pt i)) z) := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun _ _ ↦ (Finset.mul_sum _ _ _).symm

end Poly

end TopologyByExample.CellLike
