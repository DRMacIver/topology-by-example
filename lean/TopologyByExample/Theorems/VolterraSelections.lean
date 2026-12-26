/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.LocallyFinite
import Mathlib.Tactic.TypeStar

/-!
# Locally finite selections of Gδ points

A point-finite family of open sets allows one to take the union of Gδ sets
inside the respective members. Local finiteness also allows unions of nowhere
dense sets. In particular, selecting Gδ points from a locally finite family
in a meagre space produces a nowhere dense Gδ set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.VolterraSelections

variable {X ι : Type*} [TopologicalSpace X]

/-- Gδ sets in a point-finite family of open sets have Gδ union. -/
theorem isGδ_iUnion {U A : ι → Set X} (ho : ∀ i, IsOpen (U i))
    (hf : ∀ x, {i | x ∈ U i}.Finite) (hs : ∀ i, A i ⊆ U i) (hg : ∀ i, IsGδ (A i)) :
    IsGδ (⋃ i, A i) := by
  choose W hw he using fun i ↦ (hg i).eq_iInter_nat
  let V (i : ι) (n : ℕ) := U i ∩ ⋂ m : Fin (n + 1), W i m
  have hv (i n) : IsOpen (V i n) :=
    (ho i).inter (isOpen_iInter_of_finite fun m ↦ hw i m)
  suffices (⋃ i, A i) = ⋂ n, ⋃ i, V i n by
    rw [this]
    exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion fun i ↦ hv i n
  ext x
  constructor
  · intro hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    refine mem_iInter.mpr fun n ↦ mem_iUnion.mpr ⟨i, hs i hi, mem_iInter.mpr fun m ↦ ?_⟩
    rw [he i] at hi
    exact mem_iInter.mp hi m
  intro hx
  by_contra hn
  have hex (i) : ∃ m, x ∉ W i m := by
    by_contra! h
    exact hn (mem_iUnion.mpr ⟨i, (he i).symm ▸ mem_iInter.mpr h⟩)
  choose m hm using hex
  obtain ⟨n, hn⟩ := ((hf x).image m).bddAbove
  obtain ⟨i, hi, hi'⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
  exact hm i (mem_iInter.mp hi' ⟨m i, Nat.lt_succ_of_le (hn (mem_image_of_mem _ hi))⟩)

/-- A locally finite union of nowhere dense sets is nowhere dense. -/
theorem nowhereDense_iUnion {A : ι → Set X} (hl : LocallyFinite A)
    (ha : ∀ i, IsNowhereDense (A i)) : IsNowhereDense (⋃ i, A i) := by
  rw [IsNowhereDense, hl.closure_iUnion]
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨U, hu, hf⟩ := hl.closure x
  let I := {i | (closure (A i) ∩ U).Nonempty}
  have : Finite I := hf.to_subtype
  have hn : IsNowhereDense (⋃ i : I, closure (A i)) :=
    IsNowhereDense.iUnion fun i ↦ (ha i).closure
  have hi : x ∈ interior (closure (⋃ i : I, closure (A i))) := by
    refine mem_interior_iff_mem_nhds.mpr (mem_of_superset
      (inter_mem (mem_interior_iff_mem_nhds.mp hx) hu) ?_)
    rintro y ⟨hy, hyu⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact subset_closure (mem_iUnion.mpr ⟨⟨i, y, hi, hyu⟩, hi⟩)
  rw [hn] at hi
  exact hi

/-- Select a nowhere dense Gδ set meeting every member of a locally finite family
of nonempty open sets and avoiding a prescribed nowhere dense set. -/
theorem select {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U ∧ U.Nonempty)
    (hl : LocallyFinite (fun b : B ↦ (b : Set X)))
    (hg : Dense {x : X | IsGδ ({x} : Set X)}) (hn : ∀ x : X, IsNowhereDense ({x} : Set X))
    {T : Set X} (ht : IsNowhereDense T) :
    ∃ A : Set X, IsGδ A ∧ IsNowhereDense A ∧ Disjoint A T ∧
      ∀ U ∈ B, (U ∩ A).Nonempty := by
  have hd : Dense (closure T)ᶜ := interior_eq_empty_iff_dense_compl.mp ht
  have H (i : B) : ∃ x ∈ (i : Set X), x ∉ closure T ∧ IsGδ ({x} : Set X) := by
    obtain ⟨hio, hin⟩ := ho _ i.property
    obtain ⟨x, ⟨hi, hit⟩, hgx⟩ := hg.inter_open_nonempty _
      (hio.inter isClosed_closure.isOpen_compl) (hd.inter_open_nonempty _ hio hin)
    exact ⟨x, hi, hit, hgx⟩
  choose p hp ht hg using H
  have hs (i : B) : ({p i} : Set X) ⊆ i := singleton_subset_iff.mpr (hp i)
  refine ⟨range p, ?_, ?_, ?_, fun U hu ↦ ⟨_, hp ⟨U, hu⟩, mem_range_self _⟩⟩
  · rw [← iUnion_singleton_eq_range]
    exact isGδ_iUnion (fun i ↦ (ho _ i.property).1) hl.point_finite hs hg
  · rw [← iUnion_singleton_eq_range]
    exact nowhereDense_iUnion (hl.subset hs) fun _ ↦ hn _
  refine disjoint_left.mpr ?_
  rintro _ ⟨i, rfl⟩ hi
  exact ht i (subset_closure hi)

end TopologyByExample.VolterraSelections
