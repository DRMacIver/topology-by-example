/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-!
# TBE-OP-0632: no Lindelöf locally convex space contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofLctvs`. The additive group of a Hausdorff
locally convex real topological vector space is a Hausdorff topological group, so this follows
from `TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf
topological group). Local convexity plays no role; the same argument applies to every Hausdorff
real topological vector space. No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0632

/-- A closed embedding of the Sorgenfrey line into a Lindelöf locally convex space would be a
closed embedding into a Lindelöf Hausdorff topological group (its additive group). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofLctvs := by
  rintro ⟨E, g, m, t, f, hE, hL, hf⟩
  let G := Multiplicative E
  have ht : IsTopologicalGroup G :=
    { continuous_mul := hE.1.2.1
      continuous_inv := hE.1.2.2.1 }
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hE.1.1, hL, f, hf⟩

/-- No Lindelöf Hausdorff locally convex real topological vector space contains a closed copy of
the Sorgenfrey line. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofLctvs :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0632
