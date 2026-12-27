/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRealisation
public import TopologyByExample.Spaces.TwinPatchCompression
public import TopologyByExample.Spaces.TwinPatchParacompact

/-!
# A countably paracompact space with coincident metric images

The full request construction gives one counterexample which is
simultaneously first countable and locally compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Filter Set TopologicalSpace

/-- A first countable locally compact counterexample to submetrizability. -/
theorem counterexample :
    ∃ M : System, T35Space M.Space ∧ FirstCountableTopology M.Space ∧
      LocallyCompactSpace M.Space ∧ CountablyParacompactSpace M.Space ∧
      (∀ A : Set M.Space, ¬A.Countable → ∃ x, AccPt x (𝓟 A)) ∧
      IsGδ (diagonal M.Space) ∧ ¬SubmetrizableSpace M.Space := by
  have := scheduled.system.clopen_basis
  exact ⟨scheduled.system, inferInstance, inferInstance, inferInstance,
    scheduled_rich.countably_paracompact, scheduled_rich.extent, scheduled.system.diagonal,
    scheduled_rich.not_submetrizable⟩

end TopologyByExample.TwinPatches
