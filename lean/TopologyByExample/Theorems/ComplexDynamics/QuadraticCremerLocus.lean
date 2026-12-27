/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticNeutral
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ExpandingMultipliers
import TopologyByExample.Theorems.ComplexDynamics.QuadraticPostcritical
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia

/-!
# Connected, non-locally connected quadratic Julia sets

An escaping critical point forces expansion, so a Cremer parameter
belongs to the connectedness locus. Both the Julia set and the filled
Julia set of that parameter are connected but fail local connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set

namespace TopologyByExample

variable {c z : ℂ} {p : ℕ}

/-- For an expanding quadratic, every periodic Julia point is repelling. -/
theorem IsExpandingQuadratic.one_lt_norm_deriv_of_periodic (hc : IsExpandingQuadratic c)
    (hp : 0 < p) (hz : IsPeriodicPt (quadraticMap c) p z) (hj : z ∈ juliaSet c) :
    1 < ‖deriv ((quadraticMap c)^[p]) z‖ := by
  obtain ⟨n, -, hd⟩ := hc
  exact one_lt_norm_deriv_of_expanding_iterate (differentiable_quadraticMap c)
    (fun _ h ↦ quadraticMap_mem_juliaSet_iff.mpr h) hd hp hj hz

/-- Cremer cycles obstruct expansion on the Julia set. -/
theorem not_isExpandingQuadratic_of_cremer (hc : c ∈ quadraticCremerSet) :
    ¬ IsExpandingQuadratic c := by
  obtain ⟨p, hp, z, hj, hz, hn, -⟩ := hc
  exact fun h ↦ hn.not_gt (h.one_lt_norm_deriv_of_periodic hp hz hj)

/-- All Cremer parameters belong to the connectedness locus. -/
theorem quadraticCremerSet_subset_mandelbrotSet : quadraticCremerSet ⊆ mandelbrotSet := by
  intro c hc
  by_contra he
  exact not_isExpandingQuadratic_of_cremer hc (isExpandingQuadratic_of_notMem he)

/-- The Julia set of a Cremer quadratic is connected. -/
theorem isConnected_juliaSet_of_cremer (hc : c ∈ quadraticCremerSet) :
    IsConnected (juliaSet c) :=
  isConnected_juliaSet_of_mem (quadraticCremerSet_subset_mandelbrotSet hc)

/-- The filled Julia set of a Cremer quadratic is connected. -/
theorem isConnected_filledJuliaSet_of_cremer (hc : c ∈ quadraticCremerSet) :
    IsConnected (filledJuliaSet c) :=
  isConnected_juliaSet_iff_filledJuliaSet.mp (isConnected_juliaSet_of_cremer hc)

end TopologyByExample
