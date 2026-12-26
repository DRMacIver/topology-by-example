/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Comparison
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanTransfer
public import TopologyByExample.Wip.SmallModel.TreeTransfer
public import TopologyByExample.Forcing.Capture.Steps.Branch.Link
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Link

/-!
# From a table in the earlier preparation to a successor link

A comparison identifies the two prefix orders. The table chosen
in the smaller model then presents the same successor coordinate
in the full preparation. In both cases only the row equation needs
to be supplied in addition to the local table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.Comparison

open CaptureIteration CaptureIteration.Plan

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {wide : Bool}
  {C : Plan N.carrier wide} {i f m U X : ZFSet.{u}} {I : C.Iter f (insert i i)}

/-- The last coordinate is the fan described by the old table. -/
theorem fan (c : Comparison P I.prev.poset) (L : Table P m U X wide)
    (he : apply f i = row M.carrier P.P P.le X wide) : Link I m U X := by
  refine ⟨?_, he.trans (c.row_eq (fun _ h ↦ L.name h)).symm⟩
  rw [c.eq]
  exact L.lift c.over c.earlier_ccc

/-- The last coordinate is the tree described by the old table. -/
theorem tree {C : Plan N.carrier true} {I : C.Iter f (insert i i)}
    (c : Comparison P I.prev.poset) (L : CaptureBranch.Table P U X)
    (he : apply f i = row M.carrier P.P P.le X true) : CaptureBranch.Link I U X := by
  refine ⟨?_, he.trans (c.row_eq (fun _ h ↦ L.name h)).symm⟩
  rw [c.eq]
  exact L.lift c.over

end TopologyByExample.Forcing.CaptureWide.Comparison
