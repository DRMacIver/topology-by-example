/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Descent
public import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.Ring

/-!
# Homotopy invariance of the alternating trace on finite orbit chains

The two traces involving each homotopy operator occur in consecutive
degrees. They agree by cyclicity and have opposite signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

variable {A : ℕ → Type} [∀ n, Finite (A n)]
  {d : ∀ n, V (A (n + 1)) →ₗ[ℚ] V (A n)}
  {u v : ∀ n, Module.End ℚ (V (A n))}

/-- Alternating sum through degree N, inclusive. -/
def alternating (u : ∀ n, Module.End ℚ (V (A n))) (N : ℕ) : ℚ :=
  ∑ n ∈ Finset.range (N + 1), (-1 : ℚ) ^ n * LinearMap.trace ℚ _ (u n)

/-- With no higher generators the homotopy correction has zero trace. -/
theorem Related.alternating_eq (h : Related d u v) (N : ℕ) [IsEmpty (A (N + 1))] :
    alternating u N = alternating v N := by
  obtain ⟨k, h₀, hs⟩ := h
  have partial_sum (n : ℕ) : alternating u n - alternating v n =
      (-1 : ℚ) ^ n * LinearMap.trace ℚ _ ((d n).comp (k n)) := by
    induction n with
    | zero =>
      have eq : (d 0).comp (k 0) = u 0 - v 0 := LinearMap.ext h₀
      simp only [alternating, Nat.zero_add, Finset.sum_range_one, pow_zero, one_mul, eq, map_sub]
    | succ n ih =>
      have eq : u (n + 1) - v (n + 1) =
          (d (n + 1)).comp (k (n + 1)) + (k n).comp (d n) :=
        LinearMap.ext fun z ↦ (hs n z).symm
      unfold alternating at *
      rw [Finset.sum_range_succ, Finset.sum_range_succ (f := fun m ↦
        (-1 : ℚ) ^ m * LinearMap.trace ℚ _ (v m)), add_sub_add_comm, ih, ← mul_sub,
        ← map_sub, eq, map_add, LinearMap.trace_comp_comm' (d n) (k n), pow_succ]
      ring
  apply sub_eq_zero.mp
  rw [partial_sum, show k N = 0 by
    ext x i
    exact isEmptyElim i, LinearMap.comp_zero, map_zero, mul_zero]

end TopologyByExample.OrbitLefschetz
