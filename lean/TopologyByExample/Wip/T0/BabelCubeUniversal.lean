/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.T0.BabelCubeSelfSimilar

/-!
# Universality of the connected Babel cube

Every second countable space of cardinality at most the continuum embeds in the connected Babel
cube `ConnectedBabelCube`.

The space `X` embeds in `(ℕ → Prop) × (ℕ → Indiscrete 1)`: the first coordinate records
membership in the sets of a countable basis (Sierpiński space `Prop` is connected), and the
second is an arbitrary injection into the indiscrete factor, which does not change the topology
but makes the map injective.  The connected Babel cube absorbs both countable products of
connected finite spaces, so the product embeds in it.

* `BabelCube.connectedSpace_prop`: Sierpiński space is connected;
* `ConnectedBabelCube.exists_isEmbedding`: the universal embedding.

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

/-- A space absorbing a factor `A` in a product admits an embedding of `A`. -/
theorem exists_isEmbedding_of_prod {C A : Type} [TopologicalSpace C] [TopologicalSpace A]
    [Nonempty C] (e : (C × A) ≃ₜ C) :
    ∃ f : A → C, IsEmbedding f := by
  obtain ⟨c⟩ := ‹Nonempty C›
  exact ⟨fun a ↦ e (c, a), e.isEmbedding.comp (isEmbedding_prodMkRight c)⟩

end BabelCube

namespace ConnectedBabelCube

/-- Every second countable space of cardinality at most the continuum embeds in the connected
Babel cube. -/
theorem exists_isEmbedding (X : Type) [TopologicalSpace X] [SecondCountableTopology X]
    (hX : Cardinal.mk X ≤ Cardinal.continuum) :
    ∃ f : X → ConnectedBabelCube, IsEmbedding f := by
  have := BabelCube.connectedSpace_prop
  obtain ⟨K, hK, g, hg⟩ := BabelCube.exists_isInducing_prop X
  obtain ⟨h⟩ : Nonempty (X ↪ (ℕ → Bool)) := by
    rw [← Cardinal.le_def]
    simpa using hX
  let ι : Bool → BabelCube.Indiscrete 1 := fun b ↦ (finTwoEquiv.symm b : Fin 2)
  have hι : Injective ι := fun a b hab ↦ finTwoEquiv.symm.injective hab
  let q : X → (ℕ → BabelCube.Indiscrete 1) := fun x n ↦ ι (h x n)
  have hq : Injective q := fun x y hxy ↦ h.injective <| funext fun n ↦ hι (congrFun hxy n)
  have hqc : Continuous q := continuous_pi fun n ↦ continuous_of_indiscreteTopology
  have hf : IsEmbedding fun x ↦ (g x, q x) := by
    refine ⟨?_, fun x y hxy ↦ hq (congrArg Prod.snd hxy)⟩
    exact IsInducing.of_comp (hg.continuous.prodMk hqc) continuous_fst
      (f := fun x ↦ (g x, q x)) (g := Prod.fst) hg
  obtain ⟨e₁⟩ := nonempty_homeomorph_prod (K := K) fun _ ↦ Prop
  obtain ⟨e₂⟩ := nonempty_homeomorph_prod (K := ℕ) fun _ ↦ BabelCube.Indiscrete 1
  obtain ⟨u, hu⟩ := BabelCube.exists_isEmbedding_of_prod e₁
  refine ⟨fun x ↦ e₂ (u (g x), q x), ?_⟩
  exact e₂.isEmbedding.comp ((hu.prodMap IsEmbedding.id).comp hf)

/-- A space that embeds in the connected Babel cube is second countable and has at most
continuum many points. -/
theorem secondCountableTopology_and_mk_le_of_isEmbedding {X : Type} [TopologicalSpace X]
    {f : X → ConnectedBabelCube} (hf : IsEmbedding f) :
    SecondCountableTopology X ∧ Cardinal.mk X ≤ Cardinal.continuum := by
  have := secondCountableTopology
  exact ⟨hf.isInducing.secondCountableTopology,
    (Cardinal.mk_le_of_injective hf.injective).trans mk_eq_continuum.le⟩

/-- The spaces that embed in the connected Babel cube are exactly the second-countable spaces
with at most continuum many points. -/
theorem nonempty_isEmbedding_iff (X : Type) [TopologicalSpace X] :
    (∃ f : X → ConnectedBabelCube, IsEmbedding f) ↔
      SecondCountableTopology X ∧ Cardinal.mk X ≤ Cardinal.continuum :=
  ⟨fun ⟨_, hf⟩ ↦ secondCountableTopology_and_mk_le_of_isEmbedding hf,
    fun ⟨_, h⟩ ↦ exists_isEmbedding X h⟩

end ConnectedBabelCube

end TopologyByExample
