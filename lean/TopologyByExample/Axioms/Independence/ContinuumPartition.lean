/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Consistent
public import TopologyByExample.Forcing.ContinuumPartition.FromSupercompact
public import TopologyByExample.Axioms.Independence.PFA

/-!
# The continuum partition principle from a supercompact cardinal

The weak compactness argument applies in particular to a ground model
carrying a supercompact cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

/-- Any consistency proof from a weakly compact cardinal also applies
under the stronger hypothesis of a supercompact cardinal. -/
def ConsistentRelativeToWeaklyCompact.ofSupercompact {H : Prop}
    (h : ConsistentRelativeToWeaklyCompact H) : ConsistentRelativeToSupercompact H where
  sentence := h.sentence
  isSentence := h.isSentence
  faithful := h.faithful
  model := fun M _ hs ↦ h.model M (isWeaklyCompactIn_of_isSupercompactIn hs)

/-- The continuum partition principle is consistent relative to a
supercompact cardinal. -/
def continuumPartitionConsistentOfSupercompact :
    ConsistentRelativeToSupercompact ContinuumPartition :=
  continuumPartitionConsistent.ofSupercompact

end TopologyByExample.Forcing
