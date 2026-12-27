/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSchema
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.Algebra.Polynomial.Eval.Degree
public import Mathlib.Algebra.BigOperators.Fin

/-!
# Interpolation on tuples with repetitions

Lagrange interpolation needs at most as many coefficients as there
are inputs. A common vanishing factor allows some of those inputs
to be held fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open Polynomial

variable {n : ℕ}

private theorem polynomial (z : Vec n) (ρ r : ℝ → ℝ) (hi : InjOn ρ (range z)) :
    ∃ t : Vec n, ∀ i, ∑ j, t j * ρ (z i) ^ j.val = r (z i) := by
  classical
  let s := Finset.univ.image z
  have hs : (s : Set ℝ) = range z := by simp [s]
  have hρ : InjOn ρ s := hs.symm ▸ hi
  let p := Lagrange.interpolate s ρ r
  have ht : p.natDegree ≤ s.card - 1 :=
    natDegree_le_of_degree_le (Lagrange.degree_interpolate_le r hρ)
  have hc : s.card ≤ n := Finset.card_image_le.trans (by simp)
  refine ⟨fun j ↦ p.coeff j.val, fun i ↦ ?_⟩
  have hn : p.natDegree < n := by
    have := i.isLt
    omega
  have hm : z i ∈ s := Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩
  have he : p.eval (ρ (z i)) = r (z i) := Lagrange.eval_interpolate_at_node r hρ hm
  rw [eval_eq_sum_range' hn] at he
  exact (Fin.sum_univ_eq_sum_range (fun j ↦ p.coeff j * ρ (z i) ^ j) n).trans he

/-- Interpolate values using weighted powers of an injective scalar coordinate. -/
theorem weighted_powers (z : Vec n) (ρ w r : ℝ → ℝ) (hi : InjOn ρ (range z))
    (hw : ∀ x, w x = 0 → r x = 0) :
    ∃ t : Vec n, ∀ i, ∑ j, t j * (w (z i) * ρ (z i) ^ j.val) = r (z i) := by
  obtain ⟨t, ht⟩ := polynomial z ρ (fun x ↦ r x / w x) hi
  refine ⟨t, fun i ↦ ?_⟩
  calc
    _ = (∑ j, t j * ρ (z i) ^ j.val) * w (z i) := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    _ = _ := by
      rw [ht]
      by_cases h : w (z i) = 0
      · rw [h, mul_zero, hw _ h]
      exact div_mul_cancel₀ _ h

end TopologyByExample.JonesAdditive
