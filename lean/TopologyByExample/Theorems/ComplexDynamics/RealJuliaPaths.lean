/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.RealJuliaCoding
public import Mathlib.Topology.Connected.PathConnected
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
import Mathlib.Analysis.Convex.PathConnected

/-!
# Reaching the interval along a fixed sign code

Moving a real parameter up to minus two while holding the
sign code fixed brings each Julia point to the interval. In
particular the graph over any closed segment of this ray ending
at minus two is path connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {R : Set (ℂ × ℂ)} {z : ℂ} {b : ℝ}

/-- The Julia set at minus two is path connected. -/
theorem isPathConnected_juliaSet_neg_two : IsPathConnected (juliaSet (-2)) := by
  have he : juliaSet (-2) = (Complex.ofReal '' Icc (-2) 2) := by
    rw [juliaSet_neg_two]
    ext w
    constructor
    · rintro ⟨hi, hr⟩
      exact ⟨w.re, abs_le.mp hr, Complex.ext rfl (by simp [hi])⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨rfl, abs_le.mpr hx⟩
  rw [he]
  exact ((convex_Icc _ _).isPathConnected (nonempty_Icc.mpr (by norm_num))).image
    Complex.continuous_ofReal

/-- Join any point in the interval fibre to its centre. -/
theorem joinedIn_juliaSet_neg_two (h : ∀ w ∈ juliaSet (-2), (-2, w) ∈ R)
    (hz : z ∈ juliaSet (-2)) : JoinedIn R (-2, 0) (-2, z) := by
  have hz₀ : (0 : ℂ) ∈ juliaSet (-2) := by simp [juliaSet_neg_two]
  have hj := isPathConnected_juliaSet_neg_two.joinedIn 0 hz₀ z hz
  exact (hj.map (f := fun w ↦ (-2, w)) (continuous_const.prodMk continuous_id).continuousOn).mono
    (image_subset_iff.mpr h)

/-- Reach the interval from any real parameter to its left by
keeping a sign code fixed. The whole path stays over the segment. -/
theorem joinedIn_juliaGraph_of_le_neg_two (hb : b ≤ -2)
    (h : ∀ a ∈ Icc b (-2), ∀ w ∈ juliaSet a, ((a : ℂ), w) ∈ R)
    (hz : z ∈ juliaSet b) : JoinedIn R (-2, 0) (b, z) := by
  obtain ⟨s, hs⟩ := (show z ∈ range (realJuliaPoint ⟨b, hb⟩) by
    rw [range_realJuliaPoint]; exact hz)
  let i : Icc b (-2) → Iic (-2 : ℝ) := fun t ↦ ⟨t.val, t.property.2⟩
  let f : Icc b (-2) → ℂ × ℂ := fun t ↦ (t.val, realJuliaPoint (i t) s)
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  have hf : Continuous f := (Complex.continuous_ofReal.comp continuous_subtypeVal).prodMk
    (continuous_realJuliaPoint.comp (hi.prodMk continuous_const))
  have hr : range f ⊆ R := range_subset_iff.mpr fun t ↦
    h t.val t.property _ (realJuliaPoint_mem_juliaSet (i t) s)
  let t : Icc b (-2) := ⟨-2, right_mem_Icc.mpr hb⟩
  let y := realJuliaPoint (i t) s
  have hy : y ∈ juliaSet (-2) := by
    simpa only [i, y, t, Complex.ofReal_neg, Complex.ofReal_ofNat] using
      realJuliaPoint_mem_juliaSet (i t) s
  have h₀ : ∀ w ∈ juliaSet (-2), (-2, w) ∈ R := by
    simpa only [Complex.ofReal_neg, Complex.ofReal_ofNat] using h (-2) (right_mem_Icc.mpr hb)
  have : PathConnectedSpace (Icc b (-2)) := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc _ _).isPathConnected (nonempty_Icc.mpr hb))
  refine (joinedIn_juliaSet_neg_two h₀ hy).trans
    (((isPathConnected_range hf).joinedIn _ ⟨t, ?_⟩ _ ⟨⟨b, left_mem_Icc.mpr hb⟩, ?_⟩).mono hr)
  · exact Prod.ext (by simp [t, f]) rfl
  · exact Prod.ext rfl hs

end TopologyByExample
