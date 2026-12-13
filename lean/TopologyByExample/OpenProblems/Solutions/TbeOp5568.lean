/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-!
# TBE-OP-5568: the compact T₁ grid space has the homeomorphism fixed-point property

We prove
`FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty`:
every homeomorphism fixes `infinity`, the only point all of whose neighbourhoods are cofinite
(`apex` has the open neighbourhood `{apex} ∪ ℕ × ℕ` with infinite complement, and grid points are
isolated).

The space is the grid `ℕ × ℤ` of isolated points with two added points: `apex`, whose
neighbourhoods contain all but finitely many points of the half grid `ℕ × ℕ`, and `infinity`, whose
neighbourhoods are cofinite. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5568

open TopologyByExample TopologyByExample.OpenProblems Set
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace
open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace.Point
open TopologyByExample.OpenProblems.Solutions.Sweep29ACompactT1

/-- TBE-OP-5568 holds: every homeomorphism fixes `infinity`. -/
theorem proved :
    FrontierMined.PartialMatchCompactT1NonCompactOpenHomeoSpaceHasHomeomorphismFixedPointProperty :=
  ⟨fun h ↦ ⟨infinity, homeomorph_infinity h⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5568
