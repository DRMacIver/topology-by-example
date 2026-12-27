/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaFixedPoints
public import TopologyByExample.Theorems.BoundedTurningFrontier
import TopologyByExample.Theorems.ComplexDynamics.RealJuliaCuts
import TopologyByExample.Theorems.ComplexDynamics.ParabolicDirections
import TopologyByExample.Theorems.PlaneTopology.ReflectedDistances

/-!
# The cusp of the parabolic Julia set

At the parameter one quarter the Julia curve comes arbitrarily
close to its fixed point tangentially from the right. A reflected
pair forces any connection in the filled Julia set to cross the
real axis at or to the left of the fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Complex
open scoped ComplexConjugate

namespace TopologyByExample

/-- Some third preimage of the parabolic fixed point is to its
right. -/
theorem exists_mem_juliaSet_quarter_right :
    ∃ z ∈ juliaSet (1 / 4), 1 / 2 < z.re := by
  let y := Real.sqrt (3 / 4)
  have hy : y ^ 2 = 3 / 4 := Real.sq_sqrt (by norm_num)
  have hm : -(1 / 2 : ℂ) ∈ juliaSet (1 / 4) := by
    apply quadraticMap_mem_juliaSet_iff.mp
    rw [show quadraticMap (1 / 4) (-(1 / 2)) = 1 / 2 from
      by change (-(1 / 2 : ℂ)) ^ 2 + 1 / 4 = _; ring]
    exact half_mem_juliaSet_quarter
  have hw : (y : ℂ) * I ∈ juliaSet (1 / 4) := by
    apply quadraticMap_mem_juliaSet_iff.mp
    change ((y : ℂ) * I) ^ 2 + 1 / 4 ∈ juliaSet (1 / 4)
    rw [mul_pow, I_sq, ← ofReal_pow, hy]
    convert hm using 1
    push_cast
    ring
  obtain ⟨v, hv⟩ := IsAlgClosed.exists_pow_nat_eq ((y : ℂ) * I - 1 / 4) (n := 2) two_pos
  have hir := congrArg im hv
  have hrr := congrArg re hv
  norm_num [sq] at hir hrr
  have hl : 1 / 4 < v.re ^ 2 := by
    by_contra! he
    have hle : v.im ^ 2 ≤ 1 / 2 := by nlinarith
    have he' : (2 * v.re * v.im) ^ 2 = 3 / 4 := by
      rw [show 2 * v.re * v.im = y by linarith]
      exact hy
    nlinarith [mul_le_mul he hle (sq_nonneg _) (by norm_num)]
  have he : v ^ 2 + 1 / 4 = y * I := by rw [hv, sub_add_cancel]
  rcases le_or_gt 0 v.re with hr | hr
  · refine ⟨v, quadraticMap_mem_juliaSet_iff.mp ?_, by nlinarith⟩
    change v ^ 2 + 1 / 4 ∈ juliaSet (1 / 4)
    rwa [he]
  · refine ⟨-v, quadraticMap_mem_juliaSet_iff.mp ?_, by rw [neg_re]; nlinarith⟩
    change (-v) ^ 2 + 1 / 4 ∈ juliaSet (1 / 4)
    rwa [neg_sq, he]

/-- Every rightward cone about the parabolic fixed point contains
points of the Julia set arbitrarily close to that point. -/
theorem exists_in_cone_juliaSet_quarter {ε D : ℝ} (hε : 0 < ε) (hd : 0 < D) :
    ∃ z ∈ juliaSet (1 / 4), dist z (1 / 2) < ε ∧ D * |z.im| < z.re - 1 / 2 := by
  let S := {u : ℂ | u + 1 / 2 ∈ juliaSet (1 / 4)}
  have hs : ∃ u ∈ S, 0 < u.re := by
    obtain ⟨z, hz, h⟩ := exists_mem_juliaSet_quarter_right
    refine ⟨z - 1 / 2, ?_, ?_⟩
    · simpa [S] using hz
    · norm_num [sub_re]
      exact h
  have hp (u : ℂ) (hu : u + u ^ 2 ∈ S) : u ∈ S := by
    apply quadraticMap_mem_juliaSet_iff.mp
    rw [show quadraticMap (1 / 4) (u + 1 / 2) = (u + u ^ 2) + 1 / 2 from
      by change (u + 1 / 2) ^ 2 + 1 / 4 = _; ring]
    exact hu
  obtain ⟨u, hu, hn, hi⟩ := exists_near_zero_in_cone_of_preimages hs hp hε hd
  refine ⟨u + 1 / 2, hu, by simpa [dist_eq_norm] using hn, ?_⟩
  simpa using hi

/-- Bounded turning already fails in the filled set at one quarter. -/
theorem not_isBoundedTurning_filledJuliaSet_quarter :
    ¬IsBoundedTurning (filledJuliaSet (1 / 4)) := by
  apply not_isBoundedTurning_of_conj_pairs (b := 1 / 2)
  · intro x hx
    have h := abs_le_realJuliaRadius (c := 1 / 4) le_rfl (x := x) (by simpa using hx)
    norm_num [realJuliaRadius] at h
    exact (le_abs_self x).trans h
  · intro D hd
    obtain ⟨z, hz, -, hl⟩ := exists_in_cone_juliaSet_quarter one_pos (zero_lt_one.trans_le hd)
    have hk : z ∈ filledJuliaSet (1 / 4) :=
      (isCompact_filledJuliaSet _).isClosed.frontier_subset hz
    exact ⟨z, hk, by simpa only [map_div₀, map_ofNat, map_one] using
      (mapsTo_conj_filledJuliaSet (1 / 4) hk), hl⟩

/-- The parabolic Julia set is a Jordan curve without bounded turning. -/
theorem not_isBoundedTurning_juliaSet_quarter :
    ¬IsBoundedTurning (juliaSet (1 / 4)) :=
  fun h ↦ not_isBoundedTurning_filledJuliaSet_quarter
    (isBoundedTurning_of_frontier (isCompact_filledJuliaSet _).isClosed h)

end TopologyByExample
