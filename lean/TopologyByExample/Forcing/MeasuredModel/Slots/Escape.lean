/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Rows
public import TopologyByExample.Forcing.MeasuredModel.Slots.Separation

/-!
# Preservation of escapes by the measured splitting tasks

For the splitting family built from a ground with slots, the reserved digit separates
each member of a finite set of promises from the others. Hence every splitting task
preserves escapes. This holds independently of the choice of the other iterands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open TransitiveModel BoundedQSet CreatureModel ProperIteration TrivialInPowerRows

variable {M : CTM.{u}} {F : SplittingPoset M} {U : ZFSet.{u} → Set ℕ}
  {D : CreatureQSet.Params M.carrier} {ι r b : ZFSet.{u}}

/-- Measured splitting tasks preserve escapes on the separated ground family. -/
theorem Ground.supplies_escape (hB : Ground M.carrier ι r U) (hb : b ∈ M.carrier)
    (hD : IsMeasured M U D) (hF : F.E = fullDescribed D) :
    Supplies (F.E.spec hb) fun N Q ↦ KeepsEscape N.carrier Q := by
  obtain ⟨P, hP, hp⟩ := hB.separated hD.functions
  refine F.E.supplies_spec hb fun N hN d g hd hg ↦ ?_
  rw [poset_eq hF hN hd hg]
  exact hp.keepsEscape hP hN (target_mem (hN aleph1In_mem) hd hg)

end TopologyByExample.Forcing.MeasuredModel.Slots
