/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaBackwardDensity
public import TopologyByExample.Theorems.CountablePerfectClosure
import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
import TopologyByExample.Theorems.ComplexDynamics.QuadraticMisiurewicz
import TopologyByExample.Theorems.SmallBackwardOrbits
import TopologyByExample.Theorems.SparseTwin007

/-!
# The topology of a Julia backward orbit

Every Julia set is perfect, even for escaping parameters. The
backward orbit of any of its points is countable with this perfect
closure, so its relative topology is that of the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

/-- No quadratic Julia set has isolated points. -/
theorem perfect_juliaSet (c : ℂ) : Perfect (juliaSet c) := by
  refine ⟨(isCompact_juliaSet c).isClosed, ?_⟩
  by_cases hc : c ∈ mandelbrotSet
  · exact (isConnected_juliaSet_of_mem hc).isPreconnected.preperfect_of_nontrivial
      (nontrivial_juliaSet c)
  obtain ⟨e⟩ := homeomorph_cantor_of_notMem hc
  have : PerfectSpace (ℕ → Bool) := perfectSpace_pi_of_infinite
  have he := preperfect_range_of_injective (continuous_subtypeVal.comp e.symm.continuous)
    (Subtype.val_injective.comp e.symm.injective)
  rwa [e.symm.surjective.range_comp, Subtype.range_val] at he

/-- Each backward orbit is countable, whether or not the point
lies on the Julia set. -/
theorem countable_quadratic_backwardOrbit (c y : ℂ) :
    (backwardSaturation (quadraticMap c) {y}).Countable :=
  countable_backwardSaturation_of_finite (fun _ ↦ finite_preimage_quadraticMap c)
    (finite_singleton y)

/-- A quadratic Julia backward orbit is a copy of the rationals. -/
theorem homeomorph_rat_backwardSaturation {c y : ℂ} (hy : y ∈ juliaSet c) :
    Nonempty (backwardSaturation (quadraticMap c) {y} ≃ₜ ℚ) :=
  nonempty_homeomorph_rat_of_perfect_closure
    ⟨y, subset_backwardSaturation _ _ rfl⟩ (countable_quadratic_backwardOrbit c y)
    (by rw [closure_backwardSaturation_eq_juliaSet hy]; exact perfect_juliaSet c)

end TopologyByExample
