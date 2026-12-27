/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedInteriorCriterion
public import TopologyByExample.Spaces.Mandelbrot.MarkedCantor
public import TopologyByExample.Theorems.ComplexDynamics.MarkedRealInterval
import TopologyByExample.Theorems.ComplexDynamics.QuadraticStability
import TopologyByExample.Theorems.ComplexDynamics.RealCentres
import TopologyByExample.Theorems.TotallyDisconnectedInterior

/-!
# The Cantor threshold for real marked points

Real centres approach minus two from the right, so any nondegenerate
real interval starting at minus two meets the Mandelbrot interior.
This turns the real interval calculation into an exact classification
of the real marks that produce Cantor spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

variable {x : ℝ} {z : ℂ}

/-- Real superattracting parameters in the marked set approach minus two. -/
theorem exists_marked_real_centre (hx : |x| < 2) {ε : ℝ} (hε : 0 < ε) :
    ∃ c ∈ Ioo (-2 : ℝ) (-2 + ε), (c : ℂ) ∈ markedMandelbrotSet x ∧
      0 < minimalPeriod (quadraticMap c) 0 := by
  have ht := neg_two_lt_realMarkEndpoint_iff.mpr hx
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one (lt_min hε (sub_pos.mpr ht))
    (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨c, hc, he, hd⟩ := exists_real_quadratic_centre k
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp (hd.trans_lt hk)
  have h : c ∈ Icc (-2) (realMarkEndpoint x) := ⟨hc.1.le, by linarith⟩
  rw [← preimage_markedMandelbrotSet_inter_Ici] at h
  exact ⟨c, ⟨hc.1, by linarith⟩, h.1, he.symm ▸ Nat.succ_pos _⟩

/-- The interior of every small real mark accumulates at minus two. -/
theorem neg_two_mem_closure_interior_markedMandelbrotSet (hx : |x| < 2) :
    (-2 : ℂ) ∈ closure (interior (markedMandelbrotSet x)) := by
  rw [← closure_closure]
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨c, hc, hm, hp⟩ := exists_marked_real_centre hx hε
  have hi := mem_interior_mandelbrotSet_of_periodic hp
    (isPeriodicPt_minimalPeriod (quadraticMap c) 0)
  refine ⟨c, mem_closure_interior_quadraticSectionLocus (differentiable_const (x : ℂ)) hm hi, ?_⟩
  rw [dist_comm, dist_eq_norm, sub_neg_eq_add, ← Complex.ofReal_ofNat,
    ← Complex.ofReal_add, Complex.norm_real, Real.norm_of_nonneg (by linarith [hc.1])]
  linarith [hc.2]

/-- Marks on or outside the circle of radius two have totally disconnected loci. -/
theorem isTotallyDisconnected_markedMandelbrotSet (hz : 2 ≤ ‖z‖) :
    IsTotallyDisconnected (markedMandelbrotSet z) := by
  obtain ⟨e⟩ := homeomorph_cantor_markedMandelbrotSet hz
  exact totallyDisconnectedSpace_subtype_iff.mp e.symm.totallyDisconnectedSpace

/-- The real marks giving interior form the open interval from minus two to two. -/
theorem nonempty_interior_markedMandelbrotSet_ofReal_iff :
    (interior (markedMandelbrotSet x)).Nonempty ↔ |x| < 2 := by
  refine ⟨fun h ↦ lt_of_not_ge fun hn ↦ ?_, fun hx ↦ closure_nonempty_iff.mp
    ⟨_, neg_two_mem_closure_interior_markedMandelbrotSet hx⟩⟩
  apply h.ne_empty
  apply interior_eq_empty_of_isTotallyDisconnected
  apply isTotallyDisconnected_markedMandelbrotSet
  rwa [Complex.norm_real, Real.norm_eq_abs]

/-- A real mark gives the Cantor topology exactly at and beyond modulus two. -/
theorem homeomorph_cantor_markedMandelbrotSet_ofReal_iff :
    Nonempty (markedMandelbrotSet x ≃ₜ (ℕ → Bool)) ↔ 2 ≤ |x| := by
  refine ⟨?_, fun h ↦ homeomorph_cantor_markedMandelbrotSet (by simpa using h)⟩
  rintro ⟨e⟩
  by_contra! hn
  apply (nonempty_interior_markedMandelbrotSet_ofReal_iff.mpr hn).ne_empty
  apply interior_eq_empty_of_isTotallyDisconnected
  exact totallyDisconnectedSpace_subtype_iff.mp e.symm.totallyDisconnectedSpace

end TopologyByExample
