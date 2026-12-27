/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaStripCuts
public import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardTopology
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal
import Mathlib.Topology.Order.IntermediateValue

/-!
# The cut points form a copy of the rationals

The cut points of a real Julia strip correspond exactly to the
backward orbit of zero in the Chebyshev Julia set. They are
countable and their closure is the interval edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.RealJuliaStrip

variable {L : ℝ}

/-- All points whose removal disconnects the strip. -/
def cutPoints (L : ℝ) : Set (realJuliaStrip L) := {p | ¬IsPreconnected {p}ᶜ}

private theorem zero_mem : (0 : ℂ) ∈ juliaSet (-2) := by simp [juliaSet_neg_two]

/-- The cut points in the plane are the real coordinates of the
backward orbit of zero, paired with the interval parameter. -/
theorem image_cutPoints (hL : 0 < L) :
    Subtype.val '' cutPoints L = (fun z : ℂ ↦ ((-2 : ℝ), z.re)) ''
      backwardSaturation (quadraticMap (-2)) {0} := by
  apply Subset.antisymm
  · rintro _ ⟨p, hp, rfl⟩
    obtain ⟨n, hn⟩ := (not_isPreconnected_compl_iff hL p).mp hp
    have he := parameter_of_hits_zero hn
    refine ⟨p.val.2, mem_backwardSaturation.mpr ⟨n, ?_⟩, Prod.ext he.symm rfl⟩
    rw [he, Complex.ofReal_neg, Complex.ofReal_ofNat] at hn
    exact hn
  · rintro _ ⟨z, hz, rfl⟩
    have hj := backwardSaturation_singleton_subset_juliaSet zero_mem hz
    rw [juliaSet_neg_two] at hj
    let p : realJuliaStrip L := ⟨(-2, z.re), (mem_at_neg_two hL _).mpr (abs_le.mp hj.2)⟩
    refine ⟨p, (not_isPreconnected_compl_iff hL p).mpr ?_, rfl⟩
    obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hz
    refine ⟨n, ?_⟩
    change (quadraticMap ((-2 : ℝ) : ℂ))^[n] (z.re : ℂ) = 0
    rw [Complex.ofReal_neg, Complex.ofReal_ofNat, show (z.re : ℂ) = z from
      Complex.ext rfl (by simp [hj.1])]
    exact hn

/-- There are only countably many cut points. -/
theorem countable_cutPoints (hL : 0 < L) : (cutPoints L).Countable := by
  apply (mapsTo_image Subtype.val (cutPoints L)).countable_of_injOn Subtype.val_injective.injOn
  rw [image_cutPoints hL]
  exact (countable_quadratic_backwardOrbit _ _).image _

/-- The closure of the cut points is the entire interval edge. -/
theorem closure_cutPoints (hL : 0 < L) :
    closure (cutPoints L) = cylinderBase (coordinates hL) := by
  let f : ℂ → ℝ × ℝ := fun z ↦ (-2, z.re)
  have hf : Continuous f := continuous_const.prodMk Complex.continuous_re
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_cutPoints hL,
    ← closure_image_closure hf, closure_backwardSaturation_eq_juliaSet zero_mem,
    ((isCompact_juliaSet (-2)).image hf).isClosed.closure_eq]
  ext p
  rw [mem_cylinderBase]
  constructor
  · rintro ⟨w, _, hw⟩
    exact congrArg Prod.fst hw.symm
  · intro hp
    have h := p.property
    rw [show p.val = (-2, p.val.2) from Prod.ext hp rfl] at h
    refine ⟨p.val.2, ?_, Prod.ext hp.symm rfl⟩
    rw [juliaSet_neg_two]
    exact ⟨rfl, abs_le.mpr ((mem_at_neg_two hL _).mp h)⟩

/-- The cut point subspace is homeomorphic to the rationals. -/
theorem homeomorph_rat_cutPoints (hL : 0 < L) : Nonempty (cutPoints L ≃ₜ ℚ) := by
  apply nonempty_homeomorph_rat_of_preconnected_closure (countable_cutPoints hL)
  · rw [closure_cutPoints hL, isPreconnected_iff_preconnectedSpace]
    have : ContractibleSpace (cylinderBase (coordinates hL)) :=
      (isMappingCylinder hL).contractibleSpace_iff.mp (contractibleSpace hL)
    infer_instance
  · rw [closure_cutPoints hL, ← nontrivial_coe_sort]
    have : Nontrivial (Icc (-2 : ℝ) 2) := Set.nontrivial_coe_sort.mpr
      ⟨-2, by norm_num, 2, by norm_num, by norm_num⟩
    exact (baseHomeomorph hL).injective.nontrivial

end TopologyByExample.RealJuliaStrip
