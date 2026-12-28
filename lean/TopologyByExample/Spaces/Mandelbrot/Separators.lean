/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotSet
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticStability
import TopologyByExample.Theorems.ComplexDynamics.RealCentres
import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains
import MLC.Crossing
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Real boundary points separating critical periods

Every sufficiently short real interval immediately to the right of
minus two contains a pair of centres in different components of the
interior. A boundary point must lie between them. The elementary
estimate for the inverse chain gives an explicit bound on its location.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Function Filter Topology TauCeti
open scoped ComplexConjugate

namespace TopologyByExample

/-- Reflection in the real axis preserves the bounded critical orbit condition. -/
theorem conj_mem_mandelbrotSet : MapsTo conj mandelbrotSet mandelbrotSet :=
  fun _ ↦ MLC.Crossing.conj_mem_M

/-- The filled hull of the Mandelbrot set is exactly the set itself. -/
theorem filledHull_mandelbrotSet : filledHull mandelbrotSet = mandelbrotSet :=
  filledHull_eq_of_isPreconnected_compl isCompact_mandelbrotSet.isBounded
    isConnected_compl_mandelbrotSet.isPreconnected

/-- Each specified neighbourhood on the right of minus two contains
a real boundary parameter strictly to the right of that endpoint. -/
theorem exists_real_mandelbrot_boundary (k : ℕ) :
    ∃ t ∈ Ioc (-2 : ℝ) (-1), (t : ℂ) ∈ frontier mandelbrotSet ∧
      t + 2 ≤ (1 / 2 : ℝ) ^ k := by
  let I := Ioc (-2 : ℝ) (min (-1) ((1 / 2 : ℝ) ^ k - 2))
  have h : ¬Complex.ofReal '' I ⊆ interior mandelbrotSet := by
    intro hs
    obtain ⟨a, ha, hp, hg⟩ := exists_real_quadratic_centre k
    obtain ⟨b, hb, hq, hh⟩ := exists_real_quadratic_centre (k + 1)
    have ha' : a ∈ I := ⟨ha.1, le_min ha.2 (le_sub_iff_add_le.mpr hg)⟩
    have hb' : b ∈ I := ⟨hb.1, le_min hb.2 (le_sub_iff_add_le.mpr
      (hh.trans (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega))))⟩
    have hc : IsPreconnected (Complex.ofReal '' I) :=
      isPreconnected_Ioc.image _ Complex.continuous_ofReal.continuousOn
    have he := minimalPeriod_eq_of_same_component
      (a := (a : ℂ)) (b := (b : ℂ)) (by rw [hp]; omega) (by rw [hq]; omega)
      (hc.subset_connectedComponentIn ⟨a, ha', rfl⟩ hs ⟨b, hb', rfl⟩)
    rw [hp, hq] at he
    omega
  obtain ⟨_, ⟨t, ht, rfl⟩, hn⟩ := not_subset.mp h
  have hu := (le_min_iff.mp ht.2).1
  have hm := ofReal_mem_mandelbrotSet_iff.mpr ⟨ht.1.le, hu.trans (by norm_num)⟩
  exact ⟨t, ⟨ht.1, hu⟩, (mem_frontier_iff_notMem_interior hm).mpr hn,
    le_sub_iff_add_le.mp (le_min_iff.mp ht.2).2⟩

/-- The left endpoint of the real trace is approached by other real
boundary points from the right. -/
theorem exists_tendsto_real_mandelbrot_boundary :
    ∃ t : ℕ → ℝ, (∀ k, t k ∈ Ioc (-2 : ℝ) (-1)) ∧
      (∀ k, (t k : ℂ) ∈ frontier mandelbrotSet) ∧ Tendsto t atTop (𝓝 (-2)) := by
  choose t ht hf hb using exists_real_mandelbrot_boundary
  refine ⟨t, ht, hf, tendsto_iff_dist_tendsto_zero.mpr ?_⟩
  refine squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ ?_)
    (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num))
  rw [Real.dist_eq, sub_neg_eq_add, abs_of_nonneg (by linarith [(ht k).1])]
  exact hb k

end TopologyByExample
