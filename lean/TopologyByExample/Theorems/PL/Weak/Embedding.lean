/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Basic
public import Mathlib.Data.Finset.Preimage
import Mathlib.Tactic.TypeStar

/-!
# Embeddings of weak realizations

An injection on labels that carries faces to faces induces a closed embedding of
realizations, by extending barycentric weights by zero. To test closedness on a target
face, one need only consider the compact part of the source supported on its finite
preimage. The two label types may live in different universes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set Function Topology

namespace WeakRealization

variable {V W : Type*} {K : PreAbstractSimplicialComplex V}
  {L : PreAbstractSimplicialComplex W} (e : V ↪ W) (h : ∀ s ∈ K, s.map e ∈ L)

/-- Extend the weights by zero along an embedding of simplicial complexes. -/
def map (x : WeakRealization K) : WeakRealization L := by
  let f := Function.extend e x.weight 0
  have he (v : V) : f (e v) = x.weight v := e.injective.extend_apply _ _ _
  have hz (w : W) (hw : w ∉ range e) : f w = 0 := Function.extend_apply' _ _ _ hw
  refine ⟨f, ?_, x.support.map e, h _ x.support_mem, ?_, ?_⟩
  · intro w
    by_cases hw : w ∈ range e
    · obtain ⟨v, rfl⟩ := hw
      rw [he]
      exact x.nonneg _
    exact (hz w hw).ge
  · intro w hw
    obtain ⟨v, rfl⟩ : w ∈ range e := by_contra fun hn ↦ hw (hz w hn)
    rw [he] at hw
    exact Finset.mem_map.mpr ⟨v, mem_support.mpr hw, rfl⟩
  · rw [Finset.sum_map]
    simp only [he, sum_support]

@[simp] theorem map_weight (x : WeakRealization K) (v : V) :
    (map e h x).weight (e v) = x.weight v :=
  e.injective.extend_apply _ _ _

theorem map_weight_off (x : WeakRealization K) {w : W} (hw : w ∉ range e) :
    (map e h x).weight w = 0 :=
  Function.extend_apply' _ _ _ hw

@[simp] theorem support_map (x : WeakRealization K) :
    (map e h x).support = x.support.map e := by
  ext w
  by_cases hw : w ∈ range e
  · obtain ⟨v, rfl⟩ := hw
    rw [Finset.mem_map', mem_support, mem_support, map_weight]
  rw [mem_support, map_weight_off e h x hw, Finset.mem_map]
  exact iff_of_false (not_not.mpr rfl) fun ⟨v, _, hv⟩ ↦ hw ⟨v, hv⟩

theorem map_injective : Injective (map e h) := by
  intro x y hxy
  exact ext fun i ↦ by rw [← map_weight e h x i, hxy, map_weight]

theorem continuous_map : Continuous (map e h) := by
  refine continuous_iff.mpr fun s hs ↦ continuous_of_simplex (h s hs) ?_ ?_
  · intro x
    rw [Function.comp_apply, support_map, Finset.map_subset_map]
    exact x.property
  · intro w
    by_cases hw : w ∈ range e
    · obtain ⟨v, rfl⟩ := hw
      exact ((continuous_weight K v).comp (continuous_faceInclusion hs)).congr
        fun y ↦ (map_weight e h _ v).symm
    exact continuous_const.congr fun y ↦ (map_weight_off e h _ hw).symm

theorem preimage_simplex (s : Finset W) :
    map e h ⁻¹' simplex L s = simplex K (s.preimage e e.injective.injOn) := by
  ext x
  change (map e h x).support ⊆ s ↔ x.support ⊆ _
  rw [support_map, Finset.map_subset_iff_subset_preimage]

/-- An injective simplicial map embeds the source as a closed subspace. -/
theorem isClosedEmbedding_map : IsClosedEmbedding (map e h) := by
  refine .of_continuous_injective_isClosedMap (continuous_map e h) (map_injective e h)
    fun A hA ↦ isClosed_iff.mpr fun s _ ↦ ?_
  rw [← image_inter_preimage, preimage_simplex]
  exact (((isCompact_simplex K _).inter_left hA).image (continuous_map e h)).isClosed

/-- The image is the union of the relative interiors indexed by the images of faces. -/
theorem mem_range_map (y : WeakRealization L) :
    y ∈ range (map e h) ↔ ∃ s ∈ K, s.map e = y.support := by
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x.support, x.support_mem, (support_map e h x).symm⟩
  rintro ⟨s, hs, he⟩
  let x : WeakRealization K :=
    ⟨fun i ↦ y.weight (e i), fun i ↦ y.nonneg _, s, hs, by
      intro i hi
      have hmem : e i ∈ y.support := mem_support.mpr hi
      rwa [← he, Finset.mem_map'] at hmem, by
      rw [← Finset.sum_map s e y.weight, he, sum_support]⟩
  refine ⟨x, ext fun w ↦ ?_⟩
  by_cases hw : w ∈ range e
  · obtain ⟨v, rfl⟩ := hw
    exact map_weight e h x v
  rw [map_weight_off e h x hw]
  by_contra hn
  have hmem : w ∈ y.support := mem_support.mpr (Ne.symm hn)
  rw [← he] at hmem
  obtain ⟨v, _, hv⟩ := Finset.mem_map.mp hmem
  exact hw ⟨v, hv⟩

end WeakRealization

end TopologyByExample.PL
