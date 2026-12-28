/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.HolomorphicHulls

/-!
# The boundedness locus of an entire family

Suppose the entire functions in a family admit a common continuous
majorant wherever they are pointwise bounded. This locus may be
unbounded. It is closed and contains every bounded component of its
complement, by the maximum principle on that component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Bornology TauCeti

namespace TopologyByExample

variable {ι : Type*} {F : ι → ℂ → ℂ} {B : ℂ → ℝ} {K : Set ℂ}

/-- A continuous majorant on the pointwise bounded locus makes it closed. -/
theorem isClosed_of_continuous_majorant (hf : ∀ i, Continuous (F i))
    (hb : Continuous B) (hk : ∀ z, z ∈ K ↔ IsBounded (range fun i ↦ F i z))
    (hr : ∀ z ∈ K, ∀ i, ‖F i z‖ ≤ B z) : IsClosed K := by
  have he : K = ⋂ i, {z | ‖F i z‖ ≤ B z} := by
    ext z
    simp only [mem_iInter, mem_ofPred_eq]
    refine ⟨hr z, fun h ↦ (hk z).mpr (isBounded_iff_forall_norm_le.mpr ⟨B z, ?_⟩)⟩
    rintro _ ⟨i, rfl⟩
    exact h i
  rw [he]
  exact isClosed_iInter fun i ↦ isClosed_le (hf i).norm hb

/-- A closed boundedness locus of entire functions has no bounded complementary
component provided the family is uniformly bounded on each compact subset
of the locus. -/
theorem filledHull_eq_of_compact_bounds (hf : ∀ i, Differentiable ℂ (F i)) (hc : IsClosed K)
    (hk : ∀ z, z ∈ K ↔ IsBounded (range fun i ↦ F i z))
    (hr : ∀ A : Set ℂ, IsCompact A → A ⊆ K → ∃ R : ℝ, ∀ z ∈ A, ∀ i, ‖F i z‖ ≤ R) :
    filledHull K = K := by
  apply Subset.antisymm _ subset_filledHull
  intro z hz
  by_contra hn
  obtain ⟨U, _, hu, hzU, hs⟩ := exists_isOpen_of_mem_filledHull_sdiff (.inl hc) hz hn
  obtain ⟨R, hR⟩ := hr (frontier U)
    (hu.isCompact_closure.of_isClosed_subset isClosed_frontier frontier_subset_closure) hs
  apply hn
  refine (hk z).mpr (isBounded_iff_forall_norm_le.mpr ⟨R, ?_⟩)
  rintro _ ⟨i, rfl⟩
  obtain ⟨w, hw, hwz⟩ := exists_norm_le_of_mem_filledHull (.inl isClosed_frontier) (hf i)
    (subset_filledHull_of_frontier_subset hu Subset.rfl hzU)
  exact hwz.trans (hR w hw i)

/-- A common continuous bound on the locus suffices, with no growth
assumptions at infinity. -/
theorem filledHull_eq_of_continuous_majorant (hf : ∀ i, Differentiable ℂ (F i))
    (hb : Continuous B) (hk : ∀ z, z ∈ K ↔ IsBounded (range fun i ↦ F i z))
    (hr : ∀ z ∈ K, ∀ i, ‖F i z‖ ≤ B z) : filledHull K = K := by
  apply filledHull_eq_of_compact_bounds hf
    (isClosed_of_continuous_majorant (fun i ↦ (hf i).continuous) hb hk hr) hk
  intro A ha hs
  obtain ⟨R, hR⟩ := (ha.image hb).bddAbove
  exact ⟨R, fun z hz i ↦ (hr z (hs hz) i).trans (hR (mem_image_of_mem _ hz))⟩

/-- Intersecting arbitrary sets with no bounded complementary
components preserves that property. -/
theorem filledHull_iInter_eq {E : Type*} [TopologicalSpace E] [Bornology E] {A : ι → Set E}
    (h : ∀ i, filledHull (A i) = A i) :
    filledHull (⋂ i, A i) = ⋂ i, A i := by
  apply Subset.antisymm _ subset_filledHull
  exact subset_iInter fun i ↦ (filledHull_mono (iInter_subset _ i)).trans (h i).le

end TopologyByExample
