/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.Theorems.FirstScottSobriety

/-!
# Coherent locally compact first-countable Scott dcpos

Sobriety rules out these four profiles independently of compactness
and the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FirstScott

open DomainProfiles

/-- TBE-OP-6122 has no witness, since sobriety follows from the positive hypotheses. -/
theorem not_op6122 : ¬ DomainProfile00001000100101010000100 := by
  rintro ⟨X, t, -, hd, hs, -, hl, hc, hf, -, -, -, -, -, hn⟩
  exact hn TopologyByExample.FirstScott.soberSpace

/-- TBE-OP-6123 has no witness, by the same sobriety theorem. -/
theorem not_op6123 : ¬ DomainProfile00001000100101010000101 := by
  rintro ⟨X, t, -, hd, -, hs, -, hl, hc, hf, -, -, -, -, hn⟩
  exact hn TopologyByExample.FirstScott.soberSpace

/-- TBE-OP-6128 is also excluded when compactness is required. -/
theorem not_op6128 : ¬ DomainProfile00001000100111010000100 := by
  rintro ⟨X, t, -, hd, hs, -, hl, hc, hf, -, -, -, -, -, hn⟩
  exact hn TopologyByExample.FirstScott.soberSpace

/-- TBE-OP-6129 is also excluded when compactness and the Baire property are required. -/
theorem not_op6129 : ¬ DomainProfile00001000100111010000101 := by
  rintro ⟨X, t, -, hd, -, hs, -, hl, hc, hf, -, -, -, -, hn⟩
  exact hn TopologyByExample.FirstScott.soberSpace

end TopologyByExample.OpenProblems.Solutions.FirstScott
