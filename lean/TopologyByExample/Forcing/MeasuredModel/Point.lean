/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Bounded
public import TopologyByExample.Forcing.PointKept.System
public import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.ProperPreservation.TotallyProper

/-!
# Points which avoid narrow slaloms, and posets with the Laver property

Proper posets with the Laver property have the one-step property for the system of tests given by a
point and the narrow slaloms. This holds in particular for Laver forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionTight ProperPreservation RandomGuess PointKept

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {l : ℕ → ℕ} {x : ℕ → Bool} {ρ : ZFSet.{u}}

/-- The rates of narrow slaloms are bounded. -/
theorem isBounded_rate (h : ρ ∈ rates.{u} l) :
    IsBounded (pointSystem x) (rates l) inclusions ρ where
  finite := finite_rate h
  merge := merge_rate h

/-- **Proper posets with the Laver property keep points off narrow slaloms.** -/
theorem exists_oneStepR_point (hL : HasLaverProperty P) (hP : IsProperIn M.carrier P)
    (hx : {i | x i = true} ∈ reals M.carrier) :
    ∃ z ∈ M.carrier, OneStepR M (pointSystem x) (rates l) P z :=
  exists_oneStepR hL hP (isIn_pointSystem hx) rfl inclusions_mem
    (fun _ _ h ↦ notMem_bad_of_inclusion h) fun _ ↦ isBounded_rate

/-- Laver forcing keeps points off narrow slaloms. -/
theorem exists_oneStepR_point_laver (hx : {i | x i = true} ∈ reals M.carrier) :
    ∃ z ∈ M.carrier, OneStepR M (pointSystem x) (rates l) (laverPoset M.carrier) z :=
  exists_oneStepR_point hasLaverProperty_laver laverPoset_isProper hx

end TopologyByExample.Forcing.MeasuredModel
