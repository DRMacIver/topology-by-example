/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaCuts
import TopologyByExample.Theorems.ComplexDynamics.RealInterior
import TopologyByExample.Theorems.AttractingOrbits

/-!
# Interleaved real preimages and interior components

Take positive inverse images of the critical point. Consecutive
points of this sequence are separated by the pullbacks of the
smaller fixed point. The conclusion applies whenever zero is an
interior point, even without local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {c : ℝ}

/-- The pullbacks of zero and the smaller fixed point interleave. -/
theorem realJuliaPreimage_lt_iterate_zero (hc : c < -3 / 4) (n : ℕ) :
    (positiveQuadraticInverse c)^[n] 0 ∈
      Ioo (realJuliaPreimage c n) (realJuliaPreimage c (n + 1)) := by
  have hq : c ≤ 1 / 4 := by linarith
  induction n with
  | zero =>
    have hβ := strictAntiOn_realJuliaRadius hq
      (show -3 / 4 ∈ Iic (1 / 4 : ℝ) from by norm_num) hc
    rw [realJuliaRadius_neg_three_quarters] at hβ
    have ha : 1 - realJuliaRadius c < 0 := by linarith
    have he : 1 - realJuliaRadius c - c = (1 - realJuliaRadius c) ^ 2 := by
      linarith only [realJuliaRadius_fixed hq]
    refine ⟨ha, Real.sqrt_pos.mpr ?_⟩
    rw [he]
    exact sq_pos_of_neg ha
  | succ n ih =>
    have h := strictMonoOn_positiveQuadraticInverse c
    have hl (n : ℕ) : realJuliaPreimage c n ∈ Ici c :=
      (le_inner_fixed hq).trans ((realJuliaPreimage_strictMono_tendsto hc).2.1 n).1
    have hm : (positiveQuadraticInverse c)^[n] 0 ∈ Ici c :=
      le_trans (hl n) ih.1.le
    rw [iterate_succ_apply']
    unfold realJuliaPreimage
    rw [iterate_succ_apply', iterate_succ_apply' _ (n + 1)]
    exact ⟨h (hl _) hm ih.1, h hm (hl _) ih.2⟩

/-- The inverse images of the critical point stay in the interior. -/
theorem iterate_zero_mem_interior (hc : c < -3 / 4)
    (h0 : 0 ∈ interior (filledJuliaSet c)) (n : ℕ) :
    ((positiveQuadraticInverse c)^[n] 0 : ℝ) ∈ Complex.ofReal ⁻¹' interior (filledJuliaSet c) := by
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    have hl := (le_inner_fixed (by linarith : c ≤ 1 / 4)).trans
      ((realJuliaPreimage_strictMono_tendsto hc).2.1 n).1
    have hm := hl.trans (realJuliaPreimage_lt_iterate_zero hc n).1.le
    rw [mem_preimage, iterate_succ_apply', filledJuliaSet,
      ← map_mem_interior_boundedOrbitSet_iff (continuous_quadraticMap c)
        (isOpenMap_quadraticMap c), quadraticMap_positiveInverse hm]
    exact ih

/-- Every real quadratic past the first bifurcation with an interior
critical point has infinitely many interior components. -/
theorem infinite_connectedComponents_interior_filledJuliaSet_ofReal (hc : c < -3 / 4)
    (h0 : 0 ∈ interior (filledJuliaSet c)) :
    Infinite (ConnectedComponents (interior (filledJuliaSet c))) := by
  refine infinite_connectedComponents_interior_of_real (filledHull_filledJuliaSet c).subset
    (mapsTo_conj_filledJuliaSet_ofReal c) (x := fun n ↦ (positiveQuadraticInverse c)^[n] 0)
    (iterate_zero_mem_interior hc h0) ?_
  intro i j hij
  exact ⟨realJuliaPreimage c (i + 1), ⟨(realJuliaPreimage_lt_iterate_zero hc i).2.le,
    ((realJuliaPreimage_strictMono_tendsto hc).1.monotone hij).trans
      (realJuliaPreimage_lt_iterate_zero hc j).1.le⟩, (realJuliaPreimage_mem hc (i + 1)).2.2⟩

end TopologyByExample
