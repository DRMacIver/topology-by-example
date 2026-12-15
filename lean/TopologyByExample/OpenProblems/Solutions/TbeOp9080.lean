/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.MadFamilyKCSpace

/-!
# A large hereditarily separable KC space from a maximal almost disjoint family (TBE-OP-9080)

The witness and its properties are in `TopologyByExample.Spaces.MadFamilyKCSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function
open Cardinal (mk_set mk_real cantor)
open TopologyByExample.MadFamilyKCSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9080

/-- TBE-OP-9080 holds: there is a hereditarily separable KC space of cardinality greater than
`2 ^ 𝔠`. -/
theorem curated100Frontier9080 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9080 :=
  ⟨Pt, inferInstance, hereditarilySeparable, kcSpace, not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9080
