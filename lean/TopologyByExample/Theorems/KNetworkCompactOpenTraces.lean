/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks

/-!
# Traces of compact open sets on Lindelöf spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactOpenTraces

noncomputable section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A locally finite layer has only countably many distinct traces along
a continuous map from a Lindelöf space. Compactness reduces a compact
open set to finitely many network elements. -/
theorem countable [LindelofSpace X] [h : SigmaLocallyFiniteKNetwork Y]
    {f : X → Y} (hf : Continuous f) :
    (Set.preimage f '' {U : Set Y | IsCompact U ∧ IsOpen U}).Countable := by
  obtain ⟨B, hn, hl⟩ := h.out
  let N := Set.preimage f '' ⋃ n, B n
  have hc : N.Countable := by
    unfold N
    rw [image_iUnion]
    exact countable_iUnion fun n ↦ countable_layer (locallyFinite_preimage_layer hf (hl n))
  have ht := (countable_ofPred_finite_subset hc).image (fun t ↦ ⋃₀ t)
  refine ht.mono ?_
  rintro _ ⟨U, ⟨hk, ho⟩, rfl⟩
  obtain ⟨F, hF, hfin, hu, hf'⟩ := hn U hk U ho Subset.rfl
  refine ⟨Set.preimage f '' F, ⟨hfin.image _, image_mono hF⟩, ?_⟩
  change ⋃₀ (Set.preimage f '' F) = _
  rw [sUnion_image, ← preimage_sUnion, Subset.antisymm hf' hu]

end

end TopologyByExample.CompactOpenTraces
