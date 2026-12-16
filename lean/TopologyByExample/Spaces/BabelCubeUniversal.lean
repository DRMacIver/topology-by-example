/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BabelCubeSelfSimilar

/-!
# Universality of the Babel cubes

The spaces that embed in the connected Babel cube `ConnectedBabelCube` are exactly the second
countable T₀ spaces, and the same holds for the Babel cube `BabelCube`.

A second countable T₀ space `X` embeds in a countable power of Sierpiński space `Prop`, by
recording membership in the sets of a countable basis: the map induces the topology of `X`, and
it is injective because `X` is T₀. Sierpiński space is a connected finite T₀ space, so both cubes
absorb its countable powers, and the power embeds in them. Conversely both cubes are second
countable and T₀, and both properties pass to subspaces.

* `BabelCube.connectedSpace_prop`: Sierpiński space is connected;
* `BabelCube.exists_isEmbedding_prop`: the embedding into a power of Sierpiński space;
* `ConnectedBabelCube.nonempty_isEmbedding_iff`, `BabelCube.nonempty_isEmbedding_iff`: the
  universal embeddings;
* `BabelCube.exists_isEmbedding_connectedBabelCube`,
  `ConnectedBabelCube.exists_isEmbedding_babelCube`,
  `BabelCube.not_nonempty_homeomorph_connectedBabelCube`: each cube embeds in the other, and they
  are not homeomorphic (the Babel cube is not connected).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

namespace BabelCube

/-- Sierpiński space is connected. -/
theorem connectedSpace_prop : ConnectedSpace Prop := by
  have hd : closure ({True} : Set Prop) = univ := by
    ext p
    simp only [mem_univ, iff_true]
    rw [mem_closure_iff_nhds]
    intro U hU
    by_cases hp : p
    · obtain rfl : p = True := eq_true hp
      exact ⟨True, mem_of_mem_nhds hU, rfl⟩
    · obtain rfl : p = False := eq_false hp
      rw [nhds_false] at hU
      exact ⟨True, by rw [Filter.mem_top.1 hU]; trivial, rfl⟩
  have hirr : IsIrreducible (univ : Set Prop) := by
    rw [← hd]
    exact isIrreducible_singleton.closure
  have : IrreducibleSpace Prop := (irreducibleSpace_def Prop).2 hirr
  infer_instance

/-- A second countable space maps inducingly into a countable power of Sierpiński space, by
recording membership in the sets of a countable basis. -/
theorem exists_isInducing_prop (X : Type) [TopologicalSpace X] [SecondCountableTopology X] :
    ∃ (K : Type) (_ : Countable K) (g : X → K → Prop), IsInducing g := by
  obtain ⟨b, hbc, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  have : Countable b := hbc.to_subtype
  refine ⟨b, inferInstance, fun x k ↦ x ∈ (k : Set X), ?_⟩
  have hcont : Continuous fun (x : X) (k : b) ↦ x ∈ (k : Set X) := by
    refine continuous_pi fun k ↦ continuous_Prop.2 ?_
    exact hb.isOpen k.property
  refine ⟨le_antisymm hcont.le_induced ?_⟩
  intro U hU
  rw [hb.isOpen_iff] at hU
  choose! V hV hxV hVU using hU
  have : U = ⋃ x ∈ U, V x := by
    refine Subset.antisymm (fun x hx ↦ mem_biUnion hx (hxV x hx)) ?_
    exact iUnion₂_subset hVU
  rw [isOpen_induced_iff]
  refine ⟨⋃ x : U, {P : b → Prop | P ⟨V x, hV x x.property⟩}, isOpen_iUnion fun x ↦ ?_, ?_⟩
  · have : {P : b → Prop | P ⟨V x, hV x x.property⟩} =
        (fun P : b → Prop ↦ P ⟨V x, hV x x.property⟩) ⁻¹' {True} := by
      ext P
      simp
    rw [this]
    exact isOpen_singleton_true.preimage (continuous_apply _)
  · conv_rhs => rw [this]
    ext y
    simp [iUnion_subtype]

