/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Regular

/-!
# Noetherian families and outer bases

We use the maximal-element formulation of the ascending chain condition. An
outer base supplies neighborhoods in the ambient space at points of a given set.
All outer bases constructed here consist of regular open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X : Type} {F G : Set (Set X)} {Y Z : Set X}

/-- The ascending chain condition on a family of subsets. -/
def Noetherian (F : Set (Set X)) : Prop :=
  ∀ S ⊆ F, S.Nonempty → ∃ A ∈ S, ∀ B ∈ S, A ⊆ B → B ⊆ A

theorem Noetherian.subfamily (h : Noetherian F) (hG : G ⊆ F) : Noetherian G :=
  fun S hs ↦ h S (hs.trans hG)

theorem Noetherian.upper (h : ∀ A ∈ F, ∃ G, Noetherian G ∧ ∀ B ∈ F, A ⊆ B → B ∈ G) :
    Noetherian F := by
  intro S hs hn
  obtain ⟨A, ha⟩ := hn
  obtain ⟨G, hg, ht⟩ := h A (hs ha)
  obtain ⟨B, ⟨hb, hab⟩, hm⟩ := hg {B ∈ S | A ⊆ B}
    (fun _ hb ↦ ht _ (hs hb.1) hb.2) ⟨A, ha, subset_rfl⟩
  exact ⟨B, hb, fun C hc hbc ↦ hm _ ⟨hc, hab.trans hbc⟩ hbc⟩

theorem Noetherian.union (hf : Noetherian F) (hg : Noetherian G) :
    Noetherian (F ∪ G) := by
  intro S hs hn
  by_cases he : (S ∩ F).Nonempty
  · obtain ⟨A, ⟨ha, haf⟩, hm⟩ := hf _ inter_subset_right he
    by_cases ht : ∃ B ∈ S, A ⊆ B ∧ ¬B ⊆ A
    · obtain ⟨B, hb, hab, hba⟩ := ht
      have hs' : {C ∈ S | B ⊆ C} ⊆ G := by
        rintro C ⟨hc, hbc⟩
        exact (hs hc).elim (fun h ↦ (hba (hbc.trans (hm C ⟨hc, h⟩ (hab.trans hbc)))).elim) id
      obtain ⟨C, ⟨hc, hbc⟩, ht⟩ := hg _ hs' ⟨B, hb, subset_rfl⟩
      exact ⟨C, hc, fun D hd hcd ↦ ht _ ⟨hd, hbc.trans hcd⟩ hcd⟩
    · exact ⟨A, ha, fun B hb h ↦ by_contra fun h' ↦ ht ⟨B, hb, h, h'⟩⟩
  · exact hg S (fun B hb ↦ (hs hb).elim (fun h ↦ (he ⟨B, hb, h⟩).elim) id) hn

theorem Noetherian.no_chain (hf : Noetherian F) :
    ¬ ∃ s : ℕ → Set X, (∀ n, s n ∈ F) ∧ ∀ n, s n ⊂ s (n + 1) := by
  rintro ⟨s, hs, ht⟩
  obtain ⟨_, ⟨n, rfl⟩, hm⟩ := hf _ (range_subset_iff.mpr hs) (range_nonempty s)
  exact (ht n).2 (hm _ (mem_range_self (n + 1)) (ht n).1)

variable [TopologicalSpace X]

/-- A regular open outer base of a subset of a space. -/
def Outer (Y : Set X) (F : Set (Set X)) : Prop :=
  (∀ A ∈ F, IsRegularOpen A) ∧
    ∀ x ∈ Y, ∀ U : Set X, x ∈ U → IsOpen U → ∃ A ∈ F, x ∈ A ∧ A ⊆ U

/-- The existence of a Noetherian regular open outer base. -/
def HasOuter (Y : Set X) := ∃ F, Outer Y F ∧ Noetherian F

theorem Outer.mono (h : Outer Y F) (hs : Z ⊆ Y) : Outer Z F :=
  ⟨h.1, fun _ hx ↦ h.2 _ (hs hx)⟩

theorem Outer.union (h : Outer Y F) (k : Outer Z G) : Outer (Y ∪ Z) (F ∪ G) := by
  refine ⟨fun A ha ↦ ha.elim (h.1 A) (k.1 A), fun x hx U hxU hu ↦ ?_⟩
  rcases hx with hy | hz
  · obtain ⟨A, ha, hs⟩ := h.2 x hy U hxU hu
    exact ⟨A, Or.inl ha, hs⟩
  · obtain ⟨A, ha, hs⟩ := k.2 x hz U hxU hu
    exact ⟨A, Or.inr ha, hs⟩

theorem HasOuter.mono (h : HasOuter Y) (hs : Z ⊆ Y) : HasOuter Z := by
  obtain ⟨F, hf, hn⟩ := h
  exact ⟨F, hf.mono hs, hn⟩

theorem HasOuter.union (h : HasOuter Y) (k : HasOuter Z) : HasOuter (Y ∪ Z) := by
  obtain ⟨F, hf, hn⟩ := h
  obtain ⟨G, hg, hm⟩ := k
  exact ⟨F ∪ G, hf.union hg, hn.union hm⟩

theorem HasOuter.basis (h : HasOuter (univ : Set X)) :
    ∃ F, TopologicalSpace.IsTopologicalBasis F ∧
      ¬ ∃ s : ℕ → Set X, (∀ n, s n ∈ F) ∧ ∀ n, s n ⊂ s (n + 1) := by
  obtain ⟨F, hf, hn⟩ := h
  exact ⟨F, TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun A ha ↦ (hf.1 A ha).isOpen) (fun x ↦ hf.2 x (mem_univ x)), hn.no_chain⟩

end TopologyByExample.NoetherianBase
