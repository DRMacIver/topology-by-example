/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Order
public import TopologyByExample.Theorems.PL.Weak.Relabel
import Mathlib.Tactic.TypeStar

/-!
# Restriction of flags to finite label sets

Restricting the label type of a simplicial complex embeds both the realization and
the realization of its face order as closed subspaces. The finite restrictions suffice
to contain every weighted flag, and any two weighted flags simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Function Set Topology

namespace Subdivision

variable {V W : Type*} {K : PreAbstractSimplicialComplex V} {L : PreAbstractSimplicialComplex W}

/-- The face order embedding associated to an injective simplicial map. -/
def faceMap (e : V ↪ W) (h : ∀ s ∈ K, s.map e ∈ L) : K.faces ↪o L.faces where
  toFun s := ⟨s.val.map e, h _ s.property⟩
  inj' _ _ he := Subtype.ext (Finset.map_injective e (congrArg Subtype.val he))
  map_rel_iff' := Finset.map_subset_map

@[simp] theorem faceMap_val (e : V ↪ W) (h : ∀ s ∈ K, s.map e ∈ L) (s : K.faces) :
    (faceMap e h s).val = s.val.map e := rfl

open Classical in
/-- The original labels of a finite set of faces. -/
def labels (t : Finset K.faces) : Finset V := t.biUnion Subtype.val

theorem subset_labels {t : Finset K.faces} {p : K.faces} (hp : p ∈ t) : p.val ⊆ labels t := by
  classical
  exact fun _ hi ↦ Finset.mem_biUnion.mpr ⟨p, hp, hi⟩

variable (K) (s : Finset V)

/-- The inclusion of a finite set into the ambient label type. -/
def labelInclusion (s : Finset V) : ↥s ↪ V := Embedding.subtype (· ∈ s)

theorem range_labelInclusion : range (labelInclusion s) = s := by
  ext v
  exact ⟨by rintro ⟨i, rfl⟩; exact i.property, fun h ↦ ⟨⟨v, h⟩, rfl⟩⟩

/-- The finite full subcomplex on a finite label set. -/
abbrev part := reindex K (labelInclusion s)

/-- The embedding of the realization of a finite full subcomplex. -/
def partMap : WeakRealization (part K s) → WeakRealization K :=
  WeakRealization.reindexMap K (labelInclusion s)

theorem isClosedEmbedding_partMap : IsClosedEmbedding (partMap K s) :=
  WeakRealization.isClosedEmbedding_map (labelInclusion s) (fun _ hs ↦ mem_reindex.mp hs)

theorem mem_range_partMap (x : WeakRealization K) :
    x ∈ range (partMap K s) ↔ x.support ⊆ s := by
  rw [partMap, WeakRealization.mem_range_reindexMap, range_labelInclusion, Finset.coe_subset]

/-- The inclusion on face orders of a finite full subcomplex. -/
def partFaces : (part K s).faces ↪o K.faces :=
  faceMap (labelInclusion s) fun _ hs ↦ mem_reindex.mp hs

theorem mem_range_partFaces (p : K.faces) :
    p ∈ range (partFaces K s) ↔ p.val ⊆ s := by
  constructor
  · rintro ⟨q, rfl⟩
    change q.val.map (labelInclusion s) ⊆ s
    intro v hv
    obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hv
    exact i.property
  intro hp
  let e := labelInclusion s
  let t := p.val.preimage e e.injective.injOn
  have he : t.map e = p.val := by
    apply Finset.coe_injective
    dsimp only [t]
    rw [Finset.coe_map, Finset.coe_preimage]
    apply image_preimage_eq_of_subset
    rw [show range e = ↑s from range_labelInclusion s]
    exact hp
  exact ⟨⟨t, mem_reindex.mpr (he.symm ▸ p.property)⟩, Subtype.ext he⟩

/-- The embedding of the weighted flags in a finite full subcomplex. -/
def flagMap : OrderSpace (part K s).faces → OrderSpace K.faces := OrderSpace.map (partFaces K s)

theorem isClosedEmbedding_flagMap : IsClosedEmbedding (flagMap K s) :=
  OrderSpace.isClosedEmbedding_map _

theorem mem_range_flagMap (x : OrderSpace K.faces) :
    x ∈ range (flagMap K s) ↔ ∀ p ∈ x.support, p.val ⊆ s := by
  rw [flagMap, OrderSpace.mem_range_map]
  exact ⟨fun h p hp ↦ (mem_range_partFaces K s p).mp (h hp),
    fun h p hp ↦ (mem_range_partFaces K s p).mpr (h p hp)⟩

theorem mem_range_flagMap_labels (x : OrderSpace K.faces) :
    x ∈ range (flagMap K (labels x.support)) :=
  (mem_range_flagMap _ _ x).mpr fun _ hp ↦ subset_labels hp

theorem exists_common_restriction (x y : OrderSpace K.faces) :
    ∃ s : Finset V, x ∈ range (flagMap K s) ∧ y ∈ range (flagMap K s) := by
  classical
  exact ⟨labels x.support ∪ labels y.support,
    (mem_range_flagMap _ _ x).mpr fun _ hp ↦ (subset_labels hp).trans Finset.subset_union_left,
    (mem_range_flagMap _ _ y).mpr fun _ hp ↦ (subset_labels hp).trans Finset.subset_union_right⟩

end Subdivision

end TopologyByExample.PL
