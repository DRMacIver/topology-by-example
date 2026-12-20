/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters

/-!
# The non-CH hypothesis in the shift conjugacy question

The catalogue statement for TBE-OP-0385 includes the failure of CH as a conjunct.
Consequently its negation holds under CH regardless of the behavior of the shift.
The conjugacy question in models where CH fails remains open here.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ShiftNonCH

open BetaNatAndUltrafilters

/-- CH contradicts the non-CH conjunct of TBE-OP-0385. This says nothing about the
existence of a conjugating homeomorphism, either under CH or under its negation. -/
theorem not_shiftConjugateToInverseInAut_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ ShiftConjugateToInverseInAut :=
  fun hs => hs.1 h

end TopologyByExample.OpenProblems.Resolved.ShiftNonCH
