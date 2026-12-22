/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Local
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Spaces.Zigzag.Cover
import TopologyByExample.Theorems.LeafBundle002
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Local contractions in a chain of mapping cylinders

A star over a vertex neighbourhood projects to that neighbourhood by the
two attaching maps. Each point specialises to its projection in the vertex,
so stars over contractible sets are contractible. The same stars and edge
charts transfer second countability from the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Zigzag

variable {X : Type} [TopologicalSpace X] (f : C(X, X))

private def vertexStar (i : ℤ) (U : Set X) : Set (Zigzag f) := {z | match z with
  | v j x => j = i ∧ x ∈ U
  | e j x => j = i ∧ x ∈ U ∨ j + 1 = i ∧ f x ∈ U}

private theorem vertexStar_open (i : ℤ) {U : Set X} (hu : IsOpen U) :
    IsOpen (vertexStar f i U) := vertex_set_open f i hu

private theorem vertexStar_point (i : ℤ) (U : Set X) (z : vertexStar f i U) :
    ∃ x : U, z.val ⤳ v i x.val ∧ ∀ V : Set X, z.val ∈ vertexStar f i V ↔ x.val ∈ V := by
  rcases z with ⟨⟨j, x⟩ | ⟨j, x⟩, h⟩
  · change j = i ∧ x ∈ U at h
    obtain ⟨rfl, hx⟩ := h
    exact ⟨⟨x, hx⟩, specializes_rfl, fun _ ↦ and_iff_right rfl⟩
  change j = i ∧ x ∈ U ∨ j + 1 = i ∧ f x ∈ U at h
  rcases h with ⟨rfl, hx⟩ | ⟨rfl, hx⟩
  · exact ⟨⟨x, hx⟩, left f j x, fun V ↦ by simp [vertexStar]⟩
  exact ⟨⟨f x, hx⟩, right f j x, fun V ↦ by simp [vertexStar]⟩

private theorem vertexStar_sub {i : ℤ} {U : Set X} {W : Set (Zigzag f)}
    (hs : U ⊆ v i ⁻¹' W) (ho : IsOpen W) : vertexStar f i U ⊆ W := by
  intro z hz
  obtain ⟨x, h, _⟩ := vertexStar_point f i U ⟨z, hz⟩
  exact h.mem_open ho (hs x.property)

private theorem vertexStar_contractible (i : ℤ) {U : Set X} (hc : ContractibleSpace U) :
    ContractibleSpace (vertexStar f i U) := by
  choose p hp he using vertexStar_point f i U
  have h : Continuous (fun z ↦ (p z).val) := by
    refine continuous_def.mpr fun V hv ↦ ?_
    rw [show (fun z ↦ (p z).val) ⁻¹' V = Subtype.val ⁻¹' vertexStar f i V from
      Set.ext fun z ↦ (he z V).symm]
    exact (vertexStar_open f i hv).preimage continuous_subtypeVal
  let r : C(vertexStar f i U, U) := ⟨p, h.subtype_mk _⟩
  let t : C(U, vertexStar f i U) := ⟨fun x ↦ ⟨v i x.val, rfl, x.property⟩,
    ((continuous_v f i).comp continuous_subtypeVal).subtype_mk _⟩
  have ht : (ContinuousMap.id _).Homotopic (t.comp r) :=
    SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (hp z)
  obtain ⟨y, hy⟩ := ((id_nullhomotopic U).comp_left r).comp_right t
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨y, ht.trans hy⟩

/-- Vertex stars and open edge charts transfer a basis of open contractible sets. -/
theorem localContractible_of_fibre (h : LocalHomotopy.LocalContractible X) :
    LocalHomotopy.LocalContractible (Zigzag f) := by
  intro z W hw
  obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hw
  cases z with
  | v i x =>
    obtain ⟨V, hv, hvo, hs, hc⟩ := h x _ ((ho.1 i).mem_nhds hz)
    have hV := vertexStar_open f i hvo
    exact ⟨_, hV.mem_nhds ⟨rfl, mem_of_mem_nhds hv⟩, hV, (vertexStar_sub f hs ho).trans hu,
      vertexStar_contractible f i hc⟩
  | e i x =>
    obtain ⟨V, hv, hvo, hs, hc⟩ := h x _ ((ho.2.1 i).mem_nhds hz)
    have he := openEmbedding_e f i
    exact ⟨_, he.isOpenMap.image_mem_nhds hv, he.isOpenMap _ hvo,
      (image_subset_iff.mpr hs).trans hu,
      (he.isEmbedding.homeomorphImage _).contractibleSpace_iff.mp hc⟩

/-- The stars and the edge images of a countable fibre basis give a countable basis. -/
theorem secondCountable_of_fibre [SecondCountableTopology X] :
    SecondCountableTopology (Zigzag f) := by
  let B := countableBasis X
  have hb := isBasis_countableBasis X
  have hc : B.Countable := countable_countableBasis X
  let A := ⋃ i : ℤ, vertexStar f i '' B ∪ (fun U ↦ (e i : X → Zigzag f) '' U) '' B
  have ha : A.Countable := countable_iUnion fun _ ↦ (hc.image _).union (hc.image _)
  refine IsTopologicalBasis.secondCountableTopology ?_ ha
  apply isTopologicalBasis_of_isOpen_of_nhds
  · intro U hu
    obtain ⟨i, ⟨V, hV, rfl⟩ | ⟨V, hV, rfl⟩⟩ := mem_iUnion.mp hu
    · exact vertexStar_open f i (hb.isOpen hV)
    exact (openEmbedding_e f i).isOpenMap _ (hb.isOpen hV)
  rintro (⟨i, x⟩ | ⟨i, x⟩) U hx ho
  · obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
      (show x ∈ v i ⁻¹' U from hx) (ho.1 i)
    exact ⟨_, mem_iUnion.mpr ⟨i, Or.inl (mem_image_of_mem _ hv)⟩, ⟨rfl, hm⟩,
      vertexStar_sub f hs ho⟩
  obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ e i ⁻¹' U from hx) (ho.2.1 i)
  exact ⟨_, mem_iUnion.mpr ⟨i, Or.inr (mem_image_of_mem _ hv)⟩,
    mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩

/-- Open arcs in the circles give contractible neighbourhoods throughout the chain. -/
theorem circle_localContractible : LocalHomotopy.LocalContractible (Zigzag sq) :=
  localContractible_of_fibre sq SatV3.circle_localContractible

/-- The chain of circles is second countable. -/
theorem circle_secondCountable : SecondCountableTopology (Zigzag sq) :=
  secondCountable_of_fibre sq

end TopologyByExample.Zigzag
