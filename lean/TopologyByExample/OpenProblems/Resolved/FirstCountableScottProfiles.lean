/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Theorems.FirstCountableScottSobriety

/-!
# First-countable locally compact Scott dcpos

Sobriety excludes the four proposed combinations of compactness
and the Baire property. No coherence hypothesis is needed.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FirstCountableScottProfiles

open DomainProfiles

/-- TBE-OP-6120. No such noncompact non-Baire space exists. -/
theorem not_6120 : ¬ DomainProfile00001000100101000000100 := by
  rintro ⟨X, _, _, hd, hs, _, hl, _, hf, _, _, _, _, _, hn⟩
  exact hn FirstCountableScott.soberSpace

/-- TBE-OP-6121. The noncompact Baire alternative is impossible too. -/
theorem not_6121 : ¬ DomainProfile00001000100101000000101 := by
  rintro ⟨X, _, _, hd, _, hs, _, hl, _, hf, _, _, _, _, hn⟩
  exact hn FirstCountableScott.soberSpace

/-- TBE-OP-6126. Compactness does not allow a non-Baire counterexample. -/
theorem not_6126 : ¬ DomainProfile00001000100111000000100 := by
  rintro ⟨X, _, _, hd, hs, _, hl, _, hf, _, _, _, _, _, hn⟩
  exact hn FirstCountableScott.soberSpace

/-- TBE-OP-6127. The compact Baire alternative is impossible too. -/
theorem not_6127 : ¬ DomainProfile00001000100111000000101 := by
  rintro ⟨X, _, _, hd, _, hs, _, hl, _, hf, _, _, _, _, hn⟩
  exact hn FirstCountableScott.soberSpace

end TopologyByExample.OpenProblems.Resolved.FirstCountableScottProfiles
