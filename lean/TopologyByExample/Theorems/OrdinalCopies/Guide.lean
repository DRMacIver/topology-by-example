/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Support

/-!
# Ordinal-copy data from countable closures

A maximal family whose finite intersections of countable closures
are nonempty provides the large sets for the forcing. We record both
finite intersections and countable witnesses for closure. Thus each
trace arising in the forcing is an intersection of closures of a
countable family of countable sets directed downwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

universe u

variable {Y : Type u} [TopologicalSpace Y]

/-- The selection hypothesis is needed only on intersections of closures
of countably many nonempty countable sets directed downwards. -/
def TraceTests (R : Y → Y → Prop) : Prop :=
  ∀ L : Set (Set Y), L.Countable → L.Nonempty → (∀ A ∈ L, A.Countable ∧ A.Nonempty) →
    DirectedOn (· ⊇ ·) L → Tests R (⋂ A ∈ L, closure A)

/-- The countable closure of a subset of a topological space. -/
def omegaCl (A : Set Y) := {y | ∃ B ⊆ A, B.Countable ∧ y ∈ closure B}

theorem subset_omegaCl (A : Set Y) : A ⊆ omegaCl A :=
  fun y hy ↦ ⟨{y}, singleton_subset_iff.mpr hy, countable_singleton _,
    subset_closure (mem_singleton y)⟩

theorem omegaCl_closed (A : Set Y) {B : Set Y} (hs : B ⊆ omegaCl A) (hc : B.Countable) :
    closure B ⊆ omegaCl A := by
  choose S hS hcS hx using fun y (hy : y ∈ B) ↦ hs hy
  let C := ⋃ y, ⋃ hy : y ∈ B, S y hy
  have hsub : C ⊆ A := iUnion₂_subset hS
  have hcount : C.Countable := hc.biUnion hcS
  have hcl : closure B ⊆ closure C := by
    apply closure_minimal _ isClosed_closure
    exact fun y hy ↦ closure_mono (subset_iUnion₂_of_subset y hy Subset.rfl) (hx y hy)
  exact fun _ h ↦ ⟨C, hsub, hcount, hcl h⟩

/-- Intersection of the countable closures of the given family. -/
def merged (C : Set (Set Y)) := ⋂ A ∈ C, omegaCl A

/-- Finite intersections of the countable closures are nonempty. -/
def Centered (F : Set (Set Y)) : Prop :=
  ∀ C ⊆ F, C.Finite → (merged C).Nonempty

theorem maximize {B : Set (Set Y)} (hb : Centered B) :
    ∃ F, B ⊆ F ∧ Maximal Centered F := by
  refine zorn_subset_nonempty {F | Centered F} ?_ B hb
  intro c hc hch hn
  refine ⟨⋃₀ c, ?_, fun _ h ↦ subset_sUnion_of_mem h⟩
  intro C hC hf
  obtain ⟨D, hd, hs⟩ := hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hf hC
  exact (show Centered D from hc hd) C hs hf

theorem merge_mem {F : Set (Set Y)} (hf : Maximal Centered F)
    {C : Set (Set Y)} (hs : C ⊆ F) (hc : C.Finite) : merged C ∈ F := by
  have h : Centered (insert (merged C) F) := by
    intro E he hE
    obtain ⟨y, hy⟩ := hf.1 _ (union_subset hs (inter_subset_right (s := E)))
      (hc.union (hE.inter_of_left F))
    refine ⟨y, mem_iInter₂.mpr ?_⟩
    intro A hA
    rcases he hA with rfl | hm
    · exact subset_omegaCl _ (mem_iInter₂.mpr fun B hb ↦ mem_iInter₂.mp hy B (Or.inl hb))
    · exact mem_iInter₂.mp hy A (Or.inr ⟨hA, hm⟩)
  exact hf.2 h (subset_insert _ _) (mem_insert _ _)

theorem exists_tester {F : Set (Set Y)} (hf : Maximal Centered F) (A : Set Y) :
    ∃ B ∈ F, (A ∈ F → B = A) ∧
      (A ∉ F → ∀ s ⊆ B, s.Countable → Disjoint A (closure s)) := by
  by_cases ha : A ∈ F
  · exact ⟨A, ha, fun _ ↦ rfl, fun h ↦ (h ha).elim⟩
  have hn : ¬ Centered (insert A F) :=
    fun h ↦ ha (hf.2 h (subset_insert _ _) (mem_insert _ _))
  unfold Centered at hn
  push Not at hn
  obtain ⟨C, hs, hc, hbad⟩ := hn
  have hc' := hc.inter_of_left F
  refine ⟨merged (C ∩ F), merge_mem hf inter_subset_right hc', fun h ↦ (ha h).elim, ?_⟩
  intro _ s hsub hcount
  refine disjoint_left.mpr fun y hyA hy ↦ ?_
  have hym : y ∈ merged C := by
    refine mem_iInter₂.mpr fun B hb ↦ ?_
    rcases hs hb with rfl | hm
    · exact subset_omegaCl _ hyA
    · exact omegaCl_closed B
        (fun _ h ↦ mem_iInter₂.mp (hsub h) B ⟨hb, hm⟩) hcount hy
  exact (show (merged C).Nonempty from ⟨y, hym⟩).ne_empty hbad

