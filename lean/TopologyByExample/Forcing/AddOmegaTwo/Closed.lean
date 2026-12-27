/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.Poset
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Closure of `Add(ω₂, κ)`

The poset `Add(ω₂, κ)` is closed below `ω₂`: decreasing sequences of length at most `ω₁` have lower
bounds. In particular it is countably closed.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Unions give lower bounds for the decreasing sequences of length at most `ω₁`. -/
theorem addOmega2Poset_closedBelow {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    ClosedBelow (addOmega2Poset M κ hκM) (aleph2In M) :=
  .of_partial_functions aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    (mem_addOmega2Poset_P hκM) (addOmega2Poset_le_iff hκM)

/-- In particular this forcing is countably closed. -/
theorem addOmega2Poset_countablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega2Poset M κ hκM) :=
  (isCountablyClosedIn_iff_isSigmaClosed _).mpr
    ((addOmega2Poset_closedBelow hκM).sigma (isOrdinal_aleph2In.isTransitive _
      aleph1In_mem_aleph2In omega_mem_aleph1In))

end TopologyByExample.Forcing
