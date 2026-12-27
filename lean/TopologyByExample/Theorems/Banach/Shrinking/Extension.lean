/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Michael

/-!
# Extending continuous functions with values in a Banach space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Banach

/-- Banach-valued continuous functions extend along every closed embedding
into a paracompact Hausdorff space. -/
theorem exists_extension_of_isClosedEmbedding {X Y E : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [ParacompactSpace Y] [T2Space Y]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
    {i : X → Y} (hi : IsClosedEmbedding i) {f : X → E} (hf : Continuous f) :
    ∃ g : Y → E, Continuous g ∧ ∀ x, g (i x) = f x := by
  let e := hi.isEmbedding.toHomeomorph
  obtain ⟨g, hg, -, he⟩ := exists_selection_extension (φ := fun _ : Y ↦ (univ : Set E))
    LowerHemicontinuous.const (fun _ ↦ univ_nonempty) (fun _ ↦ convex_univ)
    (fun _ ↦ isClosed_univ) hi.isClosed_range (hf.comp e.symm.continuous)
    (fun _ ↦ mem_univ _)
  exact ⟨g, hg, fun x ↦ (he (e x)).trans (congrArg f (e.symm_apply_apply x))⟩

end TopologyByExample.Banach
