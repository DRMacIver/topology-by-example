/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.VolterraExtensions
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Tactic.TypeStar

/-!
# The Volterra properties and Gδ points at infinity

The exceptional case for the almost P property is precisely a nonisolated
Gδ point at infinity. It is detected by σ-compactness when compact subsets
of the base are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem open_infty_iff : IsOpen ({∞} : Set (OnePoint X)) ↔ CompactSpace X := by
  rw [isOpen_iff_of_mem (mem_singleton _), coe_preimage_infty, compl_empty,
    and_iff_right isClosed_univ, isCompact_univ_iff]

/-- The point at infinity is Gδ exactly for a base covered by countably many
closed compact sets. -/
theorem isGδ_infty_iff : IsGδ ({∞} : Set (OnePoint X)) ↔
    ∃ K : ℕ → Set X, (∀ n, IsClosed (K n) ∧ IsCompact (K n)) ∧ ⋃ n, K n = univ := by
  constructor
  · intro hg
    obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
    have hi : ∞ ∈ ⋂ n, U n := he ▸ mem_singleton _
    refine ⟨fun n ↦ (((↑) : X → OnePoint X) ⁻¹' U n)ᶜ,
      fun n ↦ (isOpen_iff_of_mem (mem_iInter.mp hi n)).mp (hu n), ?_⟩
    rw [← compl_iInter, ← preimage_iInter, ← he, coe_preimage_infty, compl_empty]
  rintro ⟨K, hk, he⟩
  have hg : IsGδ (⋂ n, (((↑) : X → OnePoint X) '' K n)ᶜ) :=
    IsGδ.iInter_of_isOpen fun n ↦ (isClosed_image_coe.mpr (hk n)).isOpen_compl
  rw [← compl_iUnion, ← image_iUnion, he, image_univ, compl_range_coe] at hg
  exact hg

/-- For KC spaces the Gδ condition at infinity is equivalent to σ-compactness. -/
theorem isGδ_infty_iff_sigmaCompact [KCSpace X] :
    IsGδ ({∞} : Set (OnePoint X)) ↔ SigmaCompactSpace X := by
  rw [isGδ_infty_iff, SigmaCompactSpace_iff_exists_compact_covering]
  exact ⟨fun ⟨K, hk, he⟩ ↦ ⟨K, fun n ↦ (hk n).2, he⟩, fun ⟨K, hk, he⟩ ↦
    ⟨K, fun n ↦ ⟨KCSpace.isClosed_of_isCompact _ (hk n), hk n⟩, he⟩⟩

namespace AlmostPSpace

/-- The only extra test for the almost P property is the singleton at infinity. -/
theorem onePoint_iff : AlmostPSpace (OnePoint X) ↔
    AlmostPSpace X ∧ (IsGδ ({∞} : Set (OnePoint X)) → CompactSpace X) := by
  constructor
  · intro h
    refine ⟨h.of_isOpenEmbedding isOpenEmbedding_coe, fun hg ↦ open_infty_iff.mp ?_⟩
    obtain ⟨x, hx⟩ := h _ hg (singleton_nonempty _)
    obtain rfl : x = ∞ := interior_subset hx
    exact subset_interior_iff_isOpen.mp (singleton_subset_iff.mpr hx)
  rintro ⟨h, hi⟩ A ha hn
  by_cases he : ∃ x : X, (x : OnePoint X) ∈ A
  · obtain ⟨x, hx⟩ := he
    exact h.interior_of_mem_image continuous_coe isOpenMap_coe ha hx
  have heq : A = {∞} := by
    have hs : A ⊆ {∞} := by
      intro z hz
      cases z with
      | infty => rfl
      | coe x => exact (he ⟨x, hz⟩).elim
    exact (hs.antisymm (singleton_subset_iff.mpr (by
      obtain ⟨x, hx⟩ := hn
      exact (mem_singleton_iff.mp (hs hx)) ▸ hx)))
  subst A
  rwa [(open_infty_iff.mpr (hi ha)).interior_eq]

/-- Restricting to the open original space gives the almost P property. -/
theorem of_onePoint : AlmostPSpace (OnePoint X) → AlmostPSpace X :=
  of_isOpenEmbedding isOpenEmbedding_coe

/-- Compactness of the original space makes infinity isolated. -/
theorem onePoint_of_compact (h : AlmostPSpace X) (hc : CompactSpace X) :
    AlmostPSpace (OnePoint X) :=
  onePoint_iff.mpr ⟨h, fun _ ↦ hc⟩

/-- Without σ-compactness the singleton at infinity cannot be Gδ. -/
theorem onePoint_of_not_sigmaCompact (h : AlmostPSpace X) (hn : ¬ SigmaCompactSpace X) :
    AlmostPSpace (OnePoint X) := by
  refine onePoint_iff.mpr ⟨h, fun hg ↦ False.elim (hn ?_)⟩
  obtain ⟨K, hk, he⟩ := isGδ_infty_iff.mp hg
  exact SigmaCompactSpace_iff_exists_compact_covering.mpr ⟨K, fun n ↦ (hk n).2, he⟩

/-- For a σ-compact KC space the almost P condition at infinity forces compactness. -/
theorem compact_of_onePoint (h : AlmostPSpace (OnePoint X)) (hk : KCSpace X)
    (hs : SigmaCompactSpace X) : CompactSpace X :=
  (onePoint_iff.mp h).2 (isGδ_infty_iff_sigmaCompact.mpr hs)

end AlmostPSpace

/-- The Volterra property is unchanged by one-point compactification. -/
theorem VolterraSpace.onePoint_iff : VolterraSpace (OnePoint X) ↔ VolterraSpace X := by
  refine ⟨of_isOpenEmbedding isOpenEmbedding_coe, fun h ↦ ?_⟩
  by_cases hc : CompactSpace X
  · intro A B da ga db gb z
    cases z with
    | infty =>
      have ho := open_infty_iff.mpr hc
      exact subset_closure ⟨da.mem_of_isOpen_singleton ho, db.mem_of_isOpen_singleton ho⟩
    | coe x =>
      apply continuous_coe.closure_preimage_subset (A ∩ B)
      exact h _ _ (da.preimage isOpenMap_coe) (ga.preimage continuous_coe)
        (db.preimage isOpenMap_coe) (gb.preimage continuous_coe) x
  have := not_compactSpace_iff.mp hc
  exact h.map continuous_coe isOpenMap_coe denseRange_coe

/-- An isolated infinity supplies the weak Volterra property even when the base lacks it. -/
theorem WeaklyVolterraSpace.onePoint_iff :
    WeaklyVolterraSpace (OnePoint X) ↔ WeaklyVolterraSpace X ∨ CompactSpace X := by
  by_cases hc : CompactSpace X
  · have : HasIsolatedPoint (OnePoint X) := ⟨∞, open_infty_iff.mpr hc⟩
    exact iff_of_true of_isolated (Or.inr hc)
  have := not_compactSpace_iff.mp hc
  exact (dense_open_iff isOpenEmbedding_coe denseRange_coe).trans (or_iff_left hc).symm

end TopologyByExample
