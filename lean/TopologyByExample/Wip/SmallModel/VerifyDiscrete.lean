/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.SmallModel.SeedLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.VerifiedRow
public import TopologyByExample.Forcing.Capture.Steps.Wide.Discrete

/-!
# A countable discrete choice as a verified row

The lifted discrete family has exactly the given comparison row.
This permits a discrete choice at any coordinate, in particular
at the initial one, without a separate preservation argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.VerifiedRow

open TransitiveModel CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true} {i f y X T : ZFSet.{u}}
  {I : C.Iter f i} {P : ForcingPoset M.carrier} {S : Seed P true}

/-- A discrete dense family on a countable order gives a verified row. -/
theorem discrete (hf : ZFSet.IsFunc i T f) (hy : y ∈ T) (hd : S.Discrete)
    (he : y = S.row C i) (hc : IsCountableIn M.carrier P.P) : VerifiedRow I X y := by
  refine ⟨S.law ((CaptureTraces.last_append hf hy).trans he), ?_⟩
  intro N B g J c eq p l
  have h := c.over.fixed
  have hpool : B.pool i = C.pool i := congrArg ForcingPoset.P c.eq
  exact l.discrete p (hd.lift h.sub h.aleph1)
    (eq.trans (he.trans (S.row_lift h.sub h.aleph1 hpool).symm)) (h.up hc)

/-- A seed selecting an element of a countable set is a special case. -/
theorem selector {Y : ZFSet.{u}} {hY : Y ∈ M.carrier} {S : Seed (Lottery.selector hY) true}
    (hf : ZFSet.IsFunc i T f) (hy : y ∈ T) (hd : S.Discrete)
    (he : y = S.row C i) (hc : IsCountableIn M.carrier Y) : VerifiedRow I X y :=
  discrete hf hy hd he (isCountableIn_insert hY hY hc)

end TopologyByExample.Forcing.CaptureWide.VerifiedRow
