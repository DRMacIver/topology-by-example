/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCusp
public import TopologyByExample.Theorems.LocalExpansion
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Expansion near the parabolic Julia set

The distance multiplier for a quadratic is the norm of a sum.
Away from the two real points of minimum modulus it is greater
than one by continuity. At these two points, the one-sided
estimate gives the strict inequality for every distinct pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

/-- The exact factor by which a centred monic quadratic changes
the distance between two points is independent of the parameter. -/
theorem dist_quadraticMap (c x y : ℂ) :
    dist (quadraticMap c x) (quadraticMap c y) = dist x y * ‖x + y‖ := by
  rw [dist_eq_norm, dist_eq_norm, ← norm_mul]
  change ‖x ^ 2 + c - (y ^ 2 + c)‖ = _
  congr 1
  ring

namespace QuadraticCusp

private theorem one_lt_norm_add {x y : ℂ} (hx : x ∈ outer) (hy : y ∈ outer)
    (hx' : ‖x - 1 / 2‖ < 1 / 2) (hy' : ‖y - 1 / 2‖ < 1 / 2) (hne : x ≠ y) :
    1 < ‖x + y‖ := by
  apply lt_of_lt_of_le _ (Complex.re_le_norm (x + y))
  rw [Complex.add_re]
  rcases eq_or_lt_re hx hx' with rfl | h₁ <;>
    rcases eq_or_lt_re hy hy' with rfl | h₂
  · exact (hne rfl).elim
  · norm_num [Complex.div_re]
    linarith
  · norm_num [Complex.div_re]
    linarith
  · linarith

variable {K : Set ℂ}

/-- Every compact subset of the outer region admits a positive
scale on which the parabolic map strictly increases distances. -/
theorem exists_expandsShortDistances (hk : IsCompact K) (hs : K ⊆ outer) :
    ∃ r > 0, ExpandsShortDistances f K r := by
  have he (z : ℂ) : ‖z + z‖ = 2 * ‖z‖ := by
    rw [← two_mul, norm_mul, Complex.norm_ofNat]
  refine exists_expandsShortDistances_of_factor hk (q := fun p ↦ ‖p.1 + p.2‖)
    (continuous_fst.add continuous_snd).norm (dist_quadraticMap _) ?_ ?_
  · intro z hz
    change 1 ≤ ‖z + z‖
    rw [he]
    linarith [(hs hz).1]
  intro z hz hn
  change ‖z + z‖ = 1 at hn
  rw [he] at hn
  rcases eq_or_eq_neg_of_norm (hs hz) (by linarith) with rfl | rfl
  · refine ⟨ball (1 / 2) (1 / 2) ∩ K,
      inter_mem (mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ (by norm_num))) self_mem_nhdsWithin,
      fun x hx y hy ↦ ?_⟩
    exact one_lt_norm_add (hs hx.2) (hs hy.2)
      (by simpa only [mem_ball, dist_eq_norm] using hx.1)
      (by simpa only [mem_ball, dist_eq_norm] using hy.1)
  · refine ⟨ball (-(1 / 2)) (1 / 2) ∩ K,
      inter_mem (mem_nhdsWithin_of_mem_nhds (ball_mem_nhds _ (by norm_num))) self_mem_nhdsWithin,
      fun x hx y hy hxy ↦ ?_⟩
    have hd {w : ℂ} (hw : w ∈ ball (-(1 / 2)) (1 / 2)) : ‖-w - 1 / 2‖ < 1 / 2 := by
      rw [← dist_eq_norm, ← dist_neg_neg, neg_neg]
      exact hw
    have h := one_lt_norm_add (neg_mem (hs hx.2)) (neg_mem (hs hy.2)) (hd hx.1)
      (hd hy.1) (neg_injective.ne hxy)
    rwa [← neg_add, norm_neg] at h

end QuadraticCusp

end TopologyByExample
