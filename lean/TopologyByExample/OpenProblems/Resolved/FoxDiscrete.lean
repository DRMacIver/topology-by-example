/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FoxTower
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Hausdorff group topologies on quotients of a free group

We consider the quotient of a free group by the subgroup `M j` that is defined by a strong
colouring. A Hausdorff group topology on the quotient is discrete if, for every finite set `F`,
the image of the product of `KF S F` and `Tw (j + 1)` is a neighbourhood of the identity. If the
topology is not discrete then every neighbourhood of the identity contains nontrivial elements
from the subgroups of the tower up to level `j`, by taking commutators. On level `j` the colouring
gives two elements in a small neighbourhood whose commutator is the nontrivial central element.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Cardinal
open scoped commutatorElement

namespace TopologyByExample.OpenProblems.Resolved.CrossedHom

open LargeSets

theorem exists_commutator_nhds {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    {W : Set G} (hW : W ∈ 𝓝 (1 : G)) : ∃ W' ∈ 𝓝 (1 : G), ∀ a ∈ W', ∀ b ∈ W', ⁅a, b⁆ ∈ W := by
  have h : Continuous fun p : G × G ↦ p.1 * p.2 * p.1⁻¹ * p.2⁻¹ := by fun_prop
  have h1 : (fun p : G × G ↦ p.1 * p.2 * p.1⁻¹ * p.2⁻¹) ⁻¹' W ∈ 𝓝 ((1, 1) : G × G) := by
    refine h.continuousAt.preimage_mem_nhds ?_
    simpa using hW
  rw [nhds_prod_eq, mem_prod_self_iff] at h1
  obtain ⟨W', hW', h2⟩ := h1
  exact ⟨W', hW', fun a ha b hb ↦ h2 (mk_mem_prod ha hb)⟩

variable {K : Type} (hK : (#K).IsRegular) (hK₀ : ℵ₀ < #K) {f : K → ℕ → ℕ} (hf : Injective f)
  {c : K → K → Option ℕ} (hc : ∀ a : K → Finset K, (∀ ν μ, ν ≠ μ → Disjoint (a ν) (a μ)) →
    ∀ l, ∃ ν μ, ∀ ξ ∈ a ν, ∀ η ∈ a μ, c ξ η = some l ∧ c η ξ = none)
  {code : ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ → ℕ} (hcode : Injective code)
  {S : K → Finset K} {j : ℕ}
include hK hK₀

theorem exists_commutator_step [TopologicalSpace (FreeGroup K ⧸ M f c code S j)]
    [IsTopologicalGroup (FreeGroup K ⧸ M f c code S j)] {i : ℕ} (hi : i + 1 ≤ j)
    (ih : ∀ W ∈ 𝓝 (1 : FreeGroup K ⧸ M f c code S j), ∀ F, ∃ u ∈ KF S F, u ∈ Tw (Rel S) i ∧
      u ∉ Tw (Rel S) (j + 1) ∧ ∃ z ∈ Tw (Rel S) (j + 1),
        (u * z : FreeGroup K ⧸ M f c code S j) ∈ W)
    {W : Set (FreeGroup K ⧸ M f c code S j)} (hW : W ∈ 𝓝 1) (F : Finset K) :
    ∃ u ∈ KF S F, u ∈ Tw (Rel S) (i + 1) ∧ u ∉ Tw (Rel S) (j + 1) ∧ ∃ z ∈ Tw (Rel S) (j + 1),
      (u * z : FreeGroup K ⧸ M f c code S j) ∈ W := by
  classical
  obtain ⟨W', hW', hcom⟩ := exists_commutator_nhds hW
  choose u hu hui huj z hz huz using fun β : K ↦ ih (W ∩ W') (inter_mem hW hW') (insert β F)
  have hF (β : K) : u β ∈ KF S F := KF_anti (Finset.subset_insert β F) (hu β)
  by_cases h : ∃ β, u β ∈ Tw (Rel S) (i + 1)
  · obtain ⟨β, hβ⟩ := h
    exact ⟨u β, hF β, hβ, huj β, z β, hz β, (huz β).1⟩
  push Not at h
  choose D' hD hDS using fun β ↦ exists_support (hu β)
  obtain ⟨I, hI, hfar⟩ := exists_far hK hK₀ S D' fun β η hη ↦
    hDS β η hη (Finset.mem_insert_self β F)
  obtain ⟨α, hα⟩ := hI.nonempty hK₀
  obtain ⟨β, hβ, hne⟩ := (hI.diff hK (not_large_countable hK₀ (countable_singleton α))).nonempty hK₀
  have hn (β : K) : D (Rel S) (Tw (Rel S) i) (u β) ≠ 0 := fun h1 ↦ h β ⟨hui β, h1⟩
  refine ⟨⁅u α, u β⁆, ?_, commutator_mem (N := Tw (Rel S) i) (hui α) (hui β), fun h1 ↦ ?_, 1,
    one_mem _, ?_⟩
  · rw [commutatorElement_def]
    exact mul_mem (mul_mem (mul_mem (hF α) (hF β)) (inv_mem (hF α))) (inv_mem (hF β))
  · exact commutator_not_mem (hfar α hα β hβ fun h2 ↦ hne h2.symm) (hui α) (hui β) (hD α) (hD β)
      (hn α) (hn β) (Tw_antitone (show i + 2 ≤ j + 1 by lia) h1)
  · have h2 := hcom _ (huz α).2 _ (huz β).2
    rw [commutator_mul (central (hz α)) (central (hz β))] at h2
    rw [QuotientGroup.mk_one, mul_one]
    exact h2

include hf hc hcode

theorem discreteTopology [TopologicalSpace (FreeGroup K ⧸ M f c code S j)]
    [IsTopologicalGroup (FreeGroup K ⧸ M f c code S j)] [T2Space (FreeGroup K ⧸ M f c code S j)]
    (ho : ∀ F, ∀ᶠ h : FreeGroup K ⧸ M f c code S j in 𝓝 1, ∃ u ∈ KF S F,
      ∃ z ∈ Tw (Rel S) (j + 1), h = u * z) : DiscreteTopology (FreeGroup K ⧸ M f c code S j) := by
  classical
  by_contra hd
  have h0 : ∀ W ∈ 𝓝 (1 : FreeGroup K ⧸ M f c code S j), ∃ h ∈ W, h ≠ 1 := by
    intro W hW
    by_contra! h1
    refine hd (discreteTopology_of_isOpen_singleton_one (isOpen_iff_mem_nhds.2 ?_))
    rintro _ rfl
    exact mem_of_superset hW h1
  obtain ⟨W₀, hW₀, hz₀⟩ : ∃ W₀ ∈ 𝓝 (1 : FreeGroup K ⧸ M f c code S j),
      ∀ z ∈ Tw (Rel S) (j + 1), (z : FreeGroup K ⧸ M f c code S j) ∈ W₀ → z ∈ M f c code S j := by
    by_cases h1 : ∃ z ∈ Tw (Rel S) (j + 1), z ∉ M f c code S j
    · obtain ⟨z₀, h2, h3⟩ := h1
      refine ⟨{(z₀ : FreeGroup K ⧸ M f c code S j)}ᶜ, isOpen_compl_singleton.mem_nhds ?_, ?_⟩
      · exact fun h4 ↦ h3 ((QuotientGroup.eq_one_iff z₀).1 h4.symm)
      · intro z hz h4
        by_contra h5
        exact h4 (QuotientGroup.eq.2 (inv_mul_mem hz h2 h5 h3))
    · push Not at h1
      exact ⟨univ, univ_mem, fun z hz _ ↦ h1 z hz⟩
  have hS (i : ℕ) (hi : i ≤ j) : ∀ W ∈ 𝓝 (1 : FreeGroup K ⧸ M f c code S j), ∀ F, ∃ u ∈ KF S F,
      u ∈ Tw (Rel S) i ∧ u ∉ Tw (Rel S) (j + 1) ∧ ∃ z ∈ Tw (Rel S) (j + 1),
        (u * z : FreeGroup K ⧸ M f c code S j) ∈ W := by
    induction i with
    | zero =>
      intro W hW F
      obtain ⟨h, ⟨⟨h1, h2⟩, h3⟩, h4⟩ := h0 _ (inter_mem (inter_mem hW hW₀) (ho F))
      obtain ⟨u, hu, z, hz, rfl⟩ := h3
      refine ⟨u, hu, mem_Tw_zero u, fun h5 ↦ h4 ?_, z, hz, h1⟩
      exact (QuotientGroup.eq_one_iff (u * z)).2 (hz₀ _ (mul_mem h5 hz) h2)
    | succ i ih => exact fun W hW F ↦ exists_commutator_step hK hK₀ hi (ih (by lia)) hW F
  obtain ⟨W', hW', hcom⟩ := exists_commutator_nhds hW₀
  choose u hu hui huj z hz huz using fun β : K ↦ hS j le_rfl W' hW' {β}
  choose D' hD hDS using fun β ↦ exists_support (hu β)
  have hn (β : K) : D (Rel S) (Tw (Rel S) j) (u β) ≠ 0 := fun h1 ↦ huj β ⟨hui β, h1⟩
  choose ξ v hv using fun β ↦ exists_isMin (hD β) (hn β)
  obtain ⟨α, β, hfar, n, hn, h⟩ := exists_pair hK hK₀ hf hc code S D'
    (fun β η hη ↦ hDS β η hη (Finset.mem_singleton_self β)) ξ (fun β ↦ (hv β).mem) v
  have h2 := hcom _ (huz α) _ (huz β)
  rw [commutator_mul (central (hz α)) (central (hz β))] at h2
  have h3 := (hz₀ ⁅u α, u β⁆ (commutator_mem (N := Tw (Rel S) j) (hui α) (hui β)) h2).2
  rw [t_commutator _ _ (hui α) (hui β),
    form_eq_one hcode hfar (hD α) (hD β) (hv α) (hv β) hn fun x hx y hy ↦ (h x hx y hy).1,
    form_eq_zero (hD α) (hD β) fun x hx y hy ↦ (h x hx y hy).2, sub_zero] at h3
  exact one_ne_zero h3

end TopologyByExample.OpenProblems.Resolved.CrossedHom
