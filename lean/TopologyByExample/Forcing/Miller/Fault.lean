/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples

/-!
# A bounded test for failure of approximation

Rows of U code candidate reals. The relation V gives bounds, with
the empty row interpreted as no lower bound. This convention makes the
test usable for arbitrary names, even before deciding their values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

/-- The test at precision k is active at i and none of the first l rows
of the code agrees with z to that precision. -/
def Fault (U V l i k z : ZFSet.{u}) : Prop :=
  ((∃ b ∈ i, ZFSet.pair k b ∈ V) ∨ (∀ b ∈ ZFSet.omega, ZFSet.pair k b ∉ V)) ∧
    ¬ ∃ a ∈ l, ∀ j ∈ k, (j ∈ z ↔ ZFSet.pair a j ∈ U)

end MillerApprox

end TopologyByExample.Forcing
