/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Trace
public import TopologyByExample.Theorems.CWHopfBase

/-!
# Euler characteristic from a graded commutator

A degree-raising map and a lowering map whose graded commutator is the identity
force the alternating sum of dimensions to vanish. The argument works in odd
and even degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open LinearMap Finset

/-- The supertrace of a graded commutator is zero. -/
theorem trace_zero (H : ℕ → Type*) [∀ n, AddCommGroup (H n)] [∀ n, Module 𝕜 (H n)]
    [∀ n, Module.Finite 𝕜 (H n)] (N : ℕ) (hN : ∀ n, N ≤ n → Subsingleton (H n))
    (m : ℕ) (_hm : 0 < m) (M : ∀ n, H n →ₗ[𝕜] H (m + n)) (D : ∀ n, H (m + n) →ₗ[𝕜] H n)
    (hlo : ∀ n < m, ∀ x, D n (M n x) = x)
    (hhi : ∀ n, ∀ x, D (m + n) (M (m + n) x) = x + (-1 : 𝕜) ^ m • M n (D n x)) :
    (↑(∑ n ∈ range N, (-1 : ℤ) ^ n * (Module.finrank 𝕜 (H n) : ℤ) : ℤ) : 𝕜) = 0 := by
  let t (n : ℕ) := (-1 : 𝕜) ^ n * trace 𝕜 _ (D n ∘ₗ M n)
  let e (n : ℕ) := (-1 : 𝕜) ^ n * (Module.finrank 𝕜 (H n) : 𝕜)
  let f (n : ℕ) := t n - e n
  have low (n : ℕ) (hn : n < m) : f n = 0 := by
    have he : D n ∘ₗ M n = LinearMap.id := LinearMap.ext (hlo n hn)
    simp only [f, t, e, he, trace_id, sub_self]
  have high (n : ℕ) : f (m + n) = t n := by
    have he : D (m + n) ∘ₗ M (m + n) =
        LinearMap.id + (-1 : 𝕜) ^ m • (M n ∘ₗ D n) := LinearMap.ext (hhi n)
    dsimp only [f, t, e]
    rw [he, map_add, trace_id, map_smul, smul_eq_mul, trace_comp_comm', pow_add]
    have hs : (-1 : 𝕜) ^ m * (-1) ^ m = 1 := by rw [← mul_pow]; simp
    linear_combination (-1 : 𝕜) ^ n * trace 𝕜 _ (D n ∘ₗ M n) * hs
  have top (n : ℕ) : f (N + n) = 0 := by
    have := hN (N + n) (by omega)
    have he : D (N + n) ∘ₗ M (N + n) = LinearMap.id := LinearMap.ext fun _ ↦
      Subsingleton.elim _ _
    simp only [f, t, e, he, trace_id, sub_self]
  have eq : ∑ n ∈ range (m + N), f n = ∑ n ∈ range N, t n := by
    rw [sum_range_add, sum_eq_zero (fun i hi ↦ low i (mem_range.mp hi)), zero_add]
    exact sum_congr rfl fun i _ ↦ high i
  rw [Nat.add_comm m N, sum_range_add, sum_eq_zero (s := range m) (fun i _ ↦ top i),
    add_zero] at eq
  simp only [f, sum_sub_distrib, sub_eq_self] at eq
  unfold e at eq
  push_cast
  exact eq

end TopologyByExample.CWComplexes.Hopf
