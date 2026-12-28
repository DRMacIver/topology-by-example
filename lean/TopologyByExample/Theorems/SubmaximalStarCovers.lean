/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedSets
public import TopologyByExample.Theorems.SubmaximalFiltered
import all TopologyByExample.Theorems.SubmaximalFiltered
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Strong star selections in crowded open subspaces

In a submaximal space each infinite set of nonisolated points
contains a closed discrete set of the same size. In a crowded
open set of least possible size one can assign these points
neighbourhoods so that the indices hit by a single point form
a nowhere dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.SubmaximalSpace

variable {X : Type*} [TopologicalSpace X]

/-- A full-size closed discrete subset of an infinite set of nonisolated points. -/
theorem discrete_image (h : SubmaximalSpace X) {V : Set X}
    (hi : V.Infinite) (hn : ∀ x ∈ V, ¬ IsOpen ({x} : Set X)) :
    ∃ f : V → V, Injective f ∧ IsClosed (range (Subtype.val ∘ f)) ∧
      IsDiscrete (range (Subtype.val ∘ f)) := by
  have : Infinite V := hi.to_subtype
  obtain ⟨e⟩ : Nonempty (V × V ≃ V) := Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.lift_id]
    exact Cardinal.mul_eq_self (Cardinal.aleph0_le_mk V))
  let a (i j : V) : X := e (i, j)
  have key {i j k l : V} (h : a i j = a k l) : (i, j) = (k, l) :=
    e.injective (Subtype.ext h)
  by_cases hh : ∀ i, (interior (range (a i))).Nonempty
  · choose x hx using hh
    choose j hj using fun i ↦ interior_subset (hx i)
    let f (i : V) := e (i, j i)
    have hf : Injective f := fun _ _ he ↦ congrArg Prod.fst (e.injective he)
    let D := range (Subtype.val ∘ f)
    have hd : IsDiscrete D := by
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro _ ⟨i, rfl⟩
      have hu : (f i).val ∈ interior (range (a i)) :=
        (show (f i).val = x i from hj i).symm ▸ hx i
      refine ⟨_, isOpen_interior, Subset.antisymm ?_
        (singleton_subset_iff.mpr ⟨hu, mem_range_self i⟩)⟩
      rintro _ ⟨hy, k, rfl⟩
      obtain ⟨l, hl⟩ := interior_subset hy
      have he : i = k := congrArg Prod.fst (key (show a i l = a k (j k) from hl))
      exact (congrArg (Subtype.val ∘ f) he).symm
    have : TDSpace X := h.tHalf.td
    exact ⟨f, hf, h.nodec.closed_of_discrete hd
      (forall_mem_range.mpr fun i ↦ hn _ (f i).property), hd⟩
  push Not at hh
  obtain ⟨i, hi⟩ := hh
  have hc := iff_empty_interior.mp h _ hi
  have hd := NodecSpace.iff_discrete.mp h.nodec _ (hc.isNowhereDense_iff.mpr hi)
  exact ⟨fun j ↦ e (i, j), fun _ _ he ↦ congrArg Prod.snd (e.injective he), hc, hd⟩

/-- A nonempty open set of nonisolated points contains an open set
covered by as many nowhere dense subsets as the point selection allows. -/
theorem open_subset_covered_by_nowhere_dense (h : SubmaximalSpace X) {b : ClosureCoverSize}
    (hs : StarCover.PointStar b X) {U : Set X} (hu : IsOpen U) (hne : U.Nonempty)
    (hn : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) :
    ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ ∃ A : Set V, b.Small A ∧
      ∃ E : A → Set X, (∀ i, IsNowhereDense (E i)) ∧ V ⊆ ⋃ i, E i := by
  let S := {κ | ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ #V = κ}
  have hS : S.Nonempty := ⟨#U, U, Subset.rfl, hu, hne, rfl⟩
  obtain ⟨V, hv, ho, hvn, he⟩ := csInf_mem hS
  have hi : V.Infinite := by
    intro hf
    obtain ⟨x, hx⟩ := hvn
    have hc := h.closed_of_finite (show (V \ {x}).Finite from hf.sdiff)
      fun y hy ↦ hn y (hv hy.1)
    have heq : V \ (V \ {x}) = {x} := by
      rw [sdiff_sdiff_right_self, inter_eq_right.mpr (singleton_subset_iff.mpr hx)]
    exact hn _ (hv hx) (heq ▸ ho.sdiff hc)
  have small {A : Set V} (ha : #A < #V) :
      IsClosed (Subtype.val '' A) ∧ IsNowhereDense (Subtype.val '' A) := by
    have ht : interior (Subtype.val '' A) = ∅ := by
      refine not_nonempty_iff_eq_empty.mp fun hh ↦ ?_
      have hsub : interior (Subtype.val '' A) ⊆ U := by
        intro x hx
        obtain ⟨i, _, rfl⟩ := interior_subset hx
        exact hv i.property
      have hm : #(interior (Subtype.val '' A)) ∈ S := ⟨_, hsub, isOpen_interior, hh, rfl⟩
      exact ha.not_ge ((he.le.trans (csInf_le (OrderBot.bddBelow S) hm)).trans
        ((mk_le_mk_of_subset interior_subset).trans mk_image_le))
    have hc := iff_empty_interior.mp h _ ht
    exact ⟨hc, hc.isNowhereDense_iff.mpr ht⟩
  obtain ⟨f, hf, hc, hd⟩ := h.discrete_image hi fun x hx ↦ hn x (hv hx)
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt V
  let W (i : V) := V \ (Subtype.val '' Iio (f i))
  have hw (i) : IsOpen (W i) := ho.sdiff (small (mk_Iio_lt (f i) hord)).1
  have hm (i) : (f i).val ∈ W i := by
    refine ⟨(f i).property, ?_⟩
    rintro ⟨j, hj, he⟩
    exact (ne_of_lt hj) (Subtype.ext he)
  obtain ⟨T, ht, hit⟩ := StarCover.PointStar.hit_discrete hs hc hd
    (Subtype.val_injective.comp hf) (fun i ↦ mem_range_self i) W hw hm
  let A := (Subtype.val : V → X) ⁻¹' T
  have ha : b.Small A := by
    cases b
    · exact (show T.Finite from ht).preimage Subtype.val_injective.injOn
    · exact (show T.Countable from ht).preimage Subtype.val_injective
  let E (a : A) := Subtype.val '' (f ⁻¹' Iic a.val)
  refine ⟨V, hv, ho, hvn, A, ha, E, fun a ↦ (small ?_).2, ?_⟩
  · exact (mk_preimage_of_injective _ _ hf).trans_lt
      (mk_Iic_lt a.val hord (aleph0_le_mk_set.mpr hi))
  intro x hx
  let i : V := ⟨x, hx⟩
  obtain ⟨y, hy, hW⟩ := hit i
  let a : A := ⟨⟨y, hW.1⟩, hy⟩
  refine mem_iUnion.mpr ⟨a, i, ?_, rfl⟩
  exact le_of_not_gt fun hg ↦ hW.2 ⟨a.val, hg, rfl⟩

end TopologyByExample.SubmaximalSpace
