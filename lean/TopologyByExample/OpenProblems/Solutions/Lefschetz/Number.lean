/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.Trace
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# The rational Lefschetz number

Take the alternating trace of the induced maps on rational singular homology.
The finite sum formula applies when the homology vanishes above a given bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X]

/-- The rational Lefschetz number, intended for spaces with finite-dimensional
rational homology vanishing in high degrees. -/
def number (f : C(X, X)) : ℚ :=
  ∑ᶠ n : ℕ, (-1 : ℚ) ^ n * LinearMap.trace ℚ (SingularHomology ℚ X n)
    (singularHomologyMap ℚ f n).hom

/-- Compute the number using any upper bound for the nonzero homology degrees. -/
theorem number_eq_sum (f : C(X, X)) (d : ℕ)
    (hv : ∀ n, d < n → Subsingleton (SingularHomology ℚ X n)) :
    number f = ∑ n ∈ Finset.range (d + 1), (-1 : ℚ) ^ n *
      LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom := by
  apply finsum_eq_sum_of_support_subset
  intro n hn
  apply Finset.mem_range.mpr
  by_contra! h
  have := hv n h
  have hz : (singularHomologyMap ℚ f n).hom = 0 :=
    LinearMap.ext fun _ ↦ Subsingleton.elim _ _
  exact hn (by simp [hz])

/-- Every partial alternating sum of homology traces is one on a rationally acyclic space. -/
theorem acyclic_trace (X : Type*) [TopologicalSpace X] [h : RationallyAcyclicSpace X]
    (f : C(X, X)) (d : ℕ) :
    ∑ n ∈ Finset.range (d + 1), (-1 : ℚ) ^ n *
      LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom = 1 := by
  rw [Finset.sum_eq_single_of_mem 0 (Finset.mem_range.mpr (Nat.succ_pos _))]
  · have := h.pathConnected
    let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
    have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
    have h₀ : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
      LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x)
    rw [h₀, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one, pow_zero, one_mul]
  · intro n _ hn
    have := h.vanish n (Nat.one_le_iff_ne_zero.mpr hn)
    have hz : (singularHomologyMap ℚ f n).hom = 0 :=
      LinearMap.ext fun _ ↦ Subsingleton.elim _ _
    rw [hz, map_zero, mul_zero]

/-- On a rationally acyclic space the Lefschetz number is always one. -/
theorem number_acyclic [h : RationallyAcyclicSpace X] (f : C(X, X)) : number f = 1 :=
  (number_eq_sum f 0 h.vanish).trans (acyclic_trace X f 0)

end TopologyByExample.Lefschetz
