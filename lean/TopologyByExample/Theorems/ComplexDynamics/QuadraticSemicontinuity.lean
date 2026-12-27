/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticProjections
public import TopologyByExample.Theorems.ComplexDynamics.MovingJuliaSets
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticJulia
import TopologyByExample.Theorems.ComplexDynamics.QuadraticBackwardOrbits
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Preperiodic points and lower semicontinuity of quadratic Julia sets

The finite solutions of prescribed return equations move continuously.
Preimages of fixed points approximate every Julia point, even at the
cusp and the power map. Open sets meeting the Julia set keep doing so
at all sufficiently near parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set TopologicalSpace Topology

namespace TopologyByExample

/-- Joint continuity of the quadratic family. -/
theorem continuous_uncurry_quadraticMap : Continuous (uncurry quadraticMap) :=
  (continuous_snd.pow 2).add continuous_fst

/-- The finite nonempty set of points mapping in `n` steps to a point
of period dividing `p`. -/
def quadraticPeriodicPreimages (n : ℕ) {p : ℕ} (hp : 0 < p) (c : ℂ) :
    NonemptyCompacts ℂ :=
  ⟨⟨periodicPreimages (quadraticMap c) n p, isCompact_periodicPreimages
    (continuous_quadraticMap c) (isCompact_filledJuliaSet c) n hp⟩,
    nonempty_periodicPreimages (exists_quadraticMap_fixed c) n p⟩

/-- The prescribed return sets are finite. -/
theorem finite_quadraticPeriodicPreimages (n : ℕ) {p : ℕ} (hp : 0 < p) (c : ℂ) :
    (quadraticPeriodicPreimages n hp c : Set ℂ).Finite :=
  finite_periodicPreimages (differentiable_quadraticMap c) (isCompact_filledJuliaSet c) n hp

/-- The prescribed return sets vary continuously in the parameter. -/
theorem continuous_quadraticPeriodicPreimages (n : ℕ) {p : ℕ} (hp : 0 < p) :
    Continuous (quadraticPeriodicPreimages n hp) :=
  continuous_periodicPreimages (n := n) hp continuous_uncurry_quadraticMap
    differentiable_quadraticMap (fun _ ↦ rfl) exists_compact_filledJuliaSet_bound

/-- Even for the power map there is a fixed point whose backward
orbit contains more than one point. -/
theorem nontrivial_backwardSaturation_fixed (c : ℂ) :
    (backwardSaturation (quadraticMap c) (ptsOfPeriod (quadraticMap c) 1)).Nontrivial := by
  obtain ⟨z, hz, h⟩ : ∃ z, IsFixedPt (quadraticMap c) z ∧ (c ≠ 0 ∨ z ≠ 0) := by
    by_cases hc : c = 0
    · subst c
      exact ⟨1, show quadraticMap 0 1 = 1 by simp [quadraticMap, MLC.f], Or.inr one_ne_zero⟩
    obtain ⟨z, hz⟩ := exists_quadraticMap_fixed c
    exact ⟨z, hz, Or.inl hc⟩
  exact (nontrivial_backwardSaturation_singleton_iff.mpr h).mono
    (backwardSaturation_mono _ (singleton_subset_iff.mpr (hz.isPeriodicPt 1)))

/-- Every Julia point is a limit of points eventually fixed by
the same quadratic. -/
theorem juliaSet_subset_closure_eventually_fixed (c : ℂ) :
    juliaSet c ⊆ closure (backwardSaturation (quadraticMap c) (ptsOfPeriod (quadraticMap c) 1)) :=
  frontier_subset_closure_backwardSaturation plane_schottky (differentiable_quadraticMap c)
    (isCompact_filledJuliaSet c).isClosed (nontrivial_backwardSaturation_fixed c)

/-- Lower semicontinuity at every parameter in the plane. -/
theorem isOpen_setOf_juliaSet_inter_nonempty {V : Set ℂ} (hv : IsOpen V) :
    IsOpen {c | (juliaSet c ∩ V).Nonempty} :=
  isOpen_setOf_frontier_boundedOrbitSet_inter_nonempty plane_schottky
    continuous_uncurry_quadraticMap differentiable_quadraticMap isCompact_filledJuliaSet
    isClosed_setOf_mem_filledJuliaSet
    (fun c ↦ ⟨1, zero_lt_one, nontrivial_backwardSaturation_fixed c⟩) hv

end TopologyByExample
