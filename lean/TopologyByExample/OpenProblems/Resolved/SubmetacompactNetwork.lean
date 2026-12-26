/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Theorems.NetworkSubmetacompact

/-!
# Countable paracompactness and a σ-locally finite network

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- Countably paracompact spaces with σ-locally finite networks are submetacompact,
answering TBE-OP-11276 in the negative. -/
theorem not_op11276 : ¬FrontierMined.RankedTriple0078 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn SigmaLocallyFiniteNetwork.submetacompact_of_countablyParacompact

end TopologyByExample.OpenProblems.Resolved
