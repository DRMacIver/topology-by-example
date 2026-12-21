/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit
public import TopologyByExample.Spaces.UpperChain.Alpha
public import TopologyByExample.Spaces.UpperChain.Order
public import TopologyByExample.Spaces.UpperChain.Local
public import TopologyByExample.Spaces.UpperChain.Preservation
import TopologyByExample.Theorems.SeparationMore

/-!
# The space of negative coordinate tests under a Scott chain

A countable upper chain removes isolated points and provides connected
neighbourhoods. The lower space is closed, so it still witnesses the
failure of pseudoradiality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace UpperChain

variable {K : Type} [TopologicalSpace K]

local notation "ι₀" => Point.lower (K := K)
local notation "ι₁" => Point.upper (K := K)

/-- The upper trace is countable and the lower space is closed. -/
theorem tight_of_lower (h : CountablyTightSpace K) : CountablyTightSpace (Point K) := by
  constructor
  intro A x hx
  have he : A = ι₀ '' (ι₀ ⁻¹' A) ∪ (A ∩ range ι₁) := by
    rw [image_preimage_eq_inter_range, ← inter_union_distrib_left, cover, inter_univ]
  rw [he, closure_union] at hx
  rcases hx with hx | hx
  · rw [lowerEmbedding.isClosedMap.closure_image_eq_of_continuous
      lowerEmbedding.continuous] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    obtain ⟨C, hc, hcount, hyc⟩ := h.out _ _ hy
    refine ⟨ι₀ '' C, image_subset_iff.mpr hc, hcount.image _, ?_⟩
    rw [lowerEmbedding.isClosedMap.closure_image_eq_of_continuous lowerEmbedding.continuous]
    exact mem_image_of_mem _ hyc
  · exact ⟨_, inter_subset_left, (countable_range ι₁).mono inter_subset_right, hx⟩

end UpperChain

namespace NegativeChain

/-- The negative splitting space with the Scott chain above it. -/
abbrev Space := UpperChain.Point NegativeSplit.Space

/-- The lower space is closed and countably tight. -/
theorem tight : CountablyTightSpace Space := UpperChain.tight_of_lower NegativeSplit.tight

/-- The closed subspace obstructs pseudoradiality. -/
theorem not_pseudo : ¬RadialMore.Pseudo Space := UpperChain.not_pseudo NegativeSplit.not_pseudo

/-- Compact generation passes to the chain extension. -/
theorem generated : CompactlyGeneratedSpace Space :=
  UpperChain.generated_of_lower NegativeSplit.generated

/-- Converging sets admit a diagonal capturing infinitely many infinite intersections. -/
theorem alpha : Alpha.Space .three Space :=
  UpperChain.alphaThree (Alpha.two_three (Alpha.one_two NegativeSplit.alpha))

/-- The chain adds only countably many points. -/
theorem size : #Space ≤ 2 ^ continuum := UpperChain.cardinal NegativeSplit.size

/-- The lower space is spectral and hence quasi-sober. -/
theorem quasiSober : QuasiSober Space := by
  have := NegativeSplit.spectral
  exact UpperChain.quasiSober

/-- Coherence follows from spectrality below and compactness of every subset above. -/
theorem coherent : CoherentSpace Space := by
  have := NegativeSplit.spectral
  exact UpperChain.coherent_of_lower Spectral.coherent

end NegativeChain

end TopologyByExample
