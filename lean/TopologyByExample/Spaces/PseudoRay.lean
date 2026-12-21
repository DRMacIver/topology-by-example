/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Algebra
public import TopologyByExample.Spaces.AttachedRay.Higman

/-!
# A strongly connected extension of the Higman ray

The extension is acyclic, has a fundamental group requiring infinitely
many generators, and admits only constant continuous real functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PseudoRay

open AttachedRay

/-- Choose the attachment point of the complex at zero. -/
def base : ray higman := includeAt (vertex higman) 0 (vertex higman)

/-- The coarser extension of the Higman ray. -/
abbrev Points := SeparableExtension.Point base false

instance : Nonempty Points := ⟨.old base⟩

/-- The new points are isolated. -/
theorem isolated : HasIsolatedPoint Points :=
  ⟨⟨.extra 0, SeparableExtension.open_extra 0⟩⟩

/-- Every continuous real function on the extension is constant. -/
theorem strong : StronglyConnectedSpace Points :=
  SeparableExtension.strong base

/-- The positive integral homology groups vanish. -/
theorem acyclic : AcyclicSpace Points :=
  SeparableExtension.acyclic base higman_acyclic

/-- Some fundamental group requires infinitely many generators. -/
theorem infinite : ¬FinitelyGeneratedFundamentalGroupSpace Points :=
  fun h ↦ higman_not_finitelyGenerated (SeparableExtension.fgFundamental base h)

end TopologyByExample.PseudoRay
