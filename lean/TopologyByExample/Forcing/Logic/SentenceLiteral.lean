/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Structure

/-!
# Using a closed sentence inside a larger statement

Reference an existing first-order assertion directly with Holds.
The proof of closedness justifies ignoring the current assignment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


/-- Keep the closedness witness available to both compilers. -/
def stated (φ : ZFFormula) (_ : φ.IsSentence) : ZFFormula := φ

theorem eval_stated (φ : ZFFormula) (hc : φ.IsSentence) (ρ : Nat → M.Domain) :
    M.eval (stated φ hc) ρ ↔ M.Holds φ :=
  (M.holds_iff hc ρ).symm

end TopologyByExample.Forcing.MembershipModel
