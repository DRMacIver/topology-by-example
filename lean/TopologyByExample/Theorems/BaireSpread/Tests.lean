/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireSpread.Escape

/-!
# Iterating the finite selections

Each word codes an open test on families of labels. For the empty word a
point passes if it belongs to one of the exteriors. A longer word first
restricts the family to labels whose exteriors contain that point. A finite
part of this restricted family must meet all the open tests in one class
when evaluated at the remaining word.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Classes

variable (C : Classes X)

/-- The set of points passing the test at a given word. -/
def test (F : Set (Label X)) : List ℕ → Set X
  | [] => ⋃ u ∈ F, ext u
  | n :: w => {x | ∃ H ⊆ F ∩ side x, H.Finite ∧
      ∀ W ∈ C.B n, (test H w ∩ W.val).Nonempty}

theorem test_open (F : Set (Label X)) (w : List ℕ) : IsOpen (C.test F w) := by
  cases w with
  | nil => exact isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_ext _
  | cons n w =>
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro x ⟨H, hh, hf, he⟩
    refine ⟨⋂ u ∈ H, ext u, ?_, hf.isOpen_biInter fun _ _ ↦ open_ext _,
      mem_iInter₂.mpr fun _ hu ↦ (hh hu).2⟩
    intro y hy
    exact ⟨H, fun u hu ↦ ⟨(hh hu).1, mem_iInter₂.mp hy u hu⟩, hf, he⟩

theorem test_mono {F G : Set (Label X)} (h : F ⊆ G) (w : List ℕ) :
    C.test F w ⊆ C.test G w := by
  cases w with
  | nil =>
    intro x hx
    obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨a, h ha, he⟩
  | cons n w =>
    rintro x ⟨H, hh, hf, he⟩
    exact ⟨H, fun _ hu ↦ ⟨h (hh hu).1, (hh hu).2⟩, hf, he⟩

private theorem finite_test (F : Set (Label X)) (w : List ℕ) :
    C.test F w = ⋃ H : {H : Set (Label X) // H.Finite ∧ H ⊆ F}, C.test H.val w := by
  refine Subset.antisymm ?_ (iUnion_subset fun H ↦ C.test_mono H.property.2 w)
  intro x hx
  apply mem_iUnion.mpr
  cases w with
  | nil =>
    obtain ⟨a, ha, he⟩ := mem_iUnion₂.mp hx
    exact ⟨⟨{a}, finite_singleton a, singleton_subset_iff.mpr ha⟩, mem_iUnion₂.mpr ⟨a, rfl, he⟩⟩
  | cons n w =>
    obtain ⟨H, hh, hf, he⟩ := hx
    exact ⟨⟨H, hf, hh.trans inter_subset_left⟩, H, fun _ hu ↦ ⟨hu, (hh hu).2⟩, hf, he⟩

/-- Pass the density requirements for every word. -/
def Good (F : Set (Label X)) : Prop := ∀ w, Dense (C.test F w)

theorem sample [CountableSpread X] (hp : SetTheory.PFA) (F : Set (Label X)) (hg : C.Good F) :
    ∃ S ⊆ F, S.Countable ∧ C.Good S := by
  let I := {H : Set (Label X) // H.Finite ∧ H ⊆ F}
  have h (w : List ℕ) : ∃ S : Set I, S.Countable ∧ Dense (⋃ H ∈ S, C.test H.val w) := by
    refine countable_dense hp (fun H : I ↦ C.test H.val w) (fun H ↦ C.test_open H.val w) ?_
    exact C.finite_test F w ▸ hg w
  choose S hs hd using h
  refine ⟨⋃ w, ⋃ H ∈ S w, H.val,
    iUnion_subset fun _ ↦ iUnion₂_subset fun H _ ↦ H.property.2,
    countable_iUnion fun w ↦ (hs w).biUnion fun H _ ↦ H.property.1.countable, ?_⟩
  intro w
  refine (hd w).mono (iUnion₂_subset fun H hH ↦ C.test_mono ?_ w)
  exact subset_iUnion_of_subset w (subset_iUnion₂_of_subset H hH Subset.rfl)

theorem restrict (F : Set (Label X)) (hg : C.Good F) :
    ∃ D : Set (Set X), D.Countable ∧ (∀ W ∈ D, IsOpen W ∧ Dense W) ∧
      ∀ x ∈ ⋂₀ D, C.Good (F ∩ side x) := by
  refine ⟨range (C.test F), countable_range _, ?_, ?_⟩
  · rintro _ ⟨w, rfl⟩
    exact ⟨C.test_open _ _, hg w⟩
  intro x hx w
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  obtain ⟨n, h⟩ := C.cover ⟨U, ho, hn⟩
  have hm : x ∈ C.test F (n :: w) := mem_sInter.mp hx _ (mem_range_self _)
  obtain ⟨H, hh, _, he⟩ := hm
  obtain ⟨y, hy, hy'⟩ := he _ h
  exact ⟨y, hy', C.test_mono hh _ hy⟩

/-- A finite portion of the family already meets every test in one class. -/
theorem finite_hits [CountableSpread X] [Nonempty X] (hp : SetTheory.PFA)
    {F : Set (Label X)} {w : List ℕ} (hd : Dense (C.test F w)) (n : ℕ) :
    ∃ H ⊆ F, H.Finite ∧ ∀ W ∈ C.B n, (C.test H w ∩ W.val).Nonempty := by
  let I := {H : Set (Label X) // H.Finite ∧ H ⊆ F}
  have heq := C.finite_test F w
  rw [heq] at hd
  obtain ⟨A, ha, he⟩ := C.hit hp n (fun H : I ↦ C.test H.val w)
    (fun H ↦ C.test_open H.val w) hd
  refine ⟨⋃ H ∈ A, H.val, iUnion₂_subset fun H _ ↦ H.property.2,
    ha.biUnion fun H _ ↦ H.property.1, ?_⟩
  intro W hw
  obtain ⟨H, hh, x, hx, hy⟩ := he W hw
  exact ⟨x, C.test_mono (subset_iUnion₂_of_subset H hh Subset.rfl) _ hx, hy⟩

end Classes

end TopologyByExample.BaireSpread
