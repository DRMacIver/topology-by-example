/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Topology
import TopologyByExample.Theorems.TotallyDisconnectedInterior
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Ordinary points on an axis with thin sites

Every interval contains a copy of the Cantor set, hence the
ordinary positions are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

variable {E : Set ℝ}

/-- Thin sites leave ordinary positions in every real interval. -/
theorem Thin.ordinary (h : Thin E) : Dense Eᶜ := by
  intro x
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  by_contra hn
  have hs : U ⊆ E := fun t ht ↦ by_contra fun he ↦ hn ⟨t, ht, he⟩
  obtain ⟨K, hk, hc, hu'⟩ := exists_mem_nhds_isClosed_subset hu
  have hK : ¬ K.Countable := by
    intro h'
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp (h'.dense_compl ℝ x) _ hk
    exact hy' hy
  obtain ⟨f, hf, hfc, hfi⟩ := hc.exists_nat_bool_injection_of_not_countable hK
  have he := (hfc.isClosedEmbedding hfi).isEmbedding
  have hi : interior (range f) = ∅ := interior_eq_empty_of_isTotallyDisconnected
    (he.isTotallyDisconnected_range.mpr inferInstance)
  let S : Set E := Subtype.val ⁻¹' range f
  have hi' : interiorSites S = ∅ := by
    have hf' : range f ⊆ range (Subtype.val : E → ℝ) := by
      rw [Subtype.range_val]
      exact hf.trans (hu'.trans hs)
    rw [interiorSites, show Subtype.val '' S = range f from
      image_preimage_eq_of_subset hf', (isCompact_range hfc).isClosed.closure_eq, hi,
      preimage_empty]
  have hs' := h S
  rw [hi', sdiff_empty] at hs'
  have hr : (range f).Countable := by
    refine (hs'.image Subtype.val).mono ?_
    exact fun y hy ↦ ⟨⟨y, hs (hu' (hf hy))⟩, hy, rfl⟩
  have : Countable (ℕ → Bool) :=
    countable_univ_iff.mp (countable_of_injective_of_countable_image hfi.injOn
      (hr.mono (image_subset_range _ _)))
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨i, hi⟩ := hg (fun j ↦ !(g j j))
  exact (by decide : ∀ b : Bool, b ≠ !b) (g i i) (congrFun hi i)

end TopologyByExample.LuzinResolution
