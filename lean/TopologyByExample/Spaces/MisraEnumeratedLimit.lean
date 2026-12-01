/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraLimitEnumeration
public import TopologyByExample.Spaces.MisraSparseCardinality
public import TopologyByExample.Spaces.MisraSparseCategory
public import TopologyByExample.Spaces.MisraSparseMetacompactness
public import TopologyByExample.Spaces.MisraSparseUnbounded
public import TopologyByExample.Spaces.MisraSparseLocalConnectedness
public import TopologyByExample.Spaces.MisraSparseRefinements
public import TopologyByExample.Spaces.MisraSparseDisconnectedness

/-!
# Properties of the sparse limit with the countable-limit enumeration

The convention here is that a limit ordinal is nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology

namespace TopologyByExample.MisraSparse.EnumeratedLimit

instance : TotallyDisconnectedSpace EnumeratedLimit :=
  MisraSparse.totallyDisconnectedSpace limitEnumeration injective_limitEnumeration

instance : Nonempty EnumeratedLimit := ⟨toLimit limitEnumeration 0 (MisraE0.apex false)⟩

/-- The enumerated sparse limit has cardinality aleph one. -/
theorem cardinality : #EnumeratedLimit = aleph 1 := cardinality_limit limitEnumeration

/-- The enumerated sparse limit is not Urysohn. -/
theorem not_t25Space : ¬T25Space EnumeratedLimit :=
  MisraSparse.not_t25Space limitEnumeration

/-- The enumerated sparse limit is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace EnumeratedLimit :=
  MisraSparse.not_countablyParacompactSpace limitEnumeration

/-- The enumerated sparse limit is not countably compact. -/
theorem not_countablyCompactSpace : ¬CountablyCompactSpace EnumeratedLimit :=
  MisraSparse.not_countablyCompactSpace limitEnumeration

/-- The enumerated sparse limit fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set EnumeratedLimit), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  MisraSparse.not_countableChainCondition limitEnumeration

/-- The enumerated sparse limit is meagre. -/
theorem isMeagre_univ : IsMeagre (univ : Set EnumeratedLimit) :=
  MisraSparse.isMeagre_univ limitEnumeration

/-- The enumerated sparse limit is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace EnumeratedLimit :=
  MisraSparse.not_pseudocompactSpace limitEnumeration injective_limitEnumeration

/-- The enumerated sparse limit is not connected. -/
theorem not_connectedSpace : ¬ConnectedSpace EnumeratedLimit := not_connectedSpace_enumerated

/-- The enumerated sparse limit is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace EnumeratedLimit :=
  MisraSparse.not_locallyConnectedSpace limitEnumeration

/-- Each finite stage is a closed subspace of the concrete limit. -/
theorem closed_stage (n : ℕ) : IsClosedEmbedding (toLimit limitEnumeration n) :=
  isClosedEmbedding_toLimit limitEnumeration n

/-- Every finite stage image is nowhere dense in the concrete limit. -/
theorem nowhere_dense_stage (n : ℕ) : IsNowhereDense (range (toLimit limitEnumeration n)) :=
  isNowhereDense_range_toLimit limitEnumeration n

/-- A continuous real function on the concrete limit takes every natural-number value. -/
theorem unbounded_map : ∃ g : EnumeratedLimit → ℝ, Continuous g ∧ ∀ n : ℕ, ∃ x, g x = n :=
  exists_unbounded_map limitEnumeration injective_limitEnumeration

/-- Every open neighbourhood in the concrete limit contains a regular-open neighbourhood. -/
theorem regularOpen_neighbourhood {O : Set EnumeratedLimit} (hO : IsOpen O)
    {z : EnumeratedLimit} (hz : z ∈ O) :
    ∃ V : Set EnumeratedLimit, IsRegularOpen V ∧ z ∈ V ∧ V ⊆ O :=
  exists_regularOpen_neighbourhood limitEnumeration hO hz

/-- A preconnected subset meeting a finite stage lies entirely in that stage. -/
theorem preconnected_subset_stage {C : Set EnumeratedLimit} (hC : IsPreconnected C)
    (n : ℕ) (x : Stage limitEnumeration n) (hx : toLimit limitEnumeration n x ∈ C) :
    C ⊆ range (toLimit limitEnumeration n) :=
  isPreconnected_subset_stage limitEnumeration injective_limitEnumeration hC n x hx

end TopologyByExample.MisraSparse.EnumeratedLimit
