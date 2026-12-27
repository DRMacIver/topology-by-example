/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Data.Set.Card
import Mathlib.Data.Finset.Max

/-!
# Counting components of punctured intervals

We count components as the extended natural cardinality of the family
of subsets of the ambient space. The count is additive on disjoint open
unions and is unchanged under embeddings. In particular deleting a finite
set of size n from an open interval leaves n + 1 components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {A B : Set X}

/-- A connected subset has one component. -/
theorem encard_connectedComponentIn_of_isConnected (hc : IsConnected A) :
    (connectedComponentIn A '' A).encard = 1 := by
  have he : connectedComponentIn A '' A = {A} := by
    obtain ⟨x, hx⟩ := hc.nonempty
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨x, hx, hc.isPreconnected.connectedComponentIn hx⟩)
    rintro _ ⟨y, hy, rfl⟩
    exact hc.isPreconnected.connectedComponentIn hy
  rw [he, encard_singleton]

/-- The count of components is additive on a disjoint open union. -/
theorem encard_connectedComponentIn_union_of_isOpen (ha : IsOpen A) (hb : IsOpen B)
    (hd : Disjoint A B) :
    (connectedComponentIn (A ∪ B) '' (A ∪ B)).encard =
      (connectedComponentIn A '' A).encard + (connectedComponentIn B '' B).encard := by
  have part (U V : Set X) (hu : IsOpen U) (hv : IsOpen V) (h : Disjoint U V) :
      EqOn (connectedComponentIn (U ∪ V)) (connectedComponentIn U) U := by
    intro x hx
    have hx' := mem_connectedComponentIn (mem_union_left V hx)
    exact Subset.antisymm (isPreconnected_connectedComponentIn.subset_connectedComponentIn hx'
      (isPreconnected_connectedComponentIn.subset_left_of_subset_union hu hv h
        (connectedComponentIn_subset _ x) ⟨x, hx', hx⟩))
      (connectedComponentIn_mono _ subset_union_left)
  rw [image_union, (part A B ha hb hd).image_eq, union_comm A B,
    (part B A hb ha hd.symm).image_eq]
  apply encard_union_eq
  rw [disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ ⟨y, _, he⟩
  exact disjoint_left.mp hd hx (connectedComponentIn_subset B y
    (he.symm ▸ mem_connectedComponentIn hx))

/-- An embedding preserves the number of components of any subset. -/
theorem encard_connectedComponentIn_image_of_isEmbedding {f : X → Y}
    (hf : IsEmbedding f) (S : Set X) :
    (connectedComponentIn (f '' S) '' (f '' S)).encard =
      (connectedComponentIn S '' S).encard := by
  have he : EqOn (connectedComponentIn (f '' S) ∘ f) (Set.image f ∘ connectedComponentIn S) S := by
    intro x hx
    let T := connectedComponentIn (f '' S) (f x)
    have him : f '' (S ∩ f ⁻¹' T) = T := by
      rw [image_inter_preimage, inter_eq_self_of_subset_right (connectedComponentIn_subset _ _)]
    have hp : IsPreconnected (S ∩ f ⁻¹' T) :=
      hf.isInducing.isPreconnected_image.mp (by rw [him]; exact isPreconnected_connectedComponentIn)
    refine Subset.antisymm ?_ (hf.continuous.continuousOn.image_connectedComponentIn_subset hx)
    exact him.ge.trans (image_mono (hp.subset_connectedComponentIn
      ⟨hx, mem_connectedComponentIn (mem_image_of_mem f hx)⟩ inter_subset_left))
  rw [← image_comp, he.image_eq, image_comp, hf.injective.image_injective.encard_image]

/-- Removing a finite subset from a nonempty open interval in a linear
continuum increases its number of components by the size of that set. -/
theorem encard_connectedComponentIn_Ioo_sdiff {α : Type*} [TopologicalSpace α]
    [ConditionallyCompleteLinearOrder α] [DenselyOrdered α] [OrderTopology α]
    {a b : α} {F : Set α} (hab : a < b) (hf : F.Finite) (hs : F ⊆ Ioo a b) :
    (connectedComponentIn (Ioo a b \ F) '' (Ioo a b \ F)).encard = F.encard + 1 := by
  classical
  rw [← hf.coe_toFinset] at hs ⊢
  generalize hf.toFinset = T at hs ⊢
  induction T using Finset.induction_on_max generalizing b with
  | empty =>
    rw [Finset.coe_empty, sdiff_empty, encard_empty, zero_add]
    exact encard_connectedComponentIn_of_isConnected (isConnected_Ioo hab)
  | insert c T hmax ih =>
    rw [Finset.coe_insert] at hs ⊢
    have hc := hs (mem_insert c _)
    have hT : (T : Set α) ⊆ Ioo a c :=
      fun x hx ↦ ⟨(hs (mem_insert_of_mem _ hx)).1, hmax x hx⟩
    have he : Ioo a b \ insert c (T : Set α) = (Ioo a c \ (T : Set α)) ∪ Ioo c b := by
      ext x
      constructor
      · rintro ⟨hx, hn⟩
        rcases lt_or_gt_of_ne (show x ≠ c from fun h ↦ hn (Or.inl h)) with h | h
        · exact Or.inl ⟨⟨hx.1, h⟩, fun h ↦ hn (Or.inr h)⟩
        · exact Or.inr ⟨h, hx.2⟩
      · rintro (⟨hx, hn⟩ | hx)
        · exact ⟨⟨hx.1, hx.2.trans hc.2⟩, fun h ↦ hn (h.resolve_left hx.2.ne)⟩
        · exact ⟨⟨hc.1.trans hx.1, hx.2⟩, fun h ↦ hx.1.not_ge
            (hmax x (h.resolve_left hx.1.ne')).le⟩
    have hd : Disjoint (Ioo a c \ (T : Set α)) (Ioo c b) :=
      disjoint_left.mpr (fun _ h h' ↦ lt_asymm h.1.2 h'.1)
    rw [he, encard_connectedComponentIn_union_of_isOpen
      (isOpen_Ioo.sdiff T.finite_toSet.isClosed) isOpen_Ioo hd, ih hc.1 hT,
      encard_connectedComponentIn_of_isConnected (isConnected_Ioo hc.2),
      encard_insert_of_notMem (fun h ↦ lt_irrefl c (hmax c h))]

end TopologyByExample
