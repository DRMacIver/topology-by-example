/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.PureHom
public import TopologyByExample.Forcing.Boolean.Principal

/-!
# Eventual truth on a pure projection

The filter associated to the Boolean projection tests any open code
for an event by the ordinary projection formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel


open ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f T A t : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- Eventual truth on the filter of a pure projection is exactly the projected event. -/
theorem Answers.eventually_happens (ha : Answers I J) (h : i ⊆ j)
    (x : I.augmented.Generics) (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code J.augmented T A) :
    (∀ᶠ y in germFilter (ha.pureHom h) x, Happens A y.val t) ↔
      Happens (C.rho f i j T A) x.val t := by
  rw [eventually_truth_iff (fun y ↦ he.point_value (trans hT ht) y.property),
    BoundedLatticeHom.comp_apply, ha.pureHom_value h hT ht he, Code.point_value]

end TopologyByExample.Forcing.CaptureIteration.Plan
