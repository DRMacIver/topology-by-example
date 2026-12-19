/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.MarkedContinuum

/-!
# A rigid Polish continuum with only constant paths

Each marked point of the tree of pseudo-arcs has a different finite number of
components in its complement. Every unmarked point has a connected complement.
Consequently every homeomorphism fixes the dense set of marks pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
Codex extracted the rigidity argument under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree.Schedule

open RigidPseudoArcTree

/-- The pseudo-arc marking used by the triangular schedule. -/
def marking : Marking PseudoArcConstruction.Space :=
  ⟨base, marks, injective_marks, denseRange_marks, marks_ne_base, pseudoArc_preconnected_puncture⟩

/-- A marked point is distinguished by the number of components in its complement. -/
theorem mark_component_count (i k : ℕ) :
    punctureComponentCount (markPoint i k) = 1 + (Nat.pair i k + 1) :=
  marking.mark_count i k

/-- Every point outside the set of marks has exactly one puncture component. -/
theorem unmarked_component_count {c : Space} (h : ∀ i k, markPoint i k ≠ c) :
    punctureComponentCount c = 1 :=
  marking.unmarked_component_count h

/-- Every homeomorphism fixes the dense set of marks pointwise. -/
theorem rigid : RigidSpace Space := marking.rigid

end TopologyByExample.RigidPseudoArcTree.Schedule

end
