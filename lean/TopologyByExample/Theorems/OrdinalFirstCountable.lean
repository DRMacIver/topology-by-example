/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCovering
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.OrderExtra

/-!
# First countable ordinal spaces

A first countable ordinal space is countable or homeomorphic to the first uncountable ordinal. The
countable ones are metrizable, so the point games on both kinds are known.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample

universe u

private theorem key {A B : Type*} [LinearOrder A] [LinearOrder B] [WellFoundedLT B] [Uncountable A]
    (hB : ∀ y : B, (Iic y).Countable)
    (f : InitialSeg ((· < ·) : A → A → Prop) ((· < ·) : B → B → Prop)) : Nonempty (A ≃o B) := by
  rcases f.principalSumRelIso with g | g
  · exfalso
    have : Countable (Iic g.top) := (hB _).to_subtype
    exact not_countable (Function.Injective.countable
      (f := fun a ↦ (⟨g a, (g.lt_top a).le⟩ : Iic g.top))
      fun a b h ↦ g.injective (congrArg Subtype.val h))
  · exact ⟨OrderIso.ofRelIsoLT g⟩

/-- Two uncountable well orders with countable initial segments are isomorphic. -/
theorem orderIso_of_countable_initial {X Y : Type*} [LinearOrder X] [WellFoundedLT X]
    [LinearOrder Y] [WellFoundedLT Y]
    [Uncountable X] [Uncountable Y] (hX : ∀ x : X, (Iic x).Countable)
    (hY : ∀ y : Y, (Iic y).Countable) : Nonempty (X ≃o Y) := by
  rcases InitialSeg.total ((· < ·) : X → X → Prop) ((· < ·) : Y → Y → Prop) with f | f
  · exact key hY f
  · exact (key hX f).map OrderIso.symm


namespace OrdinalTopologySpace

variable {X : Type u} [TopologicalSpace X]

/-- An uncountable first countable ordinal space is the first uncountable ordinal. -/
theorem homeomorph_omegaOne [h : OrdinalTopologySpace X] [FirstCountableTopology X]
    (hc : ¬ Countable X) : Nonempty (X ≃ₜ OmegaOne) := by
  obtain ⟨_, _, _⟩ := h.out
  have : Uncountable X := not_countable_iff.mp hc
  exact (orderIso_of_countable_initial WellOrderTopology.countable_initial
    OmegaOne.countable_Iic).map OrderIso.toHomeomorph

private theorem pseudoMetrizable [h : OrdinalTopologySpace X] [FirstCountableTopology X]
    [Countable X] : PseudoMetrizableSpace X := by
  obtain ⟨_, _, _⟩ := h.out
  infer_instance

/-- An uncountable first countable ordinal space has the first uncountable cardinality. -/
theorem cardinality_aleph_one [OrdinalTopologySpace X] [FirstCountableTopology X]
    (hc : ¬ Countable X) : #X = ℵ₁ := by
  obtain ⟨e⟩ := homeomorph_omegaOne hc
  have he := Cardinal.mk_congr_lift.{u, 0} e.toEquiv
  have ho : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  rw [ho] at he
  simpa using he

/-- First countable ordinal spaces are proximal. -/
theorem proximal [OrdinalTopologySpace X] [FirstCountableTopology X] : ProximalSpace X := by
  by_cases hc : Countable X
  · have := pseudoMetrizable (X := X)
    exact ProximalSpace.of_pseudometrizable
  · obtain ⟨e⟩ := homeomorph_omegaOne hc
    have := PointGames.omegaOne.1
    exact ProximalSpace.of_closedEmbedding e.isClosedEmbedding

/-- First countable ordinal spaces embed in topological groups with a winning
neighbourhood strategy. -/
theorem embedsInWGroup [OrdinalTopologySpace X] [FirstCountableTopology X] :
    EmbedsInWGroup X := by
  by_cases hc : Countable X
  · have := pseudoMetrizable (X := X)
    exact PointGames.pseudometrizable_group
  · obtain ⟨e⟩ := homeomorph_omegaOne hc
    have := PointGames.omegaOne.2
    exact EmbedsInWGroup.of_embedding e.isEmbedding

end OrdinalTopologySpace

end TopologyByExample
