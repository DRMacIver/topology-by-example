/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticShrinking
public import TopologyByExample.Theorems.BoundedOrbits
import TopologyByExample.Theorems.InverseSensitivity
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import TauCetiPlane.Analysis.Complex.Conformal.NormalFamilies

/-!
# Empty interior for strictly preperiodic critical points

A bounded set of bounded orbits has equicontinuous iterates in its
interior. Shrinking of connected inverse images rules out such an
interior for the filled Julia set of a Misiurewicz parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TauCeti Bornology

namespace TopologyByExample

/-- Uniform shrinking on the bounded-orbit set precludes any bounded
domain of bounded orbits. -/
theorem interior_boundedOrbitSet_eq_empty_of_shrinking {f : ℂ → ℂ}
    (hd : Differentiable ℂ f) (hb : IsBounded (boundedOrbitSet f)) {r : ℝ} (hr : 0 < r)
    (h : ShrinkingPreimagesOn f (boundedOrbitSet f) r) :
    interior (boundedOrbitSet f) = ∅ := by
  obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.mp hb
  have hl : IsLocallyBoundedOn (fun n : ℕ ↦ f^[n]) (interior (boundedOrbitSet f)) :=
    isLocallyBoundedOn_of_forall_norm_le (C := R) fun n _ hz ↦
      hR _ ((iterate_mem_boundedOrbitSet_iff _).mpr (interior_subset hz))
  apply h.interior_eq_empty_of_equicontinuousOn hr Subset.rfl
    (fun _ hx ↦ map_mem_boundedOrbitSet_iff.mpr hx)
  exact hl.equicontinuousOn isOpen_interior fun n ↦ (hd.iterate n).differentiableOn

variable {c : ℂ}

/-- Strict preperiodicity forces the filled Julia set to have empty interior. -/
theorem interior_filledJuliaSet_eq_empty_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet) :
    interior (filledJuliaSet c) = ∅ := by
  obtain ⟨r, hr, h⟩ := exists_shrinkingPreimagesOn_of_misiurewicz hc (isCompact_filledJuliaSet c)
  exact interior_boundedOrbitSet_eq_empty_of_shrinking (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isBounded hr h

/-- Every bounded orbit lies on the Julia set in the strictly preperiodic case. -/
theorem juliaSet_eq_filledJuliaSet_of_misiurewicz (hc : c ∈ quadraticMisiurewiczSet) :
    juliaSet c = filledJuliaSet c := by
  rw [juliaSet, frontier, (isCompact_filledJuliaSet c).isClosed.closure_eq,
    interior_filledJuliaSet_eq_empty_of_misiurewicz hc, sdiff_empty]

end TopologyByExample
