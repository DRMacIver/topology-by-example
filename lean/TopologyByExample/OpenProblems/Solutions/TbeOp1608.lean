/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Classes
public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Open
public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Quotient
public import TopologyByExample.OpenProblems.Solutions.TbeOp1608.Segments

/-!
# A continuous decomposition of the plane with no hereditarily indecomposable element

This formalizes the negative answer of Carl R. Seaquist, *A continuous decomposition of the
plane into acyclic continua each of which contains an arc*, Topology Proceedings 25 (2000),
277–284, Theorem 1.1. We use normalized coordinates for the alternating shears in §§2–3.
Successive pairs are global charts. The points with uniformly bounded coordinate
differences form a class given by nested closed rectangles in those charts. Matching
the phase of the triangular wave gives openness of the quotient map. Two different
initial phases on the same affine branches give the endpoints of a segment in each fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

/-- The decomposition with a segment in each fiber answers Rogers's question negatively. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable :=
  disprove_of_classes Rel rel_equivalence saturation_open saturation_closed
    class_compact class_connected class_compl class_segment

/-- Lewis's question has the same negative answer. -/
theorem lewis_disproved :
    ¬ PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement :=
  disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1608
