/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.CoreCompactKNetwork

/-!
# Countable π-character from core-compactness and a σ-locally finite k-network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Core-compact spaces with a σ-locally finite k-network have countable π-character,
answering TBE-OP-11413 in the negative. -/
theorem not_op11413 : ¬FrontierMined.RankedTriple0660 := by
  rintro ⟨X, _, _, hn, _⟩
  have : FirstCountableTopology X := firstCountable_of_coreCompact_sigmaLocallyFiniteKNetwork
  exact hn CountablePiCharacter.of_first

end TopologyByExample.OpenProblems.Resolved
