/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BeadVanish
import TopologyByExample.Theorems.CWCompact1D

/-!
# Separation in a chain of beads and asphericity of its blocks

Each link is isolated. The open blocks distinguish points on different
copies, and the retractions to the individual copies distinguish their
points when the original space is T₀. Each block has the homotopy type
of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.BeadChain

variable {X : Type*} (p : X) [TopologicalSpace X]

/-- A chain of copies of a T₀ space is T₀. -/
theorem t0 [T0Space X] : T0Space (BeadChain p) := by
  have ho (i : ℤ) : IsOpen ({link i} : Set (BeadChain p)) := by
    constructor
    · intro j
      simp [Set.preimage]
    · simp
  constructor
  rintro (i | ⟨i, x⟩) y h
  · exact ((h.mem_open_iff (ho i)).mp rfl : y = link i).symm
  cases y with
  | link j => exact (h.mem_open_iff (ho j)).mpr rfl
  | bead j y =>
    have hj : j = i := (bead_mem_block p j i y).mp
      ((h.mem_open_iff (open_block p i)).mp ((bead_mem_block p i i x).mpr rfl))
    subst j
    have he := inseparable_iff_eq.mp (h.map (retract p i).continuous)
    change project p i (bead i x) = project p i (bead i y) at he
    rw [project_self, project_self] at he
    exact congrArg (bead i) he

/-- Path connectedness and asphericity pass to each individual block. -/
theorem aspherical_block [PathConnectedSpace X] [AsphericalSpace X] (i : ℤ) :
    PathConnectedSpace (block p i) ∧ AsphericalSpace (block p i) :=
  ⟨pathConnectedSpace_of_homotopyEquiv (blockEquiv p i),
    (CWComplexes.asphericalSpace_iff_of_homotopyEquiv (blockEquiv p i)).mpr inferInstance⟩

end TopologyByExample.BeadChain
