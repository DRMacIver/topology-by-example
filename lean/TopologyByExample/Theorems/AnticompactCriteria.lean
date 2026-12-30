/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactNoSequences
public import TopologyByExample.Theorems.SigmaVisits
import all TopologyByExample.Theorems.SigmaVisits

/-!
# Countability on compact sets and anticompactness

Local countable networks and countability of all compact sets each ensure
that every compact subspace is sequentially compact. An infinite compact
subspace would then give an injective convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- With local countable networks, the absence of injective convergent sequences
forces every compact set to be finite. -/
theorem LocallyCountableNetwork.anticompact_of_no_sequence [LocallyCountableNetwork X]
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompact_of_compact_seqCompact_of_no_sequence local_network_seqCompact hn

/-- When all compact sets are countable, the absence of injective convergent sequences
forces every compact set to be finite. -/
theorem CompactSetsCountable.anticompact_of_no_sequence (h : CompactSetsCountable X)
    (hn : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X :=
  anticompact_of_compact_seqCompact_of_no_sequence (countable_compacta_seqCompact h) hn

end TopologyByExample
