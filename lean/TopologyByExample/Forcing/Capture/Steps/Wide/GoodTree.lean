/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Iteration.Step.GuideTrees
public import TopologyByExample.Forcing.Capture.Steps.Branch.GuideRows
public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodOrder
import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectTrees

/-!
# Marked trees as covered iterands

The tree adds no countable subsets of ground sets. Once it preserves
the trace chain condition, the other two trace properties and the
detection of positive events follow. The panel supplies the Borel
tests and the estimates at each guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide.GoodOrder

open TransitiveModel CaptureIteration CaptureTraces CaptureFrame CaptureLocate CaptureStep
open CaptureProjection CaptureBranch

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S Ω W U : ZFSet.{u}}

/-- A covered tree step whose forcing preserves the trace chain condition. -/
theorem tree (H : Data V.carrier Ω U) (hv : M ⊆ V.carrier)
    (hb : Base M X S) (hf : Full V.carrier X)
    (rows : GuideRows Ω W (Valid V.carrier Ω U))
    (hp : Panel V.carrier Ω (apply U Ω) S (tests V.carrier X S) U)
    (hl : AllLists M V.carrier Ω S (tests V.carrier X S) U)
    (ht : ∀ G, ∀ hg : IsGeneric H.poset G, TraceCCC (V.extend _ hg).carrier X) :
    GoodOrder M H.poset X Ω W := by
  have h := H.cover rows
  have hb' := hb.lift hv
  have hx := hb'.mem_X
  have hr : GuideRows Ω W fun k p ↦ p ∈ H.poset.P ∧ Marks Ω (guideAt Ω U k) p := rows
  refine ⟨h, H.system.ccc, ?_, ?_, GuideDetection.of_fixed hx (fun _ hg ↦ H.system.fixed hg)
    (fun _ ha ↦ h.cover ha), ?_, ?_⟩
  · exact fun k hk ↦ (H.decisions hk).mono fun _ ha ↦ (hr.condition_iff hk ha).mp
  · exact fun m hm k hk ↦ (GuideProjects.tree H.system hb' hf.sections hm
      (hp.family k hk)).of_iff fun _ ha ↦ hr.condition_iff hk ha
  · exact fun k hk ↦ (GuideEstimate.tree H.system hv hb' hf.sections hp hl hk).mono
      fun _ ha ↦ (hr.condition_iff hk ha).mp
  exact fun _ hg ↦ hf.fixed hx (H.system.fixed hg) (ht _ hg)

end TopologyByExample.Forcing.CaptureWide.GoodOrder
