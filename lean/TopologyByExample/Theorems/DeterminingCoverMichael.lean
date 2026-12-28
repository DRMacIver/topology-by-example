/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeterminingCoverPieces
public import TopologyByExample.Spaces.MichaelLine

/-!
# A countable determining cover of the Michael line

The rational subspace and the irrational points with one rational
point adjoined at a time test openness. Every member is metrizable,
even though the entire line is not.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeterminingCover

theorem michael :
    ParacompactSpace MichaelLine ∧ T2Space MichaelLine ∧
      FirstCountableTopology MichaelLine ∧ ¬MetrizableSpace MichaelLine ∧
      ∃ c : Cover MichaelLine, c.family.Countable ∧ ∀ P ∈ c.family, MetrizableSpace P := by
  refine ⟨inferInstance, inferInstance, inferInstance, fun hm ↦ ?_, ?_⟩
  · exact MichaelLine.not_perfectlyNormalSpace inferInstance
  let S := {x : MichaelLine | ¬ Irrational (MichaelLine.toReal x)}
  have hs : S.Countable := by
    apply ((countable_range ((↑) : ℚ → ℝ)).preimage MichaelLine.toReal.injective).mono
    intro x hx
    exact not_not.mp hx
  exact countable_cover hs (fun x hx ↦ MichaelLine.isOpen_singleton (not_not.mp hx))

end TopologyByExample.DeterminingCover
