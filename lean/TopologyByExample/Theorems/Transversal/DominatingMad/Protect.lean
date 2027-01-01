/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Schedule
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Protecting thinnings throughout the recursion

Any finite subfamily comes from some initial rows and finitely many
stages. Add those stages in increasing order, preserving infinitely
many missed cells at each step.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open TopologyByExample.Alpha.Matrix
open Sparse (Step generators)

variable {f : Index → Step} {a b : Index}

theorem rows_before (f : Index → Step) (a : Index) :
    range row ⊆ family (before f a) := by
  rintro _ ⟨n, rfl⟩
  exact ⟨.inl n, rfl⟩

theorem member_before (f : Index → Step) (h : a < b) :
    (f a).member ∈ family (before f b) :=
  ⟨.inr ⟨a, h⟩, rfl⟩

theorem before_mono (f : Index → Step) (h : a < b) :
    family (before f a) ⊆ family (before f b) := by
  rintro _ ⟨n | i, rfl⟩
  · exact ⟨.inl n, rfl⟩
  exact member_before f (i.property.trans h)

theorem before_subset (f : Index → Step) (a : Index) :
    family (before f a) ⊆ family f := by
  rintro _ ⟨n | i, rfl⟩
  · exact ⟨.inl n, rfl⟩
  exact ⟨.inr i.val, rfl⟩

private theorem missed_stages (h : Valid f)
    (hc : ∀ n, ∃ B ∈ family (before f a), (f a).cells n ⊆ B)
    (he : (f a).member = ∅) (hp : Protected (family (before f a)) (f a).cells)
    {R : Set (Set D)} (hr : R.Finite) (hs : R ⊆ range row) (T : Finset Index) :
    (missed (f a).cells (R ∪ (fun i ↦ (f i).member) '' (T : Set Index))).Infinite := by
  classical
  induction T using Finset.induction_on_max with
  | empty =>
    simpa using hp R hr (hs.trans (rows_before f a))
  | insert b T hb ih =>
    rw [Finset.coe_insert, image_insert_eq, union_insert]
    let C := R ∪ (fun i ↦ (f i).member) '' (T : Set Index)
    have hfin : C.Finite := hr.union (T.finite_toSet.image _)
    have hsub : C ⊆ family (before f b) := by
      refine union_subset (hs.trans (rows_before f b)) ?_
      rintro _ ⟨i, hi, rfl⟩
      exact member_before f (hb i hi)
    rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact hp _ (hfin.insert _) (insert_subset (member_before f hlt)
        (hsub.trans (before_mono f hlt)))
    · rw [he]
      simpa only [missed, sUnion_insert, empty_union] using ih
    have hcov (n) : ∃ B ∈ family (before f b), (f a).cells n ⊆ B := by
      obtain ⟨B, hB, h'⟩ := hc n
      exact ⟨B, before_mono f hgt hB, h'⟩
    exact (h b).choose_spec.2.1 ⟨a, hgt⟩ hcov C hfin hsub ih

/-- Protection at the stage that records the cells implies protection
against all finite unions in the final family. -/
theorem Valid.protect (h : Valid f)
    (hc : ∀ n, ∃ B ∈ family (before f a), (f a).cells n ⊆ B)
    (he : (f a).member = ∅) (hp : Protected (family (before f a)) (f a).cells) :
    Protected (family f) (f a).cells := by
  classical
  intro C hC hsub
  let R := C ∩ range row
  let K := C \ range row
  have hk : K.Finite := hC.sdiff
  have := hk.to_subtype
  have ex (B : K) : ∃ i, (f i).member = B.val := by
    obtain ⟨j | i, h'⟩ := hsub B.property.1
    · exact (B.property.2 ⟨j, h'⟩).elim
    exact ⟨i, h'⟩
  choose e hE using ex
  have hall : C ⊆ R ∪ (fun i ↦ (f i).member) '' range e := by
    intro B hB
    by_cases hrow : B ∈ range row
    · exact .inl ⟨hB, hrow⟩
    let k : K := ⟨B, hB, hrow⟩
    exact .inr ⟨e k, mem_range_self _, hE k⟩
  have ht := missed_stages h hc he hp (hC.inter_of_left (range row)) inter_subset_right
    (finite_range e).toFinset
  rw [Finite.coe_toFinset] at ht
  exact ht.mono fun _ hn ↦ Disjoint.mono_right (sUnion_subset_sUnion hall) hn

end TopologyByExample.Alpha.Transversal.DominatingMad
