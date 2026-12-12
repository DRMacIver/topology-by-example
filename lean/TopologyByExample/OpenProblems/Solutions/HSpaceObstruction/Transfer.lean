/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Bridge
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Trace

/-!
# Transferring a graded commutator from chains to homology

The degree-`k` raising map determines which part of the lowering map contributes to the
commutator on homology. Replacing a homogeneous cycle by its chosen representative changes
the result only by a boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

open scoped BigOperators

variable {K X : Type} [Field K] [TopologicalSpace X]

/-- A graded commutator on total chains that acts as the identity in the degree of each homogeneous
cycle forces the alternating sum of the Betti numbers to vanish in the field. -/
theorem trace_of_chains (k N : ℕ)
    (hvan : ∀ n ≥ N, Subsingleton (SingularHomology K X n))
    (hfin : ∀ n, Module.Finite K (SingularHomology K X n))
    (L D : Total K X →ₗ[K] Total K X)
    (ld : ∀ x, bd (L x) = (-1 : K) ^ k • L (bd x))
    (dd : ∀ x, bd (D x) = (-1 : K) ^ k • D (bd x))
    (hl : ∀ n x, part (k + n) (L x) = L (part n x))
    (hlow : ∀ i, i < k → ∀ x, part i (L x) = 0)
    (hcomm : ∀ (n : ℕ) (x : Total K X), bd x = 0 → part n x = x →
      hc n (D (L x)) = hc n x + (-1 : K) ^ k • hc n (L (D x))) :
    (∑ n ∈ Finset.range N, (-1 : K) ^ n * (Module.finrank K (SingularHomology K X n) : K)) =
      0 := by
  let L' (n : ℕ) : SingularHomology K X n →ₗ[K] SingularHomology K X (k + n) :=
    (hc (k + n)).comp (L.comp (rep n))
  let D' (n : ℕ) : SingularHomology K X (k + n) →ₗ[K] SingularHomology K X n :=
    (hc n).comp (D.comp (rep (k + n)))
  have hcomp (F : Total K X →ₗ[K] Total K X)
      (hF : ∀ x, bd (F x) = (-1 : K) ^ k • F (bd x))
      (i j : ℕ) (x : Total K X) (hx : bd x = 0) :
      hc j (F (part i x)) = hc j (F (rep i (hc i x))) := by
    have hcycle : bd (part i x) = 0 := by
      cases i with
      | zero => exact bd_inc_zero _
      | succ i => rw [← part_bd i x, hx, map_zero]
    have hhomogeneous : inc i (proj i (part i x)) = part i x := by simp [part]
    obtain ⟨y, hy⟩ := rep_hc i (part i x) hcycle hhomogeneous
    have hboundary : hc j (F (bd y)) = 0 := by
      have h := congrArg (hc j) (hF y)
      simp only [hc_bd, map_smul] at h
      exact (smul_eq_zero.mp h.symm).resolve_left (pow_ne_zero k (neg_ne_zero.mpr one_ne_zero))
    have heq := congrArg (fun c ↦ hc j (F c)) hy
    simp only [map_sub, hboundary] at heq
    rw [← hc_inc_proj i x]
    exact sub_eq_zero.mp heq
  have hDL (n : ℕ) (a : SingularHomology K X n) :
      D' n (L' n a) = hc n (D (L (rep n a))) := by
    change hc n (D (rep (k + n) (hc (k + n) (L (rep n a))))) = _
    rw [← hcomp D dd (k + n) n _ (by rw [ld, bd_rep, map_zero, smul_zero]), hl]
    rw [show part n (rep n a) = rep n a from inc_proj_rep n a]
  have hLD (n : ℕ) (a : SingularHomology K X (k + n)) :
      L' n (D' n a) = hc (k + n) (L (D (rep (k + n) a))) := by
    change hc (k + n) (L (rep n (hc n (D (rep (k + n) a))))) = _
    rw [← hcomp L ld n (k + n) _ (by rw [dd, bd_rep, map_zero, smul_zero]), ← hl]
    exact hc_inc_proj (k + n) _
  apply euler_trace k N hvan hfin L' D'
  · intro n hn a
    have h := hcomm n (rep n a) (bd_rep n a) (inc_proj_rep n a)
    have hzero : hc n (L (D (rep n a))) = 0 := by
      rw [← hc_inc_proj n (L (D (rep n a)))]
      change hc n (part n (L (D (rep n a)))) = 0
      rw [hlow n hn, map_zero]
    rw [hDL, h, hc_rep, hzero, smul_zero, add_zero]
  · intro n a
    have h := hcomm (k + n) (rep (k + n) a) (bd_rep (k + n) a) (inc_proj_rep (k + n) a)
    rw [hDL, hLD, h, hc_rep, add_sub_cancel_right]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
