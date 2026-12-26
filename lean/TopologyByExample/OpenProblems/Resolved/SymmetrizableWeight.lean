/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Theorems.SymmetrizableSize

/-!
# A cardinality obstruction for symmetrizable spaces under CH

The bound for weight at most aleph one applies to the proposed example under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- CH rules out an example for TBE-OP-11381. -/
theorem not_op11381_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬FrontierMined.RankedTriple0557 := by
  rintro ⟨X, _, hlarge, hsymm, hw⟩
  exact hlarge (Develop.cardinal_le_continuum_of_weight_ch hCH hsymm hw)

end TopologyByExample.OpenProblems.Resolved
