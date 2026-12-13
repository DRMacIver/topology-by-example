/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace

/-!
# Solution wrapper for `IntervalHomeomorphisms`

The space construction and property proofs live in
`TopologyByExample.Spaces.RationalIntervalsUpperSetSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.IntervalHomeomorphisms

open TopologyByExample.Spaces.RationalIntervalsUpperSetSpace in
/-- A homogeneous T₀ space with a compact-open topological homeomorphism group can fail T₁. -/
theorem disproved : ¬ FrontierMined.ImplicationT0HomogeneousCompactOpenHomeoGroupT1 :=
  fun h ↦ nonT1 (h Interval inferInstance compact_open homogeneous)

end TopologyByExample.OpenProblems.Solutions.IntervalHomeomorphisms
