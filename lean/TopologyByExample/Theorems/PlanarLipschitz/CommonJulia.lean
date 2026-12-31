/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Common
public import TopologyByExample.Theorems.PlanarLipschitz.JuliaLocus

/-!
# Common fixed points and the quadratic connectedness locus

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {c : ℂ}

/-- For any nonempty index type the Mandelbrot set is exactly the
locus where all commuting families of nonexpansive maps of the filled
Julia set have common fixed points. -/
theorem filled_common_iff (ι : Type*) [Nonempty ι] :
    (∀ F : ι → filledJuliaSet c → filledJuliaSet c,
      (∀ i j, Function.Commute (F i) (F j)) →
      (∀ i x y, dist (F i x) (F i y) ≤ dist x y) →
      ∃ x, ∀ i, F i x = x) ↔ c ∈ mandelbrotSet := by
  constructor
  · intro h
    apply filled_isometry_iff.mp
    intro f hf
    obtain ⟨x, hx⟩ := h (fun _ ↦ f) (fun _ _ _ ↦ rfl) (fun _ y z ↦ (hf.dist_eq y z).le)
    exact ⟨x, hx (Classical.arbitrary ι)⟩
  intro h F hm hd
  exact common_fixed_nonexpansive (isCompact_filledJuliaSet c)
    (isConnected_filledJuliaSet_of_mem h) (isConnected_compl_filledJuliaSet c) hm hd

/-- The same criterion on Julia sets with no bounded complementary domain. -/
theorem julia_common_iff (ι : Type*) [Nonempty ι] (hi : interior (filledJuliaSet c) = ∅) :
    (∀ F : ι → juliaSet c → juliaSet c,
      (∀ i j, Function.Commute (F i) (F j)) →
      (∀ i x y, dist (F i x) (F i y) ≤ dist x y) →
      ∃ x, ∀ i, F i x = x) ↔ c ∈ mandelbrotSet := by
  rw [juliaSet, (isCompact_filledJuliaSet c).isClosed.frontier_eq, hi, sdiff_empty]
  exact filled_common_iff ι

end TopologyByExample.PlanarLipschitz
