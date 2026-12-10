/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Solutions.TbeOp0688

/-!
# TBE-OP-0433: no Lindelöf topological vector space contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofTvs`. The additive group of a Hausdorff real
topological vector space is a Hausdorff topological group, so this is a corollary of
`TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf topological
group). No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0433

/-- A closed embedding of the Sorgenfrey line into a Lindelöf Hausdorff real topological vector
space would be a closed embedding into a Lindelöf Hausdorff topological group (its additive
group). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofTvs := by
  rintro ⟨E, g, m, t, f, hE, hL, hf⟩
  let G := Multiplicative E
  have ht : IsTopologicalGroup G :=
    { continuous_mul := hE.2.1
      continuous_inv := hE.2.2.1 }
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hE.1, hL, f, hf⟩

/-- No Lindelöf Hausdorff real topological vector space contains a closed copy of the Sorgenfrey
line. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofTvs :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0433