theorem fill_witness (A : Set Y) (y : Y) :
    ∃ s ⊆ A, s.Countable ∧ (y ∈ omegaCl A → y ∈ closure s) := by
  by_cases h : y ∈ omegaCl A
  · obtain ⟨s, hs, hc, hy⟩ := h
    exact ⟨s, hs, hc, fun _ ↦ hy⟩
  · exact ⟨∅, empty_subset _, countable_empty, fun hy ↦ (h hy).elim⟩

theorem samples_exist {F : Set (Set Y)} (hf : Centered F) (C : Set (Set Y)) :
    ∃ s : Set Y, s.Countable ∧ (C.Finite → C ⊆ F → ∃ y, ∀ A ∈ C, y ∈ closure (A ∩ s)) := by
  by_cases h : C.Finite ∧ C ⊆ F
  · obtain ⟨y, hy⟩ := hf C h.2 h.1
    choose t ht hc hm using fun A (ha : A ∈ C) ↦ mem_iInter₂.mp hy A ha
    refine ⟨⋃ A, ⋃ ha : A ∈ C, t A ha, h.1.countable.biUnion hc, fun _ _ ↦ ⟨y, ?_⟩⟩
    exact fun A ha ↦ closure_mono (subset_inter (ht A ha)
      (subset_iUnion₂_of_subset A ha Subset.rfl)) (hm A ha)
  · exact ⟨∅, countable_empty, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

theorem traces {R : Y → Y → Prop} (ht : TraceTests R)
    {S : Set Y} (hc : S.Countable) {B : Set (Set Y)} (hb : B.Countable) (hn : B.Nonempty)
    (hmeet : ∀ A ∈ B, (A ∩ S).Nonempty)
    (hm : ∀ C ⊆ B, C.Finite → merged C ∈ B)
    (hf : ∀ A ∈ B, ∀ y ∈ S, y ∈ omegaCl A → y ∈ closure (A ∩ S)) :
    Tests R (⋂ A ∈ B, closure (A ∩ S)) := by
  let f := fun A : Set Y ↦ omegaCl A ∩ S
  have heq : (⋂ A ∈ f '' B, closure A) = ⋂ A ∈ B, closure (A ∩ S) := by
    rw [biInter_image]
    refine iInter₂_congr fun A hA ↦ ?_
    exact Subset.antisymm (closure_minimal (fun y hy ↦ hf _ hA y hy.2 hy.1) isClosed_closure)
      (closure_mono (inter_subset_inter_left S (subset_omegaCl A)))
  rw [← heq]
  refine ht _ (hb.image f) (hn.image f) ?_ ?_
  · rintro _ ⟨A, ha, rfl⟩
    exact ⟨hc.mono inter_subset_right,
      (hmeet A ha).mono (inter_subset_inter_left _ (subset_omegaCl A))⟩
  · rintro _ ⟨A, ha, rfl⟩ _ ⟨C, hc, rfl⟩
    have hh := hm {A, C} (insert_subset ha (singleton_subset_iff.mpr hc))
      ((finite_singleton C).insert A)
    have hsub (D) (hD : D ∈ ({A, C} : Set (Set Y))) : f (merged {A, C}) ⊆ f D := by
      refine inter_subset_inter_left _ ?_
      rintro y ⟨s, hs, hcnt, hy⟩
      exact omegaCl_closed D (fun _ h ↦ mem_iInter₂.mp (hs h) D hD) hcnt hy
    exact ⟨_, mem_image_of_mem f hh, hsub A (mem_insert _ _), hsub C (mem_insert_of_mem _ rfl)⟩

/-- Build the forcing data extending any prescribed family of sets with
the finite intersection property and no common adherent point. -/
theorem guide_exists {Y : Type} [TopologicalSpace Y] {R : Y → Y → Prop} (ht : TraceTests R)
    {B : Set (Set Y)} (hb : Centered B) (A : Y → Set Y)
    (ha' : ∀ y, A y ∈ B) (hx : ∀ y, y ∉ closure (A y)) :
    ∃ D : Guide Y, B ⊆ D.large ∧ D.rel = R ∧ D.away = A := by
  obtain ⟨F, hs, hf⟩ := maximize hb
  choose T hT he hm using exists_tester hf
  choose fill hf₁ hf₂ hf₃ using (fill_witness (Y := Y))
  choose pick hpc hp using samples_exist hf.1
  refine ⟨{ large := F, test := T, test_mem := hT, test_eq := he, misses := hm
            pick := pick, count_pick := fun C _ _ ↦ hpc C, sample := hp
            away := A, away_mem := fun y ↦ hs (ha' y), away_miss := hx
            rel := R, merge := merged, merge_mem := fun _ h h' ↦ merge_mem hf h' h
            fill := fill, fill_count := hf₂, tests := ?_ }, hs, rfl, rfl⟩
  intro _ S hc L hl hcnt hn hsm hsf
  refine traces ht hc hcnt hn ?_ (fun C h h' ↦ (hsm C h h').2) ?_
  · intro D hD
    have hsub := singleton_subset_iff.mpr hD
    obtain ⟨y, hy⟩ := hp {D} (finite_singleton _) (hsub.trans hl)
    have hh : y ∈ closure (D ∩ S) := closure_mono
      (inter_subset_inter_right _ (hsm _ hsub (finite_singleton _)).1)
      (hy D (mem_singleton _))
    exact not_not.mp fun h ↦ by simp [(not_nonempty_iff_eq_empty.mp h)] at hh
  · intro D hD y hy hz
    exact closure_mono (subset_inter (hf₁ D y) (hsf D hD y hy)) (hf₃ D y hz)

end TopologyByExample.OrdinalCopies
