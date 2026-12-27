/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.PowerRowsValues

/-!
# An ω-Lindelöf Gδ space of large weight under CH

Apply the finite-power matrix construction to the catalogue statement.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PowerRows

/-- TBE-OP-11306. Under CH there is an ω-Lindelöf Gδ space of weight
strictly greater than the continuum. -/
theorem triple200 (ch : continuum.{0} = ℵ₁) : FrontierMined.RankedTriple0200 := by
  obtain ⟨m, hm⟩ := PowerRows.exists_prepared ch
  exact ⟨m.space, inferInstance, PowerRows.gdelta m, hm.omega, m.weight ch⟩

end TopologyByExample.OpenProblems.Resolved.PowerRows
