/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Theorems.DeLaVega

/-!
# TBE-OP-0080

The construction and proof are in `TopologyByExample.Theorems.DeLaVega`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0080

/-- **TBE-OP-0080** holds: every compact Hausdorff homogeneous space of countable tightness has
cardinality at most `𝔠`. -/
theorem proved : TopologicalGroups.ArhangelskiiCompactHomogeneousCountablyTightCardLeC :=
  fun _ _ _ _ hX _ ↦ mk_le_continuum_of_isHomogeneousSpace hX

end TopologyByExample.OpenProblems.Solutions.TbeOp0080
