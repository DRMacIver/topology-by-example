/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.TinyBundle013
import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.MetricSpace.Basic

/-!
# Traces of separating sets and functions

An injection preserves the tests for equality by a singleton or diagonal.
Continuous injections also pull back separating functions and coarser
separable metrizable topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [τ : TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}

/-- Taking traces is a surjection of families of open sets. -/
theorem finiteOpens [Finite (Opens X)] (hf : IsInducing f) : Finite (Opens Y) := by
  refine Finite.of_surjective (fun U : Opens X ↦
    (⟨f ⁻¹' (U : Set X), U.isOpen.preimage hf.continuous⟩ : Opens Y)) ?_
  intro V
  obtain ⟨U, hu, hv⟩ := hf.isOpen_iff.mp V.isOpen
  exact ⟨⟨U, hu⟩, SetLike.coe_injective hv⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem fibre (hi : Function.Injective f) (y : Y) :
    f ⁻¹' {f y} = {y} := by
  ext z
  exact hi.eq_iff

/-- Locally closed singletons pull back under continuous injections. -/
theorem td [TDSpace X] (hf : IsEmbedding f) : TDSpace Y := by
  constructor
  intro y
  rw [← fibre hf.injective y]
  exact (TDSpace.isLocallyClosed_singleton _).preimage hf.continuous

/-- A countable intersection defining a singleton restricts to the subspace. -/
theorem gdeltaPoints (hf : IsEmbedding f) (h : ∀ x : X, IsGδ ({x} : Set X)) :
    ∀ y : Y, IsGδ ({y} : Set Y) := by
  intro y
  rw [← fibre hf.injective y]
  exact (h _).preimage hf.continuous

/-- The diagonal of the subspace is the preimage of the diagonal. -/
theorem gdeltaDiagonal (hf : IsEmbedding f) (h : IsGδ (diagonal X)) :
    IsGδ (diagonal Y) := by
  have hd : Prod.map f f ⁻¹' diagonal X = diagonal Y := by
    ext p
    exact hf.injective.eq_iff
  rw [← hd]
  exact h.preimage (hf.continuous.prodMap hf.continuous)

/-- Countable subsets of the subspace are closed if all ambient countable sets are. -/
theorem countableSetsClosed [CountableSetsClosed X] (hf : IsEmbedding f) :
    CountableSetsClosed Y := by
  constructor
  intro A ha
  have hc := CountableSetsClosed.out _ (ha.image f)
  simpa only [hf.injective.preimage_image] using hc.preimage hf.continuous

/-- Restrict the separating continuous function. -/
theorem functionallyHausdorff [FunctionallyHausdorffSpace X] (hf : IsEmbedding f) :
    FunctionallyHausdorffSpace Y := by
  constructor
  intro a b hne
  obtain ⟨g, ha, hb⟩ := FunctionallyHausdorffSpace.exists_continuousMap _ _ (hf.injective.ne hne)
  exact ⟨g.comp ⟨f, hf.continuous⟩, ha, hb⟩

private theorem separableMetric [MetrizableSpace X] [SeparableSpace X] :
    SecondCountableTopology X := by
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  exact UniformSpace.secondCountable_of_separable X

/-- Restrict a coarser separable metric topology, using second countability for separability. -/
theorem separableCompression [h : SeparableCompression X] (hf : IsEmbedding f) :
    SeparableCompression Y := by
  obtain ⟨t, ht, hm, hs⟩ := h.exists_topology
  let := τ
  refine ⟨t.induced f, hf.isInducing.eq_induced.le.trans (induced_mono ht), ?_⟩
  have hi := hf.injective
  let : TopologicalSpace X := t
  let : TopologicalSpace Y := t.induced f
  have he : IsEmbedding f := ⟨⟨rfl⟩, hi⟩
  have := @separableMetric X t hm hs
  have := he.secondCountableTopology
  exact ⟨he.metrizableSpace, inferInstance⟩

end TopologyByExample.Subspaces
