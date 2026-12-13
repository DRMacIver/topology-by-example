/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-!
# TBE-OP-5567: the compact T₁ grid space has finitely many homeomorphism orbits

We prove `FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasFinitelyManyOrbits`:
there are exactly the orbits `{apex}`, `{infinity}` and the grid. Exchanging two grid points moves
only finitely many points of the half grid out of it, so it is a homeomorphism, and every grid point
lies in the orbit of `cell 0 0`. Hence every point lies in the orbit of one of the three points
`apex`, `infinity`, `cell 0 0`.

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5567

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5567 holds: every point lies in the homeomorphism orbit of `apex`, `infinity` or
`cell 0 0`. -/
theorem proved :
    FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasFinitelyManyOrbits := by
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.2
    ⟨{apex, infinity, cell 0 0}, by simp, fun y ↦ ?_⟩
  cases y with
  | apex => exact ⟨apex, by simp, Homeomorph.refl _, rfl⟩
  | infinity => exact ⟨infinity, by simp, Homeomorph.refl _, rfl⟩
  | cell i j =>
    exact ⟨cell 0 0, by simp, swapHomeo (cell 0 0) (cell i j) ⟨0, 0, rfl⟩ ⟨i, j, rfl⟩,
      swapHomeo_apply_left _ _ _ _⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5567
