/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OscillatingSupports
public import TopologyByExample.Theorems.TotallyDisconnectedConeFixedPoint
public import TopologyByExample.Theorems.DowkerTransfers
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.UniformConeCompact
public import TopologyByExample.Spaces.OscillatingSupportCharacter
public import TopologyByExample.Spaces.OscillatingSupportNetwork
public import TopologyByExample.Theorems.UniformConeNetwork

/-!
# The cone on oscillating supports

A hereditarily Lindelöf non-D subspace of the Cantor cube gives a
hereditarily Lindelöf cone with the fixed-point property. The closed
base prevents the cone from being a D-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.OscillatingCone

/-- The uniform-height cone on the space of oscillating supports. -/
abbrev Space := UniformCone OscillatingSupports.Space

/-- The apex and any base point are distinct. -/
theorem nontrivial : Nontrivial Space := by
  have := OscillatingSupports.nonempty
  exact UniformCone.nontrivial

/-- The base already has the cardinality of the cylinder. -/
theorem cardinality : #Space = 𝔠 :=
  le_antisymm (CompactHausdorff.uniformCone_cardinalityAtMostContinuum_iff.mpr
    OscillatingSupports.cardinality.le)
    (OscillatingSupports.cardinality.symm.trans_le
      (mk_le_of_injective UniformCone.isEmbedding_base.injective))

/-- The base is a subspace of a product of two-point discrete spaces. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  TotallyDisconnectedConeFixedPoint.fixedPointProperty_uniformCone

/-- The second countable interval factor and the apex preserve hereditary Lindelöfness. -/
theorem hereditarilyLindelof : HereditarilyLindelofSpace Space :=
  SatW1.uniformCone_hereditarilyLindelofSpace_iff.mpr OscillatingSupports.hereditarilyLindelof

/-- A regular Lindelöf space is paracompact. -/
theorem paracompact : ParacompactSpace Space := by
  have := hereditarilyLindelof
  exact ParacompactSpace.of_regularSpace_of_lindelofSpace

/-- Point-finite open refinements suffice for submetacompactness. -/
theorem submetacompact : SubmetacompactSpace Space := by
  have := paracompact
  exact submeta_of_metacompact

/-- The closed base fails the D-space property. -/
theorem not_vanDouwenDSpace : ¬VanDouwenDSpace Space :=
  fun h ↦ OscillatingSupports.not_vanDouwenDSpace (h.of_closedEmbedding
    UniformCone.isClosedEmbedding_base)

/-- Every separable subspace has a countable network and is a D-space. -/
theorem separable_profile (S : Set Space) [SeparableSpace S] :
    CountableNetwork S ∧ VanDouwenDSpace S := by
  have hn := UniformCone.countableNetwork_of_separable
    (fun A _ ↦ OscillatingSupports.countableNetwork A) S
  exact ⟨hn, vanDouwenDSpace_of_countableNetwork⟩

end TopologyByExample.OscillatingCone
