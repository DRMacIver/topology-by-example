/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactFirst
public import TopologyByExample.Theorems.AlphaCountableTraces
public import TopologyByExample.Theorems.AlphaMonotoneGame
public import TopologyByExample.Theorems.AlphaSeparable
public import TopologyByExample.Theorems.IsolatedRefinements
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
import TopologyByExample.Theorems.Subspaces.Selection

/-!
# The first α-property from hereditary paracompactness

In an R₁ space the separable closed subspaces have Hausdorff quotients.
Under hereditary paracompactness these quotients are hereditarily
Lindelöf, so pointwise countable type or the compact-cover game give
amalgamation on the original countable inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open KolmogorovQuotient CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous injection into a monotonically normal space gives
countable closed pseudocharacter on every closed separable piece. -/
theorem selection_of_monotone_image [MonotonicallyNormalSpace X] {e : Y → X} (he : Continuous e)
    (hi : Function.Injective e) (ht : PointwiseCountableType Y) :
    Space .one Y ∧ (CountablyTightSpace Y → StrictlyFrechetUrysohn Y) := by
  refine selection_of_separable fun C hc _ ↦ ?_
  have hp := AlphaMonotone.closedPseudo (he.comp (continuous_subtypeVal (p := (· ∈ C))))
    (hi.comp Subtype.val_injective)
  have := hp.t2
  exact (ht.preimage hc.isClosedEmbedding_subtypeVal.isProperMap).firstCountable hp.gdeltaPoints

/-- In the monotonically normal case the injection may be the identity. -/
theorem selection_of_monotone_type [MonotonicallyNormalSpace X] (ht : PointwiseCountableType X) :
    Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  selection_of_monotone_image continuous_id Function.injective_id ht

variable [R1Space X] [HereditarilyParacompactSpace X]

omit [R1Space X] in
/-- It suffices to check the first α-property on the hereditarily Lindelöf
closed subspaces. -/
theorem one_of_paracompact (h : ∀ C : Set X, IsClosed C → HereditarilyLindelofSpace C →
    Space .one C) : Space .one X := by
  refine closed_separable_iff.mpr fun C hc _ ↦ ?_
  have : HereditarilyParacompactSpace C :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  exact h C hc hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact

/-- Pointwise countable type gives first countability on every closed
separable subspace. -/
theorem selection_of_paracompact_type (ht : PointwiseCountableType X) :
    Space .one X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) := by
  refine selection_of_separable fun C hc _ ↦ ?_
  have : HereditarilyParacompactSpace C :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  exact first_of_type (ht.preimage hc.isClosedEmbedding_subtypeVal.isProperMap)
    (compactHL (.inl hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact))

/-- A strategic compact-cover property passes to the required closed test spaces. -/
theorem one_of_paracompact_game [Space .four X] (h : Wins .compact .fin .history X) :
    Space .one X := by
  apply one_of_paracompact
  intro C hc _
  have : Space .four C := of_embedding IsEmbedding.subtypeVal
  exact alphaOne_of_hereditarilyLindelof (Wins.of_closedEmbedding hc.isClosedEmbedding_subtypeVal h)

end TopologyByExample.Alpha
