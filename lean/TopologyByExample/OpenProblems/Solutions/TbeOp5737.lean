/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
import all TopologyByExample.Spaces.RSWPol

/-!
# TBE-OP-5737: the Rubin–Schori–Walsh space does not have open homeomorphism orbits

We disprove `FrontierMined.PartialMatchRswSpaceHasOpenOrbits`. In `RSWSpace`, the isolated seed
points `rswIso j` form a dense subset, whereas `rswZero` is not isolated. Every point in the
autohomeomorphism orbit of `rswZero` is also non-isolated, so this orbit is disjoint from the
dense set `range rswIso` and therefore cannot be open.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5737

open TopologyByExample TopologyByExample.OpenProblems Set

/-- TBE-OP-5737 fails: the orbit of the non-isolated point `rswZero` in `RSWSpace` is not open,
since the isolated seed points are dense. -/
theorem disproved : ¬FrontierMined.PartialMatchRswSpaceHasOpenOrbits := by
  intro hOpen
  have hOrbOpen : IsOpen {y : RSWSpace | ∃ h : RSWSpace ≃ₜ RSWSpace, h rswZero = y} :=
    hOpen.out rswZero
  obtain ⟨y, ⟨h, hhy⟩, j, rfl⟩ :=
    dense_range_rswIso.inter_open_nonempty _ hOrbOpen ⟨rswZero, Homeomorph.refl _, rfl⟩
  have hZeroOpen : IsOpen ({rswZero} : Set RSWSpace) := by
    have heq : ({rswZero} : Set RSWSpace) = h ⁻¹' {rswIso j} := by
      ext z
      simp [← hhy]
    rw [heq]
    exact (isOpen_singleton_rswIso j).preimage h.continuous
  exact not_isOpen_singleton_rswZero hZeroOpen

end TopologyByExample.OpenProblems.Solutions.TbeOp5737
