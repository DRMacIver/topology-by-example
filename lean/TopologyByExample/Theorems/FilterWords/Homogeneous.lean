/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Swap
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Supported involutions on arbitrary open sets

Inside any open set two points admit disjoint clopen stars
with exactly the same set of allowed letters. Interchanging
them by their canonical identification fixes every other
point of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- A swap of two disjoint stars with the same label set. -/
theorem interchange (h : OmitsPoints F) {s t : Tree F} {A : Set ι}
    (ha : A ∈ F) (hd : Disjoint (star s A) (star t A)) :
    ∃ e : Tree F ≃ₜ Tree F, e s = t ∧ e t = s ∧ Involutive e ∧
      ∀ x, x ∉ star s A → x ∉ star t A → e x = x := by
  classical
  let f (x : Tree F) :=
    if x ∈ star s A then rebase s t x else if x ∈ star t A then rebase t s x else x
  have hl : EqOn f (rebase s t) (star s A) := fun _ hx ↦ ite_eq_left hx
  have hr : EqOn f (rebase t s) (star t A) := by
    intro x hx
    exact (ite_eq_right (disjoint_right.mp hd hx)).trans (ite_eq_left hx)
  have ho (x) (hx : x ∉ star s A) (hy : x ∉ star t A) : f x = x :=
    (ite_eq_right hx).trans (ite_eq_right hy)
  have hi : Involutive f := by
    intro x
    by_cases hx : x ∈ star s A
    · rw [hl hx,hr (rebase_star _ _ _ hx),rebase_cancel (star_subset_cone _ _ hx)]
    by_cases hy : x ∈ star t A
    · rw [hr hy,hl (rebase_star _ _ _ hy),rebase_cancel (star_subset_cone _ _ hy)]
    rw [ho x hx hy,ho x hx hy]
  have hc : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr fun x hx ↦ ?_
    by_cases hs : x ∈ star s A
    · exact rebase_open ha hl hu hs hx
    by_cases ht : x ∈ star t A
    · exact rebase_open ha hr hu ht hx
    have hv := ((closed_star h s A).union (closed_star h t A)).isOpen_compl
    have hm : x ∈ (star s A ∪ star t A)ᶜ := not_or.mpr ⟨hs,ht⟩
    have hx' : x ∈ U := ho x hs ht ▸ (show f x ∈ U from hx)
    filter_upwards [isOpen_iff.mp hv x hm,isOpen_iff.mp hu x hx'] with a ha' hb y hy
    exact show f y ∈ U from (ho y (fun h' ↦ ha' hy (.inl h'))
      (fun h' ↦ ha' hy (.inr h'))).symm ▸ hb hy
  exact ⟨⟨⟨f,f,hi,hi⟩,hc,hc⟩,(hl (centre _ _)).trans (rebase_self _ _),
    (hr (centre _ _)).trans (rebase_self _ _),hi,ho⟩

/-- Two points in any open set can be interchanged by an involution
fixing the complement pointwise. -/
theorem supported_swap (h : OmitsPoints F) {U : Set (Tree F)} (hu : IsOpen U)
    {s t : Tree F} (hs : s ∈ U) (ht : t ∈ U) :
    ∃ e : Tree F ≃ₜ Tree F, e s = t ∧ e t = s ∧ Involutive e ∧ ∀ x, x ∉ U → e x = x := by
  have := t1 h
  by_cases he : s = t
  · subst t
    exact ⟨Homeomorph.refl _,rfl,rfl,fun _ ↦ rfl,fun _ _ ↦ rfl⟩
  let A := allowed s (U \ {t}) ∩ allowed t (U \ {s})
  have ha : A ∈ F := inter_mem
    (allowed_mem (hu.sdiff isClosed_singleton) ⟨hs,he⟩)
    (allowed_mem (hu.sdiff isClosed_singleton) ⟨ht,Ne.symm he⟩)
  have h₁ : star s A ⊆ U \ {t} := star_subset ⟨hs,he⟩ inter_subset_left
  have h₂ : star t A ⊆ U \ {s} := star_subset ⟨ht,Ne.symm he⟩ inter_subset_right
  have hd : Disjoint (star s A) (star t A) := disjoint_left.mpr fun x hx hy ↦ by
    rcases cross ⟨x,hx,hy⟩ with h' | h'
    · exact (h₂ h').2 rfl
    exact (h₁ h').2 rfl
  obtain ⟨e,he,he',hi,hf⟩ := interchange h ha hd
  exact ⟨e,he,he',hi,fun x hx ↦ hf x (fun h' ↦ hx (h₁ h').1) (fun h' ↦ hx (h₂ h').1)⟩

/-- Every open neighbourhood itself supports a transitive action. -/
theorem strongly_locally_homogeneous (h : OmitsPoints F) :
    StronglyLocallyHomogeneousSpace (Tree F) := by
  refine ⟨fun _ U hu hx ↦ ⟨U,hu,hx,Subset.rfl,fun _ hs _ ht ↦ ?_⟩⟩
  obtain ⟨e,he,-,-,hf⟩ := supported_swap h hu hs ht
  exact ⟨e,he,hf⟩

/-- In particular the tree is bihomogeneous. -/
theorem bihomogeneous (h : OmitsPoints F) : BihomogeneousSpace (Tree F) := by
  refine ⟨fun s t ↦ ?_⟩
  obtain ⟨e,he,he',-⟩ := supported_swap h isOpen_univ (mem_univ s) (mem_univ t)
  exact ⟨e,he,he'⟩

/-- Extend a matching of two finite lists of distinct points in
an open set to a homeomorphism supported there. -/
theorem finite_matching (h : OmitsPoints F) {U : Set (Tree F)} (hu : IsOpen U)
    {α : Type*} {x y : α → Tree F} (hx : Injective x) (hy : Injective y)
    (h₁ : ∀ i, x i ∈ U) (h₂ : ∀ i, y i ∈ U) (I : Finset α) :
    ∃ e : Tree F ≃ₜ Tree F, (∀ i ∈ I, e (x i) = y i) ∧ ∀ t, t ∉ U → e t = t := by
  classical
  have := t1 h
  induction I using Finset.induction_on with
  | empty => exact ⟨Homeomorph.refl _,by simp,fun _ _ ↦ rfl⟩
  | @insert i I hi ih =>
    obtain ⟨e,he,hf⟩ := ih
    let V := U \ y '' (I : Set α)
    have ho : IsOpen V := hu.sdiff (I.finite_toSet.image _).isClosed
    have hs : e (x i) ∈ V := by
      refine ⟨?_,?_⟩
      · by_contra hn
        exact hn ((e.injective (hf _ hn)).symm ▸ h₁ i)
      rintro ⟨j,hj,hh⟩
      exact hi (hx (e.injective ((he j hj).trans hh)) ▸ hj)
    have ht : y i ∈ V := ⟨h₂ i,fun ⟨j,hj,hh⟩ ↦ hi (hy hh ▸ hj)⟩
    obtain ⟨g,hg,-,-,hg'⟩ := supported_swap h ho hs ht
    refine ⟨e.trans g,fun j hj ↦ ?_,fun t hn ↦ (congrArg g (hf _ hn)).trans
      (hg' _ fun ht ↦ hn ht.1)⟩
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact hg
    exact (congrArg g (he j hj)).trans (hg' _ fun ht ↦ ht.2 ⟨j,hj,rfl⟩)

/-- The homeomorphism group is transitive on ordered pairs of distinct points. -/
theorem strongly_two_homogeneous (h : OmitsPoints F) :
    StronglyTwoHomogeneousSpace (Tree F) := by
  have := t1 h
  refine ⟨fun s t u v hs hu ↦ ?_⟩
  obtain ⟨e,he,-⟩ := supported_swap h isOpen_univ (mem_univ s) (mem_univ u)
  have ht : e t ∈ ({u} : Set (Tree F))ᶜ := fun hh ↦ hs (e.injective (he.trans hh.symm))
  obtain ⟨g,hg,-,-,hf⟩ := supported_swap h isClosed_singleton.isOpen_compl ht
    (show v ∈ ({u} : Set (Tree F))ᶜ from Ne.symm hu)
  exact ⟨e.trans g,(congrArg g he).trans (hf _ (fun hh ↦ hh rfl)),hg⟩


end TopologyByExample.FilterTree
