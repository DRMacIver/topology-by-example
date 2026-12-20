/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.CompactSequenceBounds
import TopologyByExample.Theorems.CompactSequenceClosure

/-!
# Sequential compactness from the compactness of countably compact subsets

In a Hausdorff space each compact subset is closed. The countable tightness
criterion for C-closed spaces thus applies, and under PFA with 𝔱 = 𝔠 the
compact space is sequentially compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactCountablyCompactSubsets

/-- The positive consistency side of TBE-OP-0534. -/
public theorem op0534 (h : SetTheory.PFA ∧ towerNumber = 𝔠) :
    PearlTopologyProceedings1.PearlC17CompactCountablyCompactSubsetsIsSeqCompact := by
  intro X t hc ht hs
  have : CountablyTightSpace X :=
    CompactSequenceBounds.countablyTight_of_cClosed fun S hS ↦ (hs S hS).isClosed
  exact CompactHausdorff.seqCompact_of_pfa_tower_tight h.1 h.2

end TopologyByExample.OpenProblems.Resolved.CompactCountablyCompactSubsets
