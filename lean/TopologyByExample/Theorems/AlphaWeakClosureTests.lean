/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCountableTraces
public import TopologyByExample.Theorems.AlphaScatteredNearby
public import TopologyByExample.Theorems.AlphaSeparable
public import TopologyByExample.Theorems.AlphaSpreadSelection
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCoversSize
public import TopologyByExample.Theorems.SeparableHereditarilyParacompact
import TopologyByExample.Theorems.IsolatedRefinements
import TopologyByExample.Theorems.Subspaces.LocallyClosed

/-!
# Weak bases on small closed separable subspaces

The weak base restricts to each closed separable subspace. Local countability
of the nonisolated points there suffices to upgrade the fourth α-property
to the first, and fan tightness to strict Fréchet selection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X]

/-- Test the two upgrades separately on closed separable subspaces. -/
theorem of_closed_nonisolated
    (h : ∀ C : Set X, IsClosed C → SeparableSpace C →
      LocallyCountableSpace {x : C | ¬IsOpen ({x} : Set C)}) :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  have hw (C : Set X) (hc : IsClosed C) : Weak C :=
    Subspaces.weaklyFirstCountable IsEmbedding.subtypeVal
      hc.isClosedEmbedding_subtypeVal.isClosed_range.isLocallyClosed
  constructor
  · intro hf
    refine (Alpha.selection_of_separable ?_).2 hf.countablyTight
    intro C hc hs
    have := hw C hc
    exact (of_nonisolated (h C hc hs)).1 (FanTightness.of_isEmbedding IsEmbedding.subtypeVal hf)
  intro ha
  refine Alpha.closed_separable_iff.mpr fun C hc hs ↦ ?_
  have := hw C hc
  exact (of_nonisolated (h C hc hs)).2 (Alpha.of_embedding IsEmbedding.subtypeVal)

/-- Countable closed separable subspaces suffice for both upgrades. -/
theorem of_countable_closed (h : ∀ C : Set X, IsClosed C → SeparableSpace C → Countable C) :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  refine of_closed_nonisolated fun C hc hs ↦ ?_
  have := h C hc hs
  exact LocallyCountableSpace.of_countable

/-- Hereditary paracompactness and scatteredness make separable pieces countable. -/
theorem of_paracompact_scattered [HereditarilyParacompactSpace X] [ScatteredSpace X] :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  refine of_countable_closed fun C _ _ ↦ ?_
  have : HereditarilyParacompactSpace C :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  have : HereditarilyLindelofSpace C :=
    hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact
  have : ScatteredSpace C :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact ScatteredSpace.countable

/-- Count the discrete layers using spread inside each closed test space. -/
theorem of_spread_closed [SigmaDiscreteSpace X]
    (h : ∀ C : Set X, IsClosed C → SeparableSpace C → CountableSpread C) :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  refine of_countable_closed fun C hc hs ↦ ?_
  have := h C hc hs
  have : SigmaDiscreteSpace C :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact SigmaDiscreteSpace.countable

/-- In a hereditarily paracompact space the test spaces are hereditarily Lindelöf. -/
theorem of_paracompact_layers [HereditarilyParacompactSpace X] [SigmaDiscreteSpace X] :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  refine of_spread_closed fun C _ _ ↦ ?_
  have : HereditarilyParacompactSpace C :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  have : HereditarilyLindelofSpace C :=
    hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact
  exact countableSpread_of_hereditarilyLindelof

/-- Under hereditary collectionwise normality, separability controls spread. -/
theorem of_collectionwise_layers [HereditarilyCollectionwiseNormalSpace X] [SigmaDiscreteSpace X] :
    (FanTightness .fin X → StrictlyFrechetUrysohn X) ∧
      (Alpha.Space .four X → Alpha.Space .one X) := by
  refine of_spread_closed fun C _ _ ↦ ?_
  have : HereditarilyCollectionwiseNormalSpace C :=
    hereditaryCollectionwise_of_embedding IsEmbedding.subtypeVal
  exact AlphaSpread.spread_of_separable

end TopologyByExample.RadialMore.Weak
