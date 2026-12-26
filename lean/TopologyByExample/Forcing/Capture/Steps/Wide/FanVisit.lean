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
generic extension by the fan lie inside the final model. The assertion
about the system of ultrafilters is a parameter, so that the same
calendar argument applies to different kinds of fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureIteration.Plan CaptureFormula

/-- A condition on the system chosen at a coordinate for a request. -/
abbrev FanTask := ZFSet.{u} → ZFSet.{u} → ∀ N : CTM.{u}, CaptureFan.System N.carrier → Prop

/-- Some intermediate model contains the request and admits the
prescribed fan generic inside the final model. -/
def FanVisit (V W : Set ZFSet.{u}) (i Y : ZFSet.{u}) (R : FanTask.{u}) : Prop :=
  ∃ N : CTM.{u}, V ⊆ N.carrier ∧ Y ∈ N.carrier ∧
    ∃ F : CaptureFan.System N.carrier, R i Y N F ∧
      ∃ G, ∃ hg : IsGeneric F.poset G, (N.extend _ hg).carrier ⊆ W

/-- It suffices for the intermediate model to include a larger ground,
and for its generic extension to be contained in a smaller final model. -/
theorem FanVisit.mono {V V' W W' : Set ZFSet.{u}} {i Y : ZFSet.{u}} {R : FanTask.{u}}
    (h : FanVisit V W i Y R) (hv : V' ⊆ V) (hw : W ⊆ W') : FanVisit V' W' i Y R := by
  obtain ⟨N, hn, hy, F, hr, G, hg, hs⟩ := h
  exact ⟨N, hv.trans hn, hy, F, hr, G, hg, hs.trans hw⟩

/-- Every ordinary request from the final model has a witness. -/
structure FanRuns (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (R : FanTask.{u}) : Prop where
  sub : V ⊆ W
  aleph1 : aleph1In W = aleph1In V
  visit : ∀ Y ∈ W, Y ⊆ requests V → ∃ i, FanVisit V W i Y R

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
  obtain ⟨i, N, hn, hY, F, ⟨U, hu, hh, rfl, ht⟩, G, hg, he⟩ := h.visit Y hy hs
  exact ⟨N, hn, hY, U, hu, hh, ⟨i, ht⟩, G, hg, he⟩

end TopologyByExample.Forcing.CaptureWide
