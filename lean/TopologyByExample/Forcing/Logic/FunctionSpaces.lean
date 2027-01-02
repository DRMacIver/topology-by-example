/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Products

/-!
# Function spaces and initial segments

The codomain can be any object. Two is the second von Neumann
ordinal, defined without an assumption of Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable (M : MembershipModel.{u})

/-- The von Neumann ordinal two. -/
def Two (b : M.Domain) : Prop := ∃ z, M.IsZero z ∧ ∃ o, M.Next z o ∧ M.Next o b

derive_membership Two unfolding IsZero Next

/-- R consists of exactly the internal functions from X to Y. -/
def FunctionSpace (X Y R : M.Domain) : Prop := ∀ f, f ∈ R ↔ M.Maps X Y f

derive_membership FunctionSpace

/-- A function into Y with domain a natural number. -/
def FiniteString (w Y s : M.Domain) : Prop := ∃ n ∈ w, M.Maps n Y s

derive_membership FiniteString

end TopologyByExample.Forcing.MembershipModel
