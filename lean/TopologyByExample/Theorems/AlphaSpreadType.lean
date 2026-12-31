/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSpreadSelection
public import TopologyByExample.Theorems.AlphaCompactFirst

/-!
# Pointwise countable type and countable spread under Martin's axiom

The compact witnesses have countable spread and thus are hereditarily
Lindelöf. First countability follows from their countable outer bases.
For hereditary collectionwise normality use closed separable subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.AlphaSpread

variable {X : Type*} [TopologicalSpace X] [R1Space X]

/-- Martin's axiom gives hereditary Lindelöfness on the compact subsets. -/
theorem first [CountableSpread X] (h : SetTheory.MartinsAxiomKappa ℵ₁)
    (hp : PointwiseCountableType X) : FirstCountableTopology X := by
  apply Alpha.first_of_type hp
  intro K hk S hs
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : CountableSpread K := countableSpread_of_embedding IsEmbedding.subtypeVal
  have : HereditarilyLindelofSpace K := (local_spread h).1
  exact Alpha.CapturesLimits.lindelof_of_subset hs

/-- In closed separable subspaces, hereditary collectionwise normality
supplies the required bound on the spread. -/
theorem type_selection [HereditarilyCollectionwiseNormalSpace X]
    (h : SetTheory.MartinsAxiomKappa ℵ₁) (hp : PointwiseCountableType X) :
    Alpha.Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) := by
  apply Alpha.selection_of_separable
  intro C hc _
  have : HereditarilyCollectionwiseNormalSpace C :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  have : CountableSpread C := spread_of_separable
  exact first h (hp.preimage hc.isClosedEmbedding_subtypeVal.isProperMap)

end TopologyByExample.AlphaSpread
