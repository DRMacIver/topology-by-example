/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireSpread.Families

/-!
# Escape sequences and finite selections from dense unions

When every tail of an escaping sequence of labels has dense union of
exteriors, a generic point belongs to infinitely many of those exteriors.
When there is no escaping sequence, a dual compactness argument gives
finite selections from every family of open sets with dense union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every nonempty open set meets all sufficiently late exteriors. -/
def Escapes (F : Set (Label X)) : Prop :=
  ∃ f : ℕ → Label X, (∀ n, f n ∈ F) ∧
    ∀ W : Label X, ∃ k, ∀ n ≥ k, (W.val ∩ ext (f n)).Nonempty

private theorem separate (U : Set X) (hu : IsOpen U) (a : Label X)
    (h : ¬ (U ∩ a.val).Nonempty) : U ⊆ ext a := by
  intro x hx hc
  exact h (mem_closure_iff.mp hc _ hu hx)

/-- In the absence of a countable cover by families without escaping sequences,
use the existence of an escaping sequence as the selection property. -/
theorem escaping_selection (h : ¬ Covered (fun F : Set (Label X) ↦ ¬ Escapes F)) :
    Nonempty (Selection X) := by
  refine ⟨Escapes, ?_, h, ?_, ?_, ?_⟩
  · rintro a ⟨f, hf, he⟩
    obtain ⟨k, hk⟩ := he a
    obtain ⟨x, hx, hx'⟩ := hk k le_rfl
    rw [show f k = a from hf k] at hx'
    exact hx' (subset_closure hx)
  · rintro _ ⟨f, hf, _⟩
    exact ⟨f 0, hf 0⟩
  · rintro _ ⟨f, hf, he⟩
    exact ⟨range f, range_subset_iff.mpr hf, countable_range _, f, mem_range_self, he⟩
  · rintro _ ⟨f, hf, he⟩
    let V (m : ℕ) := ⋃ n ≥ m, ext (f n)
    refine ⟨range V, countable_range _, ?_, ?_⟩
    · rintro _ ⟨m, rfl⟩
      refine ⟨isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ open_ext _,
        dense_iff_inter_open.mpr ?_⟩
      intro U hu hn
      obtain ⟨k, hk⟩ := he ⟨U, hu, hn⟩
      obtain ⟨x, hx, hy⟩ := hk (max k m) (le_max_left _ _)
      exact ⟨x, hx, mem_iUnion₂.mpr ⟨_, le_max_right k m, hy⟩⟩
    · intro x hx
      have hv (m) : x ∈ V m := mem_sInter.mp hx _ (mem_range_self m)
      choose g hg hge using fun m ↦ mem_iUnion₂.mp (hv m)
      refine ⟨f ∘ g, fun n ↦ ⟨hf _, hge n⟩, ?_⟩
      intro W
      obtain ⟨k, hk⟩ := he W
      exact ⟨k, fun n hn ↦ hk _ (hn.trans (hg n))⟩

/-- A countable sequence of classes, none admitting escaping sequences. -/
structure Classes (X : Type u) [TopologicalSpace X] where
  /-- The classes. -/
  B : ℕ → Set (Label X)
  /-- Each open test is in one of the classes. -/
  cover : ∀ W, ∃ n, W ∈ B n
  /-- Each class excludes escaping sequences. -/
  noEscape : ∀ n, ¬ Escapes (B n)

theorem exists_classes [Nonempty X] (h : Covered (fun F : Set (Label X) ↦ ¬ Escapes F)) :
    Nonempty (Classes X) := by
  obtain ⟨C, hc, he, hu⟩ := h
  obtain ⟨V, hv, _⟩ := hu ⟨univ, isOpen_univ, univ_nonempty⟩
  obtain ⟨B, hb⟩ := hc.exists_eq_range ⟨V, hv⟩
  refine ⟨B, ?_, fun n ↦ he _ (hb.symm ▸ mem_range_self n)⟩
  intro W
  obtain ⟨F, hf, hw⟩ := hu W
  obtain ⟨n, rfl⟩ := hb.subset hf
  exact ⟨n, hw⟩

/-- A finite subfamily already meets every test in a given class. -/
theorem Classes.hit [CountableSpread X] [Nonempty X] (hp : SetTheory.PFA)
    (C : Classes X) (n : ℕ) {ι : Type*} (V : ι → Set X) (ho : ∀ i, IsOpen (V i))
    (hd : Dense (⋃ i, V i)) :
    ∃ H : Set ι, H.Finite ∧ ∀ W ∈ C.B n, ∃ i ∈ H, (V i ∩ W.val).Nonempty := by
  obtain ⟨S, hs, hS⟩ := countable_dense hp V ho hd
  obtain ⟨x, hx⟩ := hS.nonempty
  obtain ⟨i, hi, _⟩ := mem_iUnion₂.mp hx
  obtain ⟨f, hf⟩ := hs.exists_eq_range ⟨i, hi⟩
  by_contra! h
  choose a ha he using fun m : ℕ ↦ h _ ((finite_Iic m).image f)
  refine C.noEscape n ⟨a, ha, ?_⟩
  intro W
  obtain ⟨y, hy, hy'⟩ := dense_iff_inter_open.mp hS W.val W.property.1 W.property.2
  obtain ⟨j, hj, hV⟩ := mem_iUnion₂.mp hy'
  obtain ⟨k, rfl⟩ := hf.subset hj
  refine ⟨k, fun m hm ↦ ⟨y, hy, separate _ (ho _) _ ?_ hV⟩⟩
  exact not_nonempty_iff_eq_empty.mpr (he m _ (mem_image_of_mem f (mem_Iic.mpr hm)))

end TopologyByExample.BaireSpread
