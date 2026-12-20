/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook

/-!
# Cozero sets of uncountably stratifiable spaces

The intersection hypothesis already ensures that every zero set is open, so each finite
cozero cover is itself a clopen refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.KappaStratifiableCozero

open Set Cardinal EncyclopediaAndHandbook

/-- TBE-OP-4436 follows from the countable intersection property alone. -/
theorem stronglyZeroDimensional : UncountableRegularOmegaMuStratifiableStronglyZeroDim := by
  intro κ hk _ X _ hs n f hf
  refine ⟨n, fun i ↦ {x | f i x ≠ 0}, fun i ↦ ⟨?_, i, Subset.rfl⟩, hf⟩
  have hg : IsGδ {x | f i x = 0} :=
    (isClosed_singleton (X := ℝ) (x := 0)).isGδ.preimage (f i).continuous
  have ho : IsOpen {x | f i x = 0} := by
    obtain ⟨T, hT, hc, he⟩ := hg
    rw [he]
    exact hs.2.1 T ((mk_le_aleph0_iff.mpr hc.to_subtype).trans_lt hk) hT
  exact ⟨ho.isClosed_compl, (isClosed_eq (f i).continuous continuous_const).isOpen_compl⟩

end TopologyByExample.OpenProblems.Resolved.KappaStratifiableCozero
