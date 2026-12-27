/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticMovingTargets
public import TopologyByExample.Theorems.ComplexDynamics.MisiurewiczAccumulation
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCoincidences
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements

/-!
# Critical orbits can be made to visit a prescribed neighbourhood

At a boundary parameter other than the cusp where the critical
orbit does not land at a fixed point, any neighbourhood of a Julia
point is visited by the critical orbit of nearby parameters on
the boundary, even ones whose critical orbit lands at a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Filter Topology

namespace TopologyByExample

variable {c x : ℂ} {W : Set ℂ}

/-- One can prescribe both a visit near a Julia point and eventual
landing at a fixed point while approximating a boundary parameter. -/
theorem mem_closure_quadraticFixedLanding_of_mem_juliaSet (hc : c ∈ frontier mandelbrotSet)
    (hq : c ≠ 1 / 4) (hn : c ∉ quadraticFixedLanding)
    (hx : x ∈ juliaSet c) (hw : W ∈ 𝓝 x) :
    c ∈ closure {b ∈ quadraticFixedLanding | ∃ n : ℕ, (quadraticMap b)^[n] 0 ∈ W} := by
  have h₀ : c ≠ 0 := fun he ↦ hc.2 (he.symm ▸ zero_mem_interior_mandelbrotSet)
  obtain ⟨U, hu, g, hg, h⟩ := exists_quadratic_fixed_targets_near h₀ hq hn hx hw
  refine mem_closure_of_frontier_boundedLocus (F := fun n : ℕ ↦ fun b ↦ (quadraticMap b)^[n] 0)
    plane_schottky hu (fun n ↦ (differentiable_quadraticMap_parameter 0 n).differentiableOn)
    hg hg.neg (fun b hb ↦ (h b hb).1) ?_
    (isCompact_mandelbrotSet.isClosed.frontier_subset hc) hc
  intro b hb i hi
  obtain ⟨hf, hW⟩ := (h b hb).2 i hi
  exact ⟨hf, i + 1, hW⟩

/-- The approximation can be carried out in the relative topology
of the boundary. -/
theorem MandelbrotBoundary.mem_closure_visit {b : MandelbrotBoundary}
    (hq : b.val ≠ 1 / 4) (hn : b.val ∉ quadraticFixedLanding)
    (hx : x ∈ juliaSet b) (hw : W ∈ 𝓝 x) :
    b ∈ closure {a : MandelbrotBoundary | ∃ n : ℕ, (quadraticMap a)^[n] 0 ∈ W} := by
  apply closure_subtype.mpr
  apply closure_mono _ (mem_closure_quadraticFixedLanding_of_mem_juliaSet b.property hq hn hx hw)
  rintro c ⟨hc, hh⟩
  exact ⟨⟨c, quadraticMisiurewiczSet_subset_frontier
    (quadraticFixedLanding_subset_misiurewicz hc)⟩, hh, rfl⟩

end TopologyByExample
