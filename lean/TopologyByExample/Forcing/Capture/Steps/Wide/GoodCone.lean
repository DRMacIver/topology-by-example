/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodOrder
public import TopologyByExample.Forcing.Capture.Steps.Cone.GuideRows
import TopologyByExample.Forcing.Capture.Steps.Cone.Preservation
import TopologyByExample.Forcing.Capture.Iteration.Step.GuideCone
import TopologyByExample.Forcing.Capture.Iteration.Projection.ColumnDetection
import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectCone

/-!
# Positive cones as covered iterands

The members of the cover are the filters selected by the panel.
All trace properties are preserved by the intrinsic cone order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.GoodOrder

open TransitiveModel CaptureTraces CaptureLocate CaptureStep

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X Ω W n : ZFSet.{u}}

/-- A cone with a panel supplies all the successor hypotheses. -/
theorem cone (C : PositiveCone V.carrier X n) (hv : M ⊆ V.carrier)
    (hr : X ⊆ omegaFunsIn V.carrier) (hf : Full V.carrier X) (hp : C.Panel M Ω W) :
    GoodOrder M C.poset X Ω W where
  cover := hp.cover
  ccc := C.ccc hf.ccc
  decisions _ hk := (hp.guide _ hk).event_decisions hf.ccc
  projects _ hm _ hk := GuideProjects.cone C (hp.guide _ hk) hf.ccc hm
  detection := hp.detection hr hf.ccc hf.sections hf.fresh
  estimates _ hk := GuideEstimate.cone C hv hf.ccc (hp.guide _ hk) (hp.captures _ hk)
  full _ hg :=
    ⟨⟨C.traceCCC hr hf.ccc hf.sections hf.fresh hg, C.sections hr hf.ccc hf.sections hf.fresh hg⟩,
      C.freshSections hr hf.ccc hf.sections hf.fresh hg⟩

end TopologyByExample.Forcing.CaptureWide.GoodOrder
