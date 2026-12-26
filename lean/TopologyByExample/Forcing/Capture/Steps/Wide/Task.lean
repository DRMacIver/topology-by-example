/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Size
public import TopologyByExample.Forcing.Capture.Frame.Formula.Stage
public import TopologyByExample.Forcing.Capture.Steps.Fan.Centred

/-!
# Witnessing ordinary requests by intermediate fan extensions

The model containing the request can be smaller than the full prefix
extension. It need only contain the original ground. Require that the
generic extension lie inside the final model. The assertion about the
order is a parameter, so that the same calendar argument applies to
different orders. The present models answer their requests by fans.

This file was written by Codex and Claude (AI models by OpenAI and Anthropic) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureIteration.Plan CaptureFormula

/-- A condition on the order used at a coordinate `i` for a request `Y`. -/
abbrev Task := ZFSet.{u} → ZFSet.{u} → ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop

/-- Some intermediate model contains the request and has an order answering it, with a
generic inside the final model. -/
def Visit (V W : Set ZFSet.{u}) (i Y : ZFSet.{u}) (R : Task.{u}) : Prop :=
  ∃ N : CTM.{u}, V ⊆ N.carrier ∧ Y ∈ N.carrier ∧
    ∃ Q : ForcingPoset N.carrier, R i Y N Q ∧
      ∃ G, ∃ hg : IsGeneric Q G, (N.extend _ hg).carrier ⊆ W

/-- It suffices for the intermediate model to include a larger ground,
and for its generic extension to be contained in a smaller final model. -/
theorem Visit.mono {V V' W W' : Set ZFSet.{u}} {i Y : ZFSet.{u}} {R : Task.{u}}
    (h : Visit V W i Y R) (hv : V' ⊆ V) (hw : W ⊆ W') : Visit V' W' i Y R := by
  obtain ⟨N, hn, hy, Q, hr, G, hg, hs⟩ := h
  exact ⟨N, hv.trans hn, hy, Q, hr, G, hg, hs.trans hw⟩

/-- Every ordinary request from the final model has a witness. -/
structure Runs (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (R : Task.{u}) : Prop where
  sub : V ⊆ W
  aleph1 : aleph1In W = aleph1In V
  visit : ∀ Y ∈ W, Y ⊆ requests V → ∃ i, Visit V W i Y R

/-- A condition on the system of filters of a fan. -/
abbrev FanTask := ZFSet.{u} → ZFSet.{u} → ∀ N : CTM.{u}, CaptureFan.System N.carrier → Prop

/-- Answer a request by a fan with the given property. -/
def FanTask.task (R : FanTask.{u}) : Task.{u} :=
  fun i Y N Q ↦ ∃ F : CaptureFan.System N.carrier, Q = F.poset ∧ R i Y N F

/-- Every ordinary request from the final model is answered by a fan. -/
abbrev FanRuns (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (R : FanTask.{u}) : Prop := Runs V W R.task

/-- The constant system solving the speed and auxiliary tasks. -/
def ConstantStage (L : Auxiliary.{u}) (Z : ZFSet.{u}) : FanTask.{u} :=
  fun i Y N F ↦ ∃ U, ∃ hu : U ∈ N.carrier, ∃ hh : Narrow.IsUltra N.carrier U,
    F = CaptureFan.const hu hh ∧ Stage L N.carrier U Z i Y

/-- Read a solution for constant systems in its own intermediate model. -/
theorem FanRuns.constant {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    {L : Auxiliary.{u}} {Z Y : ZFSet.{u}} (h : FanRuns V W (ConstantStage L Z))
    (hy : Y ∈ W) (hs : Y ⊆ requests V) :
    ∃ N : CTM.{u}, V ⊆ N.carrier ∧ Y ∈ N.carrier ∧
      ∃ U, ∃ hu : U ∈ N.carrier, ∃ hh : Narrow.IsUltra N.carrier U,
        (∃ i, Stage L N.carrier U Z i Y) ∧
          ∃ G, ∃ hg : IsGeneric (CaptureFan.poset hu hh) G, (N.extend _ hg).carrier ⊆ W := by
  obtain ⟨i, N, hn, hY, _, ⟨F, rfl, U, hu, hh, rfl, ht⟩, G, hg, he⟩ := h.visit Y hy hs
  exact ⟨N, hn, hY, U, hu, hh, ⟨i, ht⟩, G, hg, he⟩

end TopologyByExample.Forcing.CaptureWide
