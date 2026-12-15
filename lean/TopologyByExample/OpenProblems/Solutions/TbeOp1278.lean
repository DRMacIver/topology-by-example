/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.MarkedWordSpace

/-!
# A submetrizable pseudonormal space failing countable metacompactness

Nyikos asks for such a space in Classic Problem VII, Related Problem (1), part D,
in E. Pearl (ed.), *Problems from Topology Proceedings* (2003), p. 82 (PDF page 88).
The space of marked words, `TopologyByExample.MarkedWordSpace`, is a ZFC example.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1278

/-- TBE-OP-1278. The space of marked words is a ZFC example. -/
theorem proved : PearlTopologyProceedings1.PearlClassic7SubmetrizablePseudonormalNonCmZfc :=
  ⟨MarkedWordSpace, inferInstance, inferInstance, inferInstance,
    MarkedWordSpace.not_countablyMetacompactSpace,
    fun _ _ hF hK hc hd ↦ PseudonormalSpace.out hc hF hK hd⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1278
