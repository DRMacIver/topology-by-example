/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.WideDiscreteObstruction

/-!
# The D-property of the first uncountable power of the real line

Under the continuum hypothesis the closed ranked-support example
fits inside the power at the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.WideDiscrete

open Cardinal

/-- TBE-OP-0373, negative consistency direction. -/
theorem under_ch (ch : continuum.{0} = aleph 1) :
    ¬QagtPartQ2.TkachukRealPowerOmegaOneIsDSpace := by
  apply TopologyByExample.WideDiscrete.reals (I := OrdinalCombinatorics.OmegaOne)
  change continuum ≤ #(Ordinal.omega (0 + 1)).ToType
  rw [mk_toType, Ordinal.card_omega, zero_add, ch]

end TopologyByExample.OpenProblems.Resolved.WideDiscrete
