/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.SharpLayeredSpace

/-!
# Solution wrapper for `SharpLayeredSpace`

The space construction and property proofs live in `TopologyByExample.Spaces.SharpLayeredSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SharpLayeredSpace

open TopologyByExample.Spaces.SharpLayeredSpace in
/-- Unique homogeneity alone does not force the homeomorphism group to be abelian. -/
theorem disproved : ¬ FrontierMined.SharpnessUniquelyHomogeneousAbelianHomeoGroup :=
  fun h ↦ noncomm (h X unique)

open TopologyByExample.Spaces.SharpLayeredSpace in
/-- The same space also disproves the corresponding implication with the T₀ hypothesis. -/
theorem t0_disproved : ¬ FrontierMined.ImplicationT0UniquelyHomogeneousAbelianHomeo :=
  fun h ↦ noncomm (h X inferInstance unique)

end TopologyByExample.OpenProblems.Solutions.SharpLayeredSpace
