/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.LinearAlgebra.Trace

/-!
# The trace of a graded commutator on bounded singular homology

An identity operator expressed as the graded commutator of operators of degrees `k` and `-k`
has zero alternating trace. This argument works over any field.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open scoped BigOperators

/-- A graded commutator that acts as the identity forces the alternating sum of the Betti
numbers to vanish in the coefficient field. -/
theorem euler_trace {K X : Type} [Field K] [TopologicalSpace X] (k N : ℕ)
    (hvan : ∀ n ≥ N, Subsingleton (SingularHomology K X n))
    (hfin : ∀ n, Module.Finite K (SingularHomology K X n))
    (L : ∀ n, SingularHomology K X n →ₗ[K] SingularHomology K X (k + n))
    (D : ∀ n, SingularHomology K X (k + n) →ₗ[K] SingularHomology K X n)
    (hlo : ∀ n, n < k → ∀ x, D n (L n x) = x)
    (hhi : ∀ n x, D (k + n) (L (k + n) x) - (-1 : K) ^ k • L n (D n x) = x) :
    (∑ n ∈ Finset.range N, (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)) =
      0 := by
  let t (n : ℕ) : K := LinearMap.trace K (SingularHomology K X n) ((D n).comp (L n))
  let a (n : ℕ) : K := (-1 : K) ^ n * t n
  let b (n : ℕ) : K := (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)
  have hlo' (n : ℕ) (hn : n < k) : b n = a n := by
    have := hfin n
    have heq : (D n).comp (L n) = LinearMap.id := LinearMap.ext (hlo n hn)
    dsimp only [b, a, t]
    rw [heq, LinearMap.trace_id]
  have hhi' (n : ℕ) : b (k + n) = a (k + n) - a n := by
    have := hfin n
    have := hfin (k + n)
    have heq : (D (k + n)).comp (L (k + n)) - (-1 : K) ^ k • (L n).comp (D n) =
        LinearMap.id := LinearMap.ext (hhi n)
    have htrace := congrArg (LinearMap.trace K (SingularHomology K X (k + n))) heq
    rw [map_sub, map_smul, LinearMap.trace_id, ← LinearMap.trace_comp_comm' (L n) (D n)] at htrace
    change t (k + n) - (-1 : K) ^ k * t n = _ at htrace
    have hsign : (-1 : K) ^ (k + n) * (-1 : K) ^ k = (-1 : K) ^ n := by
      rw [pow_add, mul_right_comm, ← mul_pow]
      simp
    dsimp only [a, b]
    rw [← htrace, mul_sub, ← mul_assoc, hsign]
  have ha (n : ℕ) (hn : N ≤ n) : a n = 0 := by
    have := hvan n hn
    have heq : (D n).comp (L n) = 0 := LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    simp [a, t, heq]
  have hb (n : ℕ) (hn : N ≤ n) : b n = 0 := by
    have := hvan n hn
    simp [b, Module.finrank_eq_zero_of_subsingleton]
  have hextend (f : ℕ → K) (hf : ∀ n ≥ N, f n = 0) :
      ∑ n ∈ Finset.range N, f n = ∑ n ∈ Finset.range (k + N), f n :=
    Finset.sum_subset (Finset.range_mono (Nat.le_add_left N k)) fun n _ hn ↦
      hf n (Nat.le_of_not_lt (fun h ↦ hn (Finset.mem_range.mpr h)))
  change ∑ n ∈ Finset.range N, b n = 0
  calc
    ∑ n ∈ Finset.range N, b n = ∑ n ∈ Finset.range (k + N), b n := hextend b hb
    _ = (∑ n ∈ Finset.range k, a n) + (∑ n ∈ Finset.range N, (a (k + n) - a n)) := by
      rw [Finset.sum_range_add]
      congr 1
      · exact Finset.sum_congr rfl fun n hn ↦ hlo' n (Finset.mem_range.mp hn)
      · exact Finset.sum_congr rfl fun n _ ↦ hhi' n
    _ = (∑ n ∈ Finset.range (k + N), a n) - (∑ n ∈ Finset.range N, a n) := by
      rw [Finset.sum_sub_distrib, Finset.sum_range_add, add_sub_assoc]
    _ = 0 := by rw [← hextend a ha, sub_self]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
