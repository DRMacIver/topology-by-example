/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Marked.Basic
public import TopologyByExample.Forcing.Boolean.Expressions

/-!
# Marking a set and its power set

Mark an arbitrary name and its power set in the extension. Transporting the
second mark carries the original collection of subsets. Further forcing can
enlarge the power set of the first mark.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Marked

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Mark a named set and its power set as computed in the first extension. -/
def withPowerOf (σ : P.Name) : Marked M where
  poset := P
  Label := Bool
  mark
    | false => σ
    | true => σ.powerset

/-- Mark a ground set and the family of all its subsets after forcing. -/
def withPower (P : ForcingPoset M.carrier) {A : ZFSet.{u}} (ha : A ∈ M.carrier) : Marked M :=
  withPowerOf (P.checkName ha)

end TopologyByExample.Forcing.Marked