/-- A second countable T₀ space embeds in a countable power of Sierpiński space. -/
theorem exists_isEmbedding_prop (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] :
    ∃ (K : Type) (_ : Countable K) (g : X → K → Prop), IsEmbedding g := by
  obtain ⟨K, hK, g, hg⟩ := exists_isInducing_prop X
  exact ⟨K, hK, g, hg.isEmbedding⟩

/-- A space absorbing a factor `A` in a product admits an embedding of `A`. -/
theorem exists_isEmbedding_of_prod {C A : Type} [TopologicalSpace C] [TopologicalSpace A]
    [Nonempty C] (e : (C × A) ≃ₜ C) :
    ∃ f : A → C, IsEmbedding f := by
  obtain ⟨c⟩ := ‹Nonempty C›
  exact ⟨fun a ↦ e (c, a), e.isEmbedding.comp (isEmbedding_prodMkRight c)⟩

/-- Every second countable T₀ space embeds in the Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : ∃ f : X → BabelCube, IsEmbedding f := by
  obtain ⟨K, hK, g, hg⟩ := exists_isEmbedding_prop X
  obtain ⟨e⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨u, hu⟩ := exists_isEmbedding_of_prod e
  exact ⟨u ∘ g, hu.comp hg⟩

/-- A space that embeds in the Babel cube is second countable and T₀. -/
theorem secondCountableTopology_and_t0Space_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → BabelCube} (hf : IsEmbedding f) : SecondCountableTopology X ∧ T0Space X := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology, hf.t0Space⟩

/-- The spaces that embed in the Babel cube are exactly the second countable T₀ spaces. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → BabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ T0Space X :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_t0Space_of_isEmbedding hf,
    fun ⟨_, _⟩ ↦ exists_isEmbedding X⟩

end BabelCube

namespace ConnectedBabelCube

/-- Every second countable T₀ space embeds in the connected Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [T0Space X]
    [SecondCountableTopology X] : ∃ f : X → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.connectedSpace_prop
  obtain ⟨K, hK, g, hg⟩ := BabelCube.exists_isEmbedding_prop X
  obtain ⟨e⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨u, hu⟩ := BabelCube.exists_isEmbedding_of_prod e
  exact ⟨u ∘ g, hu.comp hg⟩

/-- A space that embeds in the connected Babel cube is second countable and T₀. -/
theorem secondCountableTopology_and_t0Space_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ T0Space X := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology, hf.t0Space⟩

/-- A space that embeds in the connected Babel cube is second countable and has at most
continuum many points. -/
theorem secondCountableTopology_and_mk_le_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ Cardinal.mk X ≤ Cardinal.continuum := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology,
    (Cardinal.mk_le_of_injective hf.injective).trans mk_eq_continuum.le⟩

/-- The spaces that embed in the connected Babel cube are exactly the second countable T₀
spaces. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → ConnectedBabelCube, IsEmbedding f) ↔ SecondCountableTopology X ∧ T0Space X :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_t0Space_of_isEmbedding hf,
    fun ⟨_, _⟩ ↦ exists_isEmbedding X⟩

/-- The Babel cube embeds in the connected Babel cube. -/
theorem exists_isEmbedding_babelCube : ∃ f : BabelCube → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.secondCountableTopology
  exact exists_isEmbedding BabelCube

end ConnectedBabelCube

namespace BabelCube

/-- The connected Babel cube embeds in the Babel cube. -/
theorem exists_isEmbedding_connectedBabelCube :
    ∃ f : ConnectedBabelCube → BabelCube, IsEmbedding f := by
  have := ConnectedBabelCube.secondCountableTopology
  exact exists_isEmbedding ConnectedBabelCube

/-- The Babel cube and the connected Babel cube are not homeomorphic: the first is not connected,
the second is. -/
theorem not_nonempty_homeomorph_connectedBabelCube :
    ¬Nonempty (BabelCube ≃ₜ ConnectedBabelCube) := fun ⟨e⟩ ↦
  not_preconnectedSpace ⟨by simpa using
    (isPreconnected_univ (α := ConnectedBabelCube)).image e.symm e.symm.continuous.continuousOn⟩

end BabelCube

end TopologyByExample
