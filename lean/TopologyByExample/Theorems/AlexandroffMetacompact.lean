/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Spaces.AlexandroffPlank

/-!
# Failure of metacompactness in the Alexandroff plank

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology OnePoint
namespace TopologyByExample.AlexandroffPlank

/-- The bottom edge is a closed embedded copy of the countable ordinals. -/
theorem isClosedEmbedding_bottom :
    IsClosedEmbedding (fun x : OmegaOne ↦ col x zero) := by
  refine ⟨IsEmbedding.of_comp
    (continuous_col_uncurry.comp (continuous_id.prodMk continuous_const))
    (continuous_fst.comp continuous_toP) isOpenEmbedding_coe.isEmbedding, ?_⟩
  have he : range (fun x : OmegaOne ↦ col x zero) = bottom := by
    ext z
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨rfl, coe_ne_infty x⟩
    · rintro ⟨hy, hx⟩
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.mp hx
      refine ⟨x, ?_⟩
      change ofP ((x : OnePoint OmegaOne), zero) = z
      rw [← ofP_toP z]
      congr 1
      exact Prod.ext hx hy.symm
  rw [he]
  exact not_separated.1

/-- The Alexandroff plank is not metacompact. -/
theorem not_metacompactSpace : ¬ MetacompactSpace AlexandroffPlank := by
  intro h
  let := h
  let : MetacompactSpace OmegaOne := isClosedEmbedding_bottom.metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

end TopologyByExample.AlexandroffPlank
