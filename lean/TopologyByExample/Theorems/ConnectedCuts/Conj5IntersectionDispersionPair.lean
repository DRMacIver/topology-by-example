/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersionBernstein

/-!
# Overlap deletion cannot be robust on two Polish connected subspaces

A Bernstein allocation of the overlap produces two disjoint nondegenerate
connected subsets if both Polish subspaces survive every countable overlap
deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5IntersectionDispersion

universe u

private theorem not_preconnected_compl_of_closedSeparator
    {Y : Type u} [TopologicalSpace Y] {S : Set Y} (hS : ClosedSeparator S) :
    ¬IsPreconnected Sᶜ := by
  rintro hc
  obtain ⟨_, U, V, hUo, hVo, hd, hUn, hVn, hcov⟩ := hS
  rcases hc.subset_or_subset hUo hVo hd hcov.ge with hU | hV
  · obtain ⟨v, hv⟩ := hVn
    exact disjoint_left.mp hd (hU (hcov ▸ Or.inr hv)) hv
  · obtain ⟨u, hu⟩ := hUn
    exact disjoint_left.mp hd hu (hV (hcov ▸ Or.inl hu))

/-- Two embedded nondegenerate connected Polish spaces in a biconnected space
cannot both remain connected after every countable deletion from their overlap. -/
theorem not_robust_pair
    {X Y₀ Y₁ : Type u} [TopologicalSpace X] [BiconnectedSpace X]
    [TopologicalSpace Y₀] [PolishSpace Y₀] [Nontrivial Y₀]
    [TopologicalSpace Y₁] [PolishSpace Y₁] [Nontrivial Y₁]
    (f₀ : Y₀ → X) (f₁ : Y₁ → X) (hf₀ : IsEmbedding f₀) (hf₁ : IsEmbedding f₁)
    (hrob₀ : ∀ S : Set Y₀, S.Countable → f₀ '' S ⊆ range f₁ → IsPreconnected Sᶜ)
    (hrob₁ : ∀ S : Set Y₁, S.Countable → f₁ '' S ⊆ range f₀ → IsPreconnected Sᶜ) : False := by
  classical
  let : PreconnectedSpace Y₁ := ⟨by
    simpa using hrob₁ ∅ countable_empty (by simp)⟩
  let : Infinite Y₁ := infinite_of_t1_nontrivial_preconnected
  obtain ⟨x₀, y₀, hxy₀⟩ := exists_pair_ne Y₀
  let A₀ : Set X := {f₀ x₀, f₀ y₀}
  have hA₀f : A₀.Finite := by simp [A₀]
  have hA₀n : A₀.Nontrivial := nontrivial_pair (hf₀.injective.ne hxy₀)
  have hRinf : (range f₁ \ A₀).Infinite :=
    (infinite_range_of_injective hf₁.injective).sdiff hA₀f
  obtain ⟨x₁, hx₁, y₁, hy₁, hxy₁⟩ := hRinf.nontrivial
  let B₀ : Set X := {x₁, y₁}
  have hB₀f : B₀.Finite := by simp [B₀]
  have hB₀n : B₀.Nontrivial := nontrivial_pair hxy₁
  have hseed : Disjoint A₀ B₀ := by
    refine disjoint_left.mpr fun x hx hxB ↦ ?_
    rcases hxB with rfl | hxB
    · exact hx₁.2 hx
    · exact hy₁.2 (hxB ▸ hx)
  let F₀ : {S : Set Y₀ // IsClosed S} → Set X := fun S ↦ f₀ '' S.val
  let F₁ : {S : Set Y₁ // IsClosed S} → Set X := fun S ↦ f₁ '' S.val
  let 𝒢 : Set (Set X) := {S | S ⊆ range f₀ ∩ range f₁ ∧
    ((∃ K : Set Y₀, IsClosed K ∧ ¬K.Countable ∧ f₀ '' K = S) ∨
      ∃ K : Set Y₁, IsClosed K ∧ ¬K.Countable ∧ f₁ '' K = S)}
  have h𝒢card : #𝒢 ≤ continuum := by
    have hsub : 𝒢 ⊆ range F₀ ∪ range F₁ := by
      rintro S ⟨_, hS⟩
      rcases hS with ⟨K, hK, _, rfl⟩ | ⟨K, hK, _, rfl⟩
      · exact Or.inl ⟨⟨K, hK⟩, rfl⟩
      · exact Or.inr ⟨⟨K, hK⟩, rfl⟩
    calc
      #𝒢 ≤ #(range F₀ ∪ range F₁ : Set (Set X)) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #(range F₀) + #(range F₁) := Cardinal.mk_union_le _ _
      _ ≤ continuum + continuum := add_le_add
        (Cardinal.mk_range_le.trans mk_closed_le_continuum)
        (Cardinal.mk_range_le.trans mk_closed_le_continuum)
      _ = continuum := Cardinal.continuum_add_self
  have h𝒢size : ∀ S ∈ 𝒢, continuum ≤ #S := by
    rintro S ⟨_, hS⟩
    rcases hS with ⟨K, hK, hKc, rfl⟩ | ⟨K, hK, hKc, rfl⟩
    · rw [Cardinal.mk_image_eq hf₀.injective]
      exact continuum_le_mk_of_isClosed_not_countable hK hKc
    · rw [Cardinal.mk_image_eq hf₁.injective]
      exact continuum_le_mk_of_isClosed_not_countable hK hKc
  obtain ⟨A, B, hA₀, hB₀, hAB, hhit⟩ :=
    exists_disjoint_transversals_of_continuum_family hseed hA₀f.countable hB₀f.countable
      h𝒢card h𝒢size
  let Z₀ : Set Y₀ := (f₀ ⁻¹' range f₁)ᶜ ∪ f₀ ⁻¹' A
  let Z₁ : Set Y₁ := (f₁ ⁻¹' range f₀)ᶜ ∪ f₁ ⁻¹' B
  have hZ₀ : IsPreconnected Z₀ := by
    apply isPreconnected_of_forall_closedSeparator_inter_nonempty
    intro S hS
    by_cases hsub : f₀ '' S ⊆ range f₁
    · by_cases hSc : S.Countable
      · exact (not_preconnected_compl_of_closedSeparator hS (hrob₀ S hSc hsub)).elim
      · have hSG : f₀ '' S ∈ 𝒢 :=
          ⟨fun x hx ↦ ⟨image_subset_range _ _ hx, hsub hx⟩, Or.inl ⟨S, hS.1, hSc, rfl⟩⟩
        obtain ⟨x, hxA, y, hyS, rfl⟩ := (hhit _ hSG).1
        exact ⟨y, Or.inr hxA, hyS⟩
    · obtain ⟨x, ⟨y, hyS, rfl⟩, hy⟩ := not_subset.mp hsub
      exact ⟨y, Or.inl hy, hyS⟩
  have hZ₁ : IsPreconnected Z₁ := by
    apply isPreconnected_of_forall_closedSeparator_inter_nonempty
    intro S hS
    by_cases hsub : f₁ '' S ⊆ range f₀
    · by_cases hSc : S.Countable
      · exact (not_preconnected_compl_of_closedSeparator hS (hrob₁ S hSc hsub)).elim
      · have hSG : f₁ '' S ∈ 𝒢 :=
          ⟨fun x hx ↦ ⟨hsub hx, image_subset_range _ _ hx⟩, Or.inr ⟨S, hS.1, hSc, rfl⟩⟩
        obtain ⟨x, hxB, y, hyS, rfl⟩ := (hhit _ hSG).2
        exact ⟨y, Or.inr hxB, hyS⟩
    · obtain ⟨x, ⟨y, hyS, rfl⟩, hy⟩ := not_subset.mp hsub
      exact ⟨y, Or.inl hy, hyS⟩
  have hAimage : A₀ ⊆ f₀ '' Z₀ := by
    intro x hx
    rcases hx with rfl | hx
    · exact ⟨x₀, Or.inr (hA₀ (by simp [A₀])), rfl⟩
    · exact ⟨y₀, Or.inr (hA₀ (by simp [A₀])), hx.symm⟩
  have hBimage : B₀ ⊆ f₁ '' Z₁ := by
    intro x hx
    have hxR : x ∈ range f₁ := by
      rcases hx with rfl | hx
      · exact hx₁.1
      · exact hx ▸ hy₁.1
    obtain ⟨y, rfl⟩ := hxR
    exact ⟨y, Or.inr (hB₀ hx), rfl⟩
  have hdisj : Disjoint (f₀ '' Z₀) (f₁ '' Z₁) := by
    refine disjoint_left.mpr ?_
    rintro x ⟨y₀, hy₀, rfl⟩ ⟨y₁, hy₁, heq⟩
    rcases hy₀ with hy₀ | hy₀
    · exact hy₀ ⟨y₁, heq⟩
    rcases hy₁ with hy₁ | hy₁
    · exact hy₁ ⟨y₀, heq.symm⟩
    · exact disjoint_left.mp hAB hy₀ (heq ▸ hy₁)
  exact (BiconnectedSpace.subsingleton_or_subsingleton
    (hZ₀.image f₀ hf₀.continuous.continuousOn)
    (hZ₁.image f₁ hf₁.continuous.continuousOn) hdisj).elim
      (hA₀n.mono hAimage).not_subsingleton (hB₀n.mono hBimage).not_subsingleton

end TopologyByExample.Conj5IntersectionDispersion
