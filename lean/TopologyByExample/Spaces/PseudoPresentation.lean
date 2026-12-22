/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableExtension.Algebra
public import TopologyByExample.Spaces.LeafBundle001
import TopologyByExample.Spaces.Presentation.Results

/-!
# A strongly connected extension of the five-sheeted presentation

The presentation complex has torsion in its fundamental group despite
vanishing positive homology. Both facts survive the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PseudoPresentation

/-- A fixed point of the original complex. -/
def base : Presentation.Five.Space := Classical.choice FivePresentation.nonempty

/-- The strongly connected extension at the chosen point. -/
abbrev Points := SeparableExtension.Point base false

instance : Nonempty Points := ⟨.old base⟩

/-- The new points are isolated. -/
theorem isolated : HasIsolatedPoint Points :=
  ⟨⟨.extra 0, SeparableExtension.open_extra 0⟩⟩

/-- Continuous real functions are constant. -/
theorem strong : StronglyConnectedSpace Points :=
  SeparableExtension.strong base

/-- The extension is path connected and has zero positive integral homology. -/
theorem acyclic : AcyclicSpace Points :=
  SeparableExtension.acyclic base Presentation.Five.acyclic

/-- The nonidentity element of finite order survives. -/
theorem torsion : ¬TorsionFreeFundamentalGroupSpace Points :=
  fun h ↦ FivePresentation.not_torsionFree (SeparableExtension.torsionFree base h)

end TopologyByExample.PseudoPresentation
