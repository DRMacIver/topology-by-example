/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionTraceBase
public import TopologyByExample.Theorems.DeltaPytkeev

/-!
# Pytkeev families for the α-topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [PolishSpace X] [PerfectSpace X] {κ : Cardinal.{0}}

/-- Countably many ordinary basis traces suffice to witness the Pytkeev property. -/
theorem full_pytkeev (h : 𝔠 ≤ κ) : PytkeevSpace (Space X κ) := by
  have hk : #X ≤ κ := cardinal_mk_le_continuum_of_secondCountable_t0.trans h
  refine ⟨fun S x hx hn ↦ ?_⟩
  let A := toBase '' S
  have he : toBase ⁻¹' A = S := preimage_image_eq _ toBase.injective
  rw [← he] at hx hn
  obtain ⟨B, hb, -, ht⟩ := exists_countable_basis X
  let I := {T ∈ B | (T ∩ A).Infinite}
  obtain ⟨T, hT, hin, -⟩ := trace_base hk hx hn ht isOpen_univ (mem_univ _)
  have : Countable I := (hb.mono (show I ⊆ B from sep_subset _ _)).to_subtype
  have : Nonempty I := ⟨T, hT, hin⟩
  obtain ⟨e, he'⟩ := exists_surjective_nat I
  refine ⟨fun n ↦ toBase ⁻¹' ((e n).val ∩ A), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · exact (preimage_mono inter_subset_right).trans he.subset
  · intro hf
    have hi := hf.image toBase
    rw [image_preimage_eq _ toBase.surjective] at hi
    exact (e n).property.2 hi
  · intro W hw hxw
    obtain ⟨V, hv, hi, hs⟩ := trace_base hk hx hn ht hw hxw
    obtain ⟨n, hn⟩ := he' ⟨V, hv, hi⟩
    refine ⟨n, ?_⟩
    dsimp only
    rw [hn]
    exact (preimage_mono inter_subset_left).trans hs

end TopologyByExample.ThinDeletion
