/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.HolomorphicCoincidences
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticStability

/-!
# Critical centres accumulate along the whole parameter boundary

For the critical orbit after its first step use the moving targets
zero and the critical value. Hitting either target forces a return
of the critical point. This derives the boundary density of centres
from Schottky's theorem without choosing a square root in parameter
space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Topology Filter

namespace TopologyByExample

/-- A centre is a parameter for which zero has a positive return time. -/
def quadraticCentres : Set ℂ := {c | ∃ p : ℕ, 0 < p ∧ IsPeriodicPt (quadraticMap c) p 0}

/-- Each centre belongs to the interior of the parameter locus. -/
theorem quadraticCentres_subset_interior : quadraticCentres ⊆ interior mandelbrotSet := by
  rintro c ⟨p, hp, h⟩
  exact mem_interior_mandelbrotSet_of_periodic hp h

private theorem centre_of_hit {c : ℂ} {n : ℕ}
    (h : (quadraticMap c)^[n + 2] 0 = 0 ∨ (quadraticMap c)^[n + 2] 0 = c) :
    c ∈ quadraticCentres := by
  rcases h with h | h
  · exact ⟨n + 2, Nat.succ_pos _, h⟩
  rw [iterate_succ_apply'] at h
  have hx : (quadraticMap c)^[n + 1] 0 ∈ quadraticMap c ⁻¹' {c} := h
  rw [preimage_quadraticMap_self, mem_singleton_iff] at hx
  exact ⟨n + 1, Nat.succ_pos _, hx⟩

/-- Every neighbourhood of a boundary parameter contains a centre.
The moving targets are distinct since zero is an interior parameter. -/
theorem frontier_subset_closure_quadraticCentres_of_schottky (hS : MLC.Near.Schottky) :
    frontier mandelbrotSet ⊆ closure quadraticCentres := by
  let F := fun (n : ℕ) (c : ℂ) ↦ (quadraticMap c)^[n] 0
  have hK : boundedLocus (fun n c ↦ F (n + 2) c) = mandelbrotSet := boundedLocus_add F 2
  intro x hx
  have hn : x ≠ 0 := fun h ↦ hx.2 (h.symm ▸ zero_mem_interior_mandelbrotSet)
  refine mem_closure_of_frontier_boundedLocus (F := fun n c ↦ F (n + 2) c) hS
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({0}ᶜ : Set ℂ) from hn))
    (fun n ↦ (differentiable_quadraticMap_parameter 0 (n + 2)).differentiableOn)
    (a := fun _ ↦ 0) (b := id) (differentiableOn_const 0) differentiableOn_id
    (fun _ h ↦ h) (fun _ _ _ h ↦ centre_of_hit h) ?_ ?_
  · rw [hK]
    exact isCompact_mandelbrotSet.isClosed.frontier_subset hx
  · rwa [hK]

/-- In particular the Mandelbrot set is the closure of its interior. -/
theorem closure_interior_mandelbrotSet_of_schottky (hS : MLC.Near.Schottky) :
    closure (interior mandelbrotSet) = mandelbrotSet := by
  refine Subset.antisymm (closure_minimal interior_subset isCompact_mandelbrotSet.isClosed) ?_
  intro x hx
  by_cases hi : x ∈ interior mandelbrotSet
  · exact subset_closure hi
  exact closure_mono quadraticCentres_subset_interior
    (frontier_subset_closure_quadraticCentres_of_schottky hS ⟨subset_closure hx, hi⟩)

end TopologyByExample
