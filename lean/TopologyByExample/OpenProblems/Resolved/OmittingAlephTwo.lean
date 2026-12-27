/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Omission
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions

/-!
# A regular T₁ space omitting ℵ₂ in ZFC

This applies the Goldstern–Judah–Shelah closed-set gap to TBE-OP-3388.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Goldstern, Judah and Shelah's affirmative solution to TBE-OP-3388. -/
theorem tbeOp3388 : CardinalInvariantsAndPartitions.RegularSpaceOmittingAlephTwoZfc := by
  obtain ⟨X, τ, hr, ht, hm, hs⟩ := OmittingAlephTwo.exists_omitting_both
  exact ⟨X, τ, hr, ht, hm, fun s h ↦ (hs s h).2⟩

end TopologyByExample.OpenProblems.Solutions
