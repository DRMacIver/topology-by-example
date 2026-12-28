/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.IdealPreservation

/-!
# The CH premise in the ideal preservation problem

The conditional proposition holds when CH fails. The construction of an ideal
separating the two preservation properties under CH remains open here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.IdealPremise

/-- TBE-OP-11739 holds vacuously in the absence of CH. -/
public theorem of_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) :
    IdealPreservation.definableRamseyNotPPoint :=
  fun hch ↦ (h hch).elim

end TopologyByExample.OpenProblems.Resolved.IdealPremise
