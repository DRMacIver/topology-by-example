/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Dimension

/-!
# Knaster's small-retraction problem for dendroids

Start from a fine finite closed cover of order two with covering interiors.
The components form a compact tree graph. A finite graph retraction respecting
the member of the cover regroups these components into sets with compatible
connected cores. A finite hull inside the dendroid and a constrained extension
onto the hull give a retraction with small fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

/-- Every metric dendroid admits an ε-retraction onto a finite subtree
for every positive ε. -/
theorem knaster : KnasterDendroidEpsilonRetractionOntoSubtree := by
  intro X _ hX ε hε
  let : CompactSpace X := hX.1.1.2.1
  obtain ⟨ι, hι, F, hF, hc, hm, ho⟩ := fine_orderTwo hX (show 0 < ε / 4 by positivity)
  have hcov (x : X) : ∃ i, x ∈ F i := by
    obtain ⟨i, hi⟩ := hc x
    exact ⟨i, interior_subset hi⟩
  obtain ⟨κ, hκ, P, D, h⟩ :=
    cores_of_components F hF hcov hm (tree_of_orderTwo hX hF hc ho)
  have hr := h.smallRetraction hX
  rwa [show 4 * (ε / 4) = ε by ring] at hr

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
