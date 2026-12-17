/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedDispersion

/-!
# Connected subspaces robust under localized countable deletion

If no countable subset of a prescribed set disperses a Polish biconnected
space, a least component closure gives a nondegenerate connected Polish
subspace which stays connected after every such countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5IntersectionDispersion

variable {X : Type*} [TopologicalSpace X] [PolishSpace X] [BiconnectedSpace X]

private theorem exists_maximal_component_of_countable_compl_not_totallyDisconnected
    {A : Set X} (hA : A.Countable) (hnt : ¬IsTotallyDisconnected Aᶜ) :
    ∃ C : Set X, C ⊆ Aᶜ ∧ IsGδ C ∧ IsPreconnected C ∧ C.Nontrivial ∧
      ∀ B : Set X, B ⊆ Aᶜ → IsPreconnected B → B.Nontrivial → B ⊆ C := by
  classical
  rw [IsTotallyDisconnected] at hnt
  push Not at hnt
  obtain ⟨B, hBA, hBc, hBn⟩ := hnt
  obtain ⟨x, hx⟩ := hBn.nonempty
  let C := connectedComponentIn Aᶜ x
  have hBC : B ⊆ C := hBc.subset_connectedComponentIn hx hBA
  have hCn : C.Nontrivial := hBn.mono hBC
  have hCc : IsPreconnected C := isPreconnected_connectedComponentIn
  have hCg : IsGδ C := by
    obtain ⟨F, hF, hFeq⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
      (s := connectedComponent (⟨x, hBA hx⟩ : (Aᶜ : Set X))) isClosed_connectedComponent
    dsimp [C]
    rw [connectedComponentIn_eq_image (hBA hx), hFeq, Subtype.range_coe]
    exact hF.isGδ.inter hA.isGδ_compl
  refine ⟨C, connectedComponentIn_subset _ _, hCg, hCc, hCn, ?_⟩
  intro E hEA hEc hEn
  have hEC : (E ∩ C).Nonempty := by
    by_contra h
    have hdisj : Disjoint E C := disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h)
    exact (BiconnectedSpace.subsingleton_or_subsingleton hEc hCc hdisj).elim
      hEn.not_subsingleton hCn.not_subsingleton
  obtain ⟨z, hzE, hzC⟩ := hEC
  have heq : connectedComponentIn Aᶜ z = C := (connectedComponentIn_eq hzC).symm
  rw [← heq]
  exact hEc.subset_connectedComponentIn hzE hEA

omit [PolishSpace X] [BiconnectedSpace X] in
private theorem closure_sdiff_eq_of_maximal_component {A C : Set X}
    (hCA : C ⊆ Aᶜ) (hCc : IsPreconnected C) (hCn : C.Nontrivial)
    (hmax : ∀ B : Set X, B ⊆ Aᶜ → IsPreconnected B → B.Nontrivial → B ⊆ C) :
    closure C \ A = C := by
  obtain ⟨x, hx⟩ := hCn.nonempty
  let E := connectedComponentIn Aᶜ x
  have hCE : C ⊆ E := hCc.subset_connectedComponentIn hx hCA
  have hEC : E ⊆ C := hmax E (connectedComponentIn_subset _ _)
    isPreconnected_connectedComponentIn (hCn.mono hCE)
  have hEq : C = E := Subset.antisymm hCE hEC
  obtain ⟨F, hF, hFeq⟩ := IsInducing.subtypeVal.image_eq_isClosed_inter_range
    (s := connectedComponent (⟨x, hCA hx⟩ : (Aᶜ : Set X))) isClosed_connectedComponent
  have hCF : C = F ∩ Aᶜ := by
    rw [hEq]
    dsimp [E]
    rw [connectedComponentIn_eq_image (hCA hx), hFeq, Subtype.range_coe]
  apply Subset.antisymm
  · intro y hy
    rw [hCF]
    exact ⟨closure_minimal (hCF ▸ inter_subset_left) hF hy.1, hy.2⟩
  · exact fun y hy ↦ ⟨subset_closure hy, hCA hy⟩

/-- A prescribed set containing no countable dispersion subset admits a
nondegenerate connected Polish subspace robust under its countable deletions. -/
theorem exists_robust_subspace (I : Set X)
    (hno : ∀ A : Set X, A ⊆ I → A.Countable → ¬IsTotallyDisconnected Aᶜ) :
    ∃ Y : Set X, IsGδ Y ∧ IsPreconnected Y ∧ Y.Nontrivial ∧
      ∀ B : Set X, B ⊆ I → B.Countable →
        IsPreconnected (Y \ B) ∧ (Y \ B).Nontrivial := by
  classical
  let J := {A : Set X // A ⊆ I ∧ A.Countable}
  choose C hCA hCg hCc hCn hCmax using fun A : J ↦
    exists_maximal_component_of_countable_compl_not_totallyDisconnected A.property.2
      (hno A.val A.property.1 A.property.2)
  have hmono : ∀ A B : J, A.val ⊆ B.val → C B ⊆ C A := by
    intro A B hAB
    exact hCmax A (C B) ((hCA B).trans (compl_subset_compl.mpr hAB)) (hCc B) (hCn B)
  have hcl : ∀ A : J, closure (C A) \ A.val = C A := fun A ↦
    closure_sdiff_eq_of_maximal_component (hCA A) (hCc A) (hCn A) (hCmax A)
  obtain ⟨L, hLc, hL⟩ := isOpen_iUnion_countable
    (fun A : J ↦ (closure (C A))ᶜ) fun _ ↦ isClosed_closure.isOpen_compl
  let A : J := ⟨⋃ B ∈ L, B.val, iUnion₂_subset fun B _ ↦ B.property.1,
    hLc.biUnion fun B _ ↦ B.property.2⟩
  have hleast : ∀ B : J, closure (C A) ⊆ closure (C B) := by
    intro B x hx
    by_contra hxB
    have hxU : x ∈ ⋃ B : J, (closure (C B))ᶜ := mem_iUnion.mpr ⟨B, hxB⟩
    rw [← hL] at hxU
    obtain ⟨B', hB'L, hxB'⟩ := mem_iUnion₂.mp hxU
    apply hxB'
    apply closure_mono (hmono B' A ?_) hx
    intro y hy
    exact mem_iUnion₂.mpr ⟨B', hB'L, hy⟩
  refine ⟨C A, hCg A, hCc A, hCn A, ?_⟩
  intro B hBI hBc
  let A' : J := ⟨A.val ∪ B, union_subset A.property.1 hBI, A.property.2.union hBc⟩
  have heq : closure (C A') = closure (C A) :=
    Subset.antisymm (closure_mono (hmono A A' subset_union_left)) (hleast A')
  have hdiff : C A \ B = C A' := by
    rw [← hcl A]
    have hs : (closure (C A) \ A.val) \ B = closure (C A) \ (A.val ∪ B) := by
      ext x
      simp only [mem_sdiff, mem_union, not_or]
      tauto
    rw [hs]
    change closure (C A) \ A'.val = C A'
    rw [← heq, hcl A']
  rw [hdiff]
  exact ⟨hCc A', hCn A'⟩

end TopologyByExample.Conj5IntersectionDispersion
