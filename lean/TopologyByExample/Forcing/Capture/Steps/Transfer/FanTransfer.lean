/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.RequirementLift
public import TopologyByExample.Forcing.Capture.Iteration.Basic.TreeTest
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Accurate

/-!
# The same fan table after a closed enlargement

In paired extensions by the same ccc prefix order, there are no new
sets of naturals. The filters at the nodes therefore remain ultrafilters.
Every nice name for a tree is countable, so the table still includes all
nice names in the larger model. The test for the prescribed stem has the
same truth value for each such name in both extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureWide

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M N : CTM.{u}} {P : ForcingPoset M.carrier} {m U X a s : ZFSet.{u}} {wide : Bool}

/-- An old free ultrafilter is still an ultrafilter if no new reals are added. -/
theorem Narrow.IsUltra.lift (hu : Narrow.IsUltra V U) (h : FixedCounts V W) :
    Narrow.IsUltra W U :=
  ⟨hu.top, h.reals.symm ▸ hu.sub, hu.unbounded, hu.inter, h.reals.symm ▸ hu.ultra⟩

namespace CaptureIteration

/-- The name still supplies node ultrafilters in every generic extension. -/
theorem FanName.lift (H : FanName P U) (h : ClosedOver M N) (hc : HasCCC M.carrier P) :
    FanName (P.lift h.fixed.sub) U :=
  ⟨H.toName.lift h.fixed.sub, fun _ hg t ht ↦
    (H.filters _ hg.of_lift t ht).lift (h.fixed_after hc hg)⟩

end CaptureIteration

end TopologyByExample.Forcing
