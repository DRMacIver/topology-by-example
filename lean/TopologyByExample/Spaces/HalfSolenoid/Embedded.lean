/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfSolenoid.Crossing
public import TopologyByExample.Spaces.HalfSolenoid.Split
public import TopologyByExample.Theorems.WhitneyVariation.Nested

/-!
# Embedded hereditarily indecomposable continua stay in single fibres

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HalfSolenoid

open Set Filter Topology TopologicalSpace
open scoped unitInterval
open Function

variable {P : Type*} [TopologicalSpace P] [CompactSpace P] [ConnectedSpace P]
  {f : P → Space}

theorem one_fibre (hn : HasNestedSubcontinua P) (hf : Continuous f) (hi : Injective f) :
    (proj '' range f).Subsingleton := by
  by_contra h
  have hn' := not_subsingleton_iff.mp h
  have hc := isCompact_range hf
  have hp := isConnected_range hf
  obtain ⟨A, B, ha, hb, hac, hap, hbc, hbp, h, ha', hb'⟩ :=
    split (hc.image continuous_proj) (hp.image _ continuous_proj.continuousOn) hn'
  have hsat := saturated hc hp.isPreconnected hn'
  have he := hn.in_range hf hi ((preimage_mono ha).trans hsat.subset)
    ((preimage_mono hb).trans hsat.subset) (hac.isClosed.preimage continuous_proj).isCompact
    (preimage_connected hac hap).isPreconnected (hbc.isClosed.preimage continuous_proj).isCompact
    (preimage_connected hbc hbp).isPreconnected
    (by rw [← preimage_inter]; exact h.preimage proj_onto)
  rcases he with he | he
  · exact ha' ((preimage_subset_preimage_iff (fun x _ ↦ proj_onto x)).mp he)
  · exact hb' ((preimage_subset_preimage_iff (fun x _ ↦ proj_onto x)).mp he)

theorem excludes_seam [Nontrivial P] (hn : HasNestedSubcontinua P)
    (hf : Continuous f) (hi : Injective f) (a : P) : charAt 0 (proj (f a)) ≠ 1 := by
  intro hs
  obtain ⟨b, hb⟩ := exists_ne a
  have he := one_fibre hn hf hi (mem_image_of_mem _ (mem_range_self b))
    (mem_image_of_mem _ (mem_range_self a))
  exact hb (hi (fibre_single hs (show f b ∈ proj ⁻¹' {proj (f a)} from he)
    (show f a ∈ proj ⁻¹' {proj (f a)} from rfl)))

end TopologyByExample.HalfSolenoid
