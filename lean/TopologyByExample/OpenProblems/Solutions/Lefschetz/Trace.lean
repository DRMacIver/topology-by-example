/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Cancellation of the homological supertrace

For finite-dimensional spaces in each degree, the trace of an endomorphism factoring
through a free chain module equals a sum of finitely many chain diagonal entries.
Diagonal identities with a finitely supported degree-raising operator then force
the alternating sum of these traces to vanish.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open scoped BigOperators

namespace TopologyByExample.Lefschetz

universe u v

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

private noncomputable def traceSupport {A V : Type*} [AddCommGroup V] [Module ℚ V]
    [Module.Finite ℚ V] (j : V →ₗ[ℚ] (A →₀ ℚ)) : Finset A := by
  classical
  exact Finset.univ.biUnion (fun k => (j (Module.finBasis ℚ V k)).support)

private theorem trace_eq_sum_diagonal {A V : Type*} [AddCommGroup V] [Module ℚ V]
    [Module.Finite ℚ V] (p : (A →₀ ℚ) →ₗ[ℚ] V) (j : V →ₗ[ℚ] (A →₀ ℚ))
    {s : Finset A} (hs : traceSupport j ⊆ s) :
    LinearMap.trace ℚ V (p.comp j) = ∑ i ∈ s, j (p (Finsupp.single i 1)) i := by
  classical
  let b := Module.finBasis ℚ V
  let j' := j.comp b.repr.symm.toLinearMap
  let p' := b.repr.toLinearMap.comp p
  have hcolumn k : (j' (Finsupp.single k 1)).support ⊆ s := by
    simp only [j', LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, b.repr_symm_single, one_smul]
    intro i hi
    exact hs (Finset.mem_biUnion.mpr ⟨k, Finset.mem_univ _, hi⟩)
  have hcomm := (sum_diagonal_comm j' p' (s := s) (t := Finset.univ)
    (fun x => Finset.subset_univ (p' x).support) (fun k _ => hcolumn k) Finset.Subset.rfl).symm
  rw [LinearMap.trace_eq_matrix_trace ℚ b]
  simpa only [j', p', LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, b.repr_symm_single,
    one_smul, Matrix.trace, Matrix.diag, LinearMap.toMatrix_apply, LinearEquiv.symm_apply_apply]
    using hcomm

/-- A degreewise diagonal identity with a finitely supported chain homotopy forces the
alternating sum of homological traces to vanish up to any cutoff containing the homotopy. -/
theorem supertrace (α : ℕ → Type u)
    (d : ∀ n, (α (n + 1) →₀ ℚ) →ₗ[ℚ] (α n →₀ ℚ))
    (R : ∀ n, (α n →₀ ℚ) →ₗ[ℚ] (α (n + 1) →₀ ℚ))
    (hr : ∀ n, ∃ t : Finset (α (n + 1)), ∀ x, (R n x).support ⊆ t)
    (H : ℕ → Type v) [∀ n, AddCommGroup (H n)] [∀ n, Module ℚ (H n)]
    [∀ n, Module.Finite ℚ (H n)]
    (p : ∀ n, (α n →₀ ℚ) →ₗ[ℚ] H n) (j : ∀ n, H n →ₗ[ℚ] (α n →₀ ℚ))
    (h0 : ∀ i : α 0, (d 0 (R 0 (Finsupp.single i 1)) + j 0 (p 0 (Finsupp.single i 1))) i = 0)
    (hs : ∀ n (i : α (n + 1)),
      (d (n + 1) (R (n + 1) (Finsupp.single i 1)) + R n (d n (Finsupp.single i 1)) +
        j (n + 1) (p (n + 1) (Finsupp.single i 1))) i = 0)
    (N : ℕ) (hN : ∀ n, N ≤ n + 1 → R n = 0) :
    ∑ n ∈ Finset.range N, (-1 : ℚ) ^ n * LinearMap.trace ℚ (H n) ((p n).comp (j n)) = 0 := by
  classical
  choose t ht using hr
  let boundarySupport (n : ℕ) : Finset (α n) :=
    (t n).biUnion (fun k => (d n (Finsupp.single k 1)).support)
  let requiredSupport (n : ℕ) := traceSupport (j n) ∪ boundarySupport n
  let s : ∀ n, Finset (α n)
    | 0 => requiredSupport 0
    | n + 1 => t n ∪ requiredSupport (n + 1)
  have hrequired (n : ℕ) : requiredSupport n ⊆ s n := by
    cases n with
    | zero => exact Finset.Subset.rfl
    | succ n => exact Finset.subset_union_right
  let tr (n : ℕ) : ℚ := ∑ i ∈ s n, d n (R n (Finsupp.single i 1)) i
  let homTrace (n : ℕ) : ℚ := LinearMap.trace ℚ (H n) ((p n).comp (j n))
  have hhom (n : ℕ) : homTrace n = ∑ i ∈ s n, j n (p n (Finsupp.single i 1)) i :=
    trace_eq_sum_diagonal (p n) (j n) (Finset.subset_union_left.trans (hrequired n))
  have hcomm (n : ℕ) : tr n = ∑ k ∈ s (n + 1), R n (d n (Finsupp.single k 1)) k :=
    sum_diagonal_comm (d n) (R n) (ht n)
      (fun k hk i hi => hrequired n (Finset.mem_union_right _
        (Finset.mem_biUnion.mpr ⟨k, hk, hi⟩))) Finset.subset_union_left
  have htrace_zero : tr 0 + homTrace 0 = 0 := by
    rw [hhom 0]
    simp only [tr, ← Finset.sum_add_distrib, ← Finsupp.add_apply, h0, Finset.sum_const_zero]
  have htrace_succ (n : ℕ) : tr (n + 1) + tr n + homTrace (n + 1) = 0 := by
    rw [hcomm n, hhom (n + 1)]
    simp only [tr, ← Finset.sum_add_distrib, ← Finsupp.add_apply, hs, Finset.sum_const_zero]
  have hsum (m : ℕ) :
      (∑ n ∈ Finset.range (m + 1), (-1 : ℚ) ^ n * homTrace n) =
        -((-1 : ℚ) ^ m * tr m) := by
    induction m with
    | zero =>
      simpa only [zero_add, Finset.sum_range_one, pow_zero, one_mul] using
        eq_neg_of_add_eq_zero_right htrace_zero
    | succ m ih =>
      rw [Finset.sum_range_succ, ih, eq_neg_of_add_eq_zero_right (htrace_succ m), pow_succ]
      ring
  cases N with
  | zero => simp
  | succ m =>
    change (∑ n ∈ Finset.range (m + 1), (-1 : ℚ) ^ n * homTrace n) = 0
    rw [hsum m]
    simp [tr, hN m (Nat.le_refl _)]

end TopologyByExample.Lefschetz
