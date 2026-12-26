/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodOrder
public import TopologyByExample.Forcing.Capture.Steps.Fan.GuideRows
public import TopologyByExample.Forcing.Capture.Iteration.Step.GuideTrees
import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectTrees
import TopologyByExample.Forcing.Capture.Iteration.Projection.ColumnDetection
import TopologyByExample.Forcing.Capture.Steps.Fan.Centred
import TopologyByExample.Forcing.Capture.Frame.Rank.FanTrace
import TopologyByExample.Forcing.Capture.Frame.Rank.Frame

/-!
# Fans as covered iterands

Both pure projection and the discrepancy estimate use the node
filters. Since the family of stems is countable, its linked parts
also suffice to detect positivity and preserve the trace properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.GoodOrder

open TransitiveModel CaptureIteration CaptureTraces CaptureFrame CaptureLocate CaptureStep

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S Ω W m : ZFSet.{u}}

/-- A guide at a fan consists of the trees with a given stem. -/
theorem fan (F : CaptureFan.System V.carrier) (hv : M ⊆ V.carrier)
    (hb : Base M X S) (hf : Full V.carrier X) (hm : Numbering V.carrier m)
    (hΩ : ZFSet.omega ⊆ Ω)
    (rows : GuideRows Ω W fun k p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m k))
    (hn : ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M V.carrier S (tests V.carrier X S) (F.fan s)) :
    GoodOrder M F.poset X Ω W := by
  have h := CaptureFan.System.cover hm hΩ rows
  have hb' := hb.lift hv
  have hx := hb'.mem_X
  have hl (n) (hn' : n ∈ ZFSet.omega) : CaptureRank.Limits F X n :=
    CaptureRank.limits hb' hf.sections hn' fun _ hs ↦ (hn _ hs).limits
  refine ⟨h, isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred, ?_, ?_,
    rows.fan_detection h hx, ?_, ?_⟩
  · exact fun k hk ↦ (F.decisions (hm.stem_at k)).mono fun _ hp ↦
      (rows.condition_iff hk hp).mp
  · exact fun n hn k hk ↦ (GuideProjects.fan F hx hn hf.ccc (hl n hn)
      (hm.stem_at k)).of_iff fun _ hp ↦ rows.condition_iff hk hp
  · exact fun k hk ↦ (GuideEstimate.fan F hv hb' hf.ccc hf.sections hn
      (hm.stem_at k)).mono fun _ hp ↦ (rows.condition_iff hk hp).mp
  exact fun _ hg ↦ hf.linked hx (CaptureFan.System.linkedProjection hx hf.ccc hl) hg

end TopologyByExample.Forcing.CaptureWide.GoodOrder
