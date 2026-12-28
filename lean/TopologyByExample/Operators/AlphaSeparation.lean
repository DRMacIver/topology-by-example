/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.NowhereDenseRefinement
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Submetrizable

/-!
# Separation properties of the α-topology

The refinement preserves both submetrizability and the condition that
countable sets be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NowhereDenseRefinement

variable {X : Type*} [TopologicalSpace X]

/-- A countable set closed originally is still closed in the refinement. -/
theorem countableSetsClosed [CountableSetsClosed X] :
    CountableSetsClosed (NowhereDenseRefinement X) := by
  constructor
  intro S hs
  simpa only [preimage_image_eq _ forget.injective] using
    (CountableSetsClosed.out _ (hs.image forget)).preimage continuous_forget

/-- The coarser metrizable topology still witnesses submetrizability. -/
theorem submetrizable [h : SubmetrizableSpace X] :
    SubmetrizableSpace (NowhereDenseRefinement X) := by
  have ht := h.exists_metrizable_le.choose_spec.1
  have hm := h.exists_metrizable_le.choose_spec.2
  refine ⟨⟨h.exists_metrizable_le.choose.induced forget, ?_, ?_⟩⟩
  · exact (continuous_iff_le_induced.mp continuous_forget).trans (induced_mono ht)
  · exact @IsEmbedding.metrizableSpace _ X (h.exists_metrizable_le.choose.induced forget)
      h.exists_metrizable_le.choose hm forget
      (@IsEmbedding.mk _ X (h.exists_metrizable_le.choose.induced forget)
        h.exists_metrizable_le.choose forget
        (@IsInducing.induced _ X h.exists_metrizable_le.choose forget) forget.injective)

end TopologyByExample.NowhereDenseRefinement
