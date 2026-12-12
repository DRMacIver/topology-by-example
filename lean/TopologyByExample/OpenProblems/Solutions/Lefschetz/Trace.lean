/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import Mathlib.Algebra.Field.Rat
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# The finite trace obstruction for a chain homotopy

If the degree-raising maps of a graded free module have finite image support and vanish in high
degrees, the traces of the two compositions with the degree-lowering maps cancel in consecutive
degrees. A degree-zero term of trace one therefore prevents their sum from having zero diagonal
in every degree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.Lefschetz

universe u

private theorem linearMap_apply_eq_sum {α β : Type*} (f : (α →₀ ℚ) →ₗ[ℚ] (β →₀ ℚ))
    {x : α →₀ ℚ} {s : Finset α} (hx : x.support ⊆ s) (j : β) :
    f x j = ∑ i ∈ s, x i * f (Finsupp.single i 1) j := by
  have hsum : x = ∑ i ∈ s, x i • Finsupp.single i (1 : ℚ) := by
    calc
      x = ∑ i ∈ x.support, Finsupp.single i (x i) := (Finsupp.sum_single x).symm
      _ = ∑ i ∈ s, Finsupp.single i (x i) :=
        Finset.sum_subset hx fun i _ hi => by simp [Finsupp.notMem_support_iff.mp hi]
      _ = ∑ i ∈ s, x i • Finsupp.single i (1 : ℚ) := by
        simp only [Finsupp.smul_single_one]
  nth_rw 1 [hsum]
  simp only [map_sum, map_smul, Finsupp.finsetSum_apply, Finsupp.smul_apply, smul_eq_mul]

private theorem sum_diagonal_comm {α β : Type*}
    (d : (β →₀ ℚ) →ₗ[ℚ] (α →₀ ℚ)) (R : (α →₀ ℚ) →ₗ[ℚ] (β →₀ ℚ))
    {s : Finset α} {t v : Finset β} (hR : ∀ x, (R x).support ⊆ t)
    (hd : ∀ j ∈ t, (d (Finsupp.single j 1)).support ⊆ s) (htv : t ⊆ v) :
    ∑ i ∈ s, d (R (Finsupp.single i 1)) i = ∑ j ∈ v, R (d (Finsupp.single j 1)) j := by
  calc
    ∑ i ∈ s, d (R (Finsupp.single i 1)) i =
        ∑ i ∈ s, ∑ j ∈ t, R (Finsupp.single i 1) j * d (Finsupp.single j 1) i :=
      Finset.sum_congr rfl fun i _ => linearMap_apply_eq_sum d (hR _) i
    _ = ∑ j ∈ t, ∑ i ∈ s, d (Finsupp.single j 1) i * R (Finsupp.single i 1) j := by
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ =>
        Finset.sum_congr rfl fun i _ => mul_comm _ _
    _ = ∑ j ∈ t, R (d (Finsupp.single j 1)) j :=
      Finset.sum_congr rfl fun j hj => (linearMap_apply_eq_sum R (hd j hj) j).symm
    _ = ∑ j ∈ v, R (d (Finsupp.single j 1)) j :=
      Finset.sum_subset htv fun j _ hj =>
        Finsupp.notMem_support_iff.mp fun h => hj (hR _ h)

/-- A finitely supported graded chain homotopy cannot cancel a degree-zero term of trace one
while leaving the diagonal zero in every degree. -/
theorem trace_contradiction (α : ℕ → Type u)
    (d : ∀ n, (α (n + 1) →₀ ℚ) →ₗ[ℚ] (α n →₀ ℚ))
    (b : α 0 →₀ ℚ) (hb : ∑ i ∈ b.support, b i = 1)
    (R : ∀ n, (α n →₀ ℚ) →ₗ[ℚ] (α (n + 1) →₀ ℚ))
    (hr : ∀ n, ∃ t : Finset (α (n + 1)), ∀ x, (R n x).support ⊆ t)
    (ht : ∃ N, ∀ n ≥ N, R n = 0)
    (h0 : ∀ i : α 0, (d 0 (R 0 (Finsupp.single i 1)) + b) i = 0)
    (hs : ∀ n (i : α (n + 1)),
      (d (n + 1) (R (n + 1) (Finsupp.single i 1)) + R n (d n (Finsupp.single i 1))) i = 0) :
    False := by
  classical
  choose t htR using hr
  obtain ⟨N, hN⟩ := ht
  let boundarySupport (n : ℕ) : Finset (α n) :=
    (t n).biUnion (fun j => (d n (Finsupp.single j 1)).support)
  let s : ∀ n, Finset (α n)
    | 0 => b.support ∪ boundarySupport 0
    | n + 1 => t n ∪ boundarySupport (n + 1)
  have hboundary (n : ℕ) : boundarySupport n ⊆ s n := by
    cases n <;> exact Finset.subset_union_right
  let tr (n : ℕ) : ℚ := ∑ i ∈ s n, d n (R n (Finsupp.single i 1)) i
  have hcomm (n : ℕ) : tr n = ∑ j ∈ s (n + 1), R n (d n (Finsupp.single j 1)) j :=
    sum_diagonal_comm (d n) (R n) (htR n)
      (fun j hj i hi => hboundary n (Finset.mem_biUnion.mpr ⟨j, hj, hi⟩))
      Finset.subset_union_left
  have hb' : (∑ i ∈ s 0, b i) = 1 :=
    (Finset.sum_subset Finset.subset_union_left
      fun _ _ hi => Finsupp.notMem_support_iff.mp hi).symm.trans hb
  have htrace_zero : tr 0 + 1 = 0 := by
    rw [← hb']
    change (∑ i ∈ s 0, d 0 (R 0 (Finsupp.single i 1)) i) + ∑ i ∈ s 0, b i = 0
    simp only [← Finset.sum_add_distrib, ← Finsupp.add_apply, h0, Finset.sum_const_zero]
  have htrace_succ (n : ℕ) : tr (n + 1) + tr n = 0 := by
    rw [hcomm n]
    change (∑ i ∈ s (n + 1), d (n + 1) (R (n + 1) (Finsupp.single i 1)) i) +
      ∑ i ∈ s (n + 1), R n (d n (Finsupp.single i 1)) i = 0
    simp only [← Finset.sum_add_distrib, ← Finsupp.add_apply, hs, Finset.sum_const_zero]
  have hnonzero (n : ℕ) : tr n ≠ 0 := by
    induction n with
    | zero =>
      intro h
      rw [h, zero_add] at htrace_zero
      exact one_ne_zero htrace_zero
    | succ n ih =>
      intro h
      have hsum := htrace_succ n
      rw [h, zero_add] at hsum
      exact ih hsum
  exact hnonzero N (by simp [tr, hN N le_rfl])

end TopologyByExample.Lefschetz
