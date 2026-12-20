/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Fault

/-!
# Possible initial segments of a name for a real

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

/-- Agreement of the membership bits strictly below k. -/
def Match (k z x : ZFSet.{u}) : Prop := ∀ j ∈ k, (j ∈ x ↔ j ∈ z)

/-- A generic through c can realize the prescribed finite pattern. -/
def Possible {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (x i z c : ZFSet.{u}) : Prop :=
  ∃ G, IsGeneric P G ∧ c ∈ G ∧ Match i z (val G x)

end MillerApprox

end TopologyByExample.Forcing
