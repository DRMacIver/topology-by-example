/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationOrbit
public import TopologyByExample.Theorems.AlphaWeakRankTrace
public import TopologyByExample.Theorems.AlphaWeakClosureTests
public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.SigmaDiscreteBumps
import TopologyByExample.Theorems.IsolatedRefinements

/-!
# Compact sets in scattered and σ-discrete spaces with weak bases

Under hereditary paracompactness, countability of hereditarily
Lindelöf subspaces controls both Noetherian subsets and the closures
of countable sets. This gives countability of compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

variable {X : Type*} [TopologicalSpace X] [Weak X] [HereditarilyParacompactSpace X]

/-- Count the relatively compact subsets via hereditarily Lindelöf subspaces. -/
theorem countable_of_small_lindelof (hs : ∀ x : X, (saturation {x}).Countable)
    (hh : ∀ P : Set X, HereditarilyLindelofSpace P → Countable P)
    {K : Set X} (hk : WayBelowOpen K univ) : K.Countable := by
  refine countable_of_splitting hs ?_ ?_ hk
  · intro P hp
    exact countable_coe_iff.mp (hh P ⟨fun S _ ↦ (NoetherianSpace.isCompact S).isLindelof⟩)
  intro S hs
  have := hs.to_subtype
  have : SeparableSpace (closure S) :=
    ((denseRange_inclusion_iff (subset_closure (s := S))).mpr Subset.rfl).separableSpace'
  have : HereditarilyParacompactSpace (closure S) :=
    HereditarilyParacompactSpace.of_embedding IsEmbedding.subtypeVal inferInstance
  exact countable_coe_iff.mp
    (hh _ hereditarilyLindelofSpace_of_separable_of_hereditarilyParacompact)

variable [R0Space X]

/-- A scattered R₀ space is T₁ and all its hereditarily Lindelöf
subspaces are countable. -/
theorem compact_of_para_scattered [ScatteredSpace X] : CompactSetsCountable X := by
  have : T1Space X := t1Space_iff_t0Space_and_r0Space.mpr ⟨inferInstance, inferInstance⟩
  intro K hk
  refine countable_of_small_lindelof ?_ ?_ (compact_below hk (subset_univ _))
  · intro x
    refine (countable_singleton x).mono fun y hy ↦ ?_
    obtain ⟨_, rfl, he⟩ := mem_saturation_iff.mp hy
    exact (specializes_iff_eq.mp (specLE_iff_specializes.mp he))
  intro P _
  have : ScatteredSpace P :=
    ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
  exact ScatteredSpace.countable

/-- In the σ-discrete case, count the layers using hereditary
Lindelöfness, and the fibres using discreteness within each layer. -/
theorem compact_of_para_layers [SigmaDiscreteSpace X] : CompactSetsCountable X := by
  intro K hk
  refine countable_of_small_lindelof ?_ ?_ (compact_below hk (subset_univ _))
  · intro x
    refine (SigmaDiscreteSpace.countable_fibre x).mono fun y hy ↦ ?_
    obtain ⟨_, rfl, he⟩ := mem_saturation_iff.mp hy
    exact specializes_iff_inseparable.mp (specLE_iff_specializes.mp he)
  intro P _
  have : SigmaDiscreteSpace P :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have : CountableSpread P := countableSpread_of_hereditarilyLindelof
  exact SigmaDiscreteSpace.countable

end TopologyByExample.RadialMore.Weak
