/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointProper
public import TopologyByExample.Spaces.IdealPointSequences
public import TopologyByExample.Spaces.IdealPointTight
public import TopologyByExample.Theorems.IdealPointCoherent
public import TopologyByExample.Theorems.IdealPointInversion
public import TopologyByExample.Spaces.RankedSupportModel

/-!
# The one-point extension for the ranked ideal

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

namespace Ranked

open Cardinal

theorem index_card : #Index = 𝔠 := RankedIdeal.rich.card

instance : Uncountable Index := by
  constructor
  intro h
  exact aleph0_lt_continuum.not_ge (index_card.symm.trans_le (mk_le_aleph0_iff.mpr h))

theorem cardinality : #family.Domain = 𝔠 := family.cardinality.trans index_card

theorem lindelof_bits : LindelofSpace family.bits := by
  have := RankedIdeal.lindelof
  exact homeomorph.symm.isClosedEmbedding.LindelofSpace

theorem tight : CountablyTightSpace family.Domain := family.tight lindelof_bits

theorem not_anticompact : ¬AnticompactSpace family.Domain :=
  fun h ↦ family.not_tall_of_sequence tends (family.anticompact_iff.mp h)

theorem not_compact : ¬CompactSpace family.Domain :=
  family.not_compact_of_not_frechet not_frechet

theorem not_compact_open : ¬CompactOpenHomeoGroup family.Domain := by
  have := family.almost
  exact fun h ↦ (AlmostDiscreteSpace.t1_criterion.mp h).elim not_compact not_anticompact

theorem not_k : ¬CompactlyCoherentSpace family.Domain := by
  have := family.almost
  intro h
  exact not_frechet AlmostDiscreteSpace.frechet_of_coherent

end Ranked

end TopologyByExample.IdealPoint
