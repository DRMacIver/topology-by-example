/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingMoreComponents
public import TopologyByExample.Spaces.EscapingTraceLines
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Countable dispersion sets

Deleting a countable subset can destroy all nontrivial connected sets
precisely when it can do so on the old copy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Topology Cardinal

variable {X : Type} [TopologicalSpace X]

theorem Data.dispersion_iff (M : Data X) :
    HasCountableDispersionSet M.Space ↔ HasCountableDispersionSet X := by
  constructor
  · rintro ⟨D, hd, ht⟩
    refine ⟨Space.old ⁻¹' D, hd.preimage M.embedding.injective, ?_⟩
    intro S hs hc x hx y hy
    have hm : Space.old '' S ⊆ Dᶜ := image_subset_iff.mpr hs
    exact M.embedding.injective (ht _ hm (hc.image _ M.embedding.continuous.continuousOn)
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  rintro ⟨D, hd, ht⟩
  refine ⟨Space.old '' D, hd.image _, ?_⟩
  intro S hs hc p hp q hq
  by_cases he : p ∈ range Space.old
  · obtain ⟨x, rfl⟩ := he
    have hr := subset_old hc hp
    obtain ⟨y, rfl⟩ := hr hq
    have hm : Space.old ⁻¹' S ⊆ Dᶜ := fun z hz hd ↦ hs hz (mem_image_of_mem _ hd)
    have ht' : IsPreconnected (Space.old ⁻¹' S) := by
      rwa [← M.embedding.isEmbedding.isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hr]
    exact congrArg Space.old (ht _ hm ht' (show x ∈ _ from hp) (show y ∈ _ from hq))
  exact (mem_singleton_iff.mp (new_subsingleton hc hp he hq)).symm

theorem real_dispersion : HasCountableDispersionSet ℝ := by
  refine ⟨range ((↑) : ℚ → ℝ), countable_range _, ?_⟩
  intro S hs hc x hx y hy
  have no {a b : ℝ} (ha : a ∈ S) (hb : b ∈ S) (hab : a < b) : False := by
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hab
    exact hs (hc.Icc_subset ha hb ⟨hq.le, hq'.le⟩) ⟨q, rfl⟩
  exact le_antisymm (le_of_not_gt (no hy hx)) (le_of_not_gt (no hx hy))

theorem lines_no_dispersion : ¬HasCountableDispersionSet Lines := by
  rintro ⟨D, hd, ht⟩
  have hall : Prod.fst '' D = (univ : Set Labels) := by
    apply eq_univ_of_forall
    intro i
    by_contra h
    have hs : range (Prod.mk i : ℝ → Lines) ⊆ Dᶜ := by
      rintro _ ⟨x, rfl⟩ hx
      exact h ⟨_, hx, rfl⟩
    have hh := ht _ hs (isPreconnected_range (.prodMk_right i))
    exact zero_ne_one (congrArg Prod.snd (hh (mem_range_self 0) (mem_range_self 1)))
  have hc := hd.image Prod.fst
  rw [hall, countable_univ_iff] at hc
  exact not_lt_of_ge (mk_le_aleph0 (α := Labels)) (labels_size.symm ▸ aleph0_lt_continuum)

end TopologyByExample.EscapingTraces
