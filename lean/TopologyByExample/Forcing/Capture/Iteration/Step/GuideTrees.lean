/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep
public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame
public import TopologyByExample.Forcing.Capture.Iteration.Step.GuideEstimate
public import TopologyByExample.Forcing.Capture.Steps.Branch.Words
import TopologyByExample.Forcing.Capture.Iteration.Step.Finite
import TopologyByExample.Forcing.Capture.Localize.Lists.Pure

/-!
# Guide estimates for tree forcings

For a fan the conditions recognized at a guide are the trees with
the prescribed stem. A tall tree uses the regions marked at the
given index of a panel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep.GuideEstimate

open TransitiveModel CaptureTraces CaptureFrame

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X S s Ω π U k : ZFSet.{u}}

/-- Pure localization at a fan stem, followed by finitely many pure decisions. -/
theorem fan (F : CaptureFan.System V.carrier) (hv : M ⊆ V.carrier)
    (hb : Base V.carrier X S) (hc : TraceCCC V.carrier X) (hs : Sections V.carrier X)
    (hn : ∀ s ∈ finSeqs ZFSet.omega,
      Capture.Trace.NodeFilter M V.carrier S (tests V.carrier X S) (F.fan s))
    (hst : s ∈ finSeqs ZFSet.omega) : GuideEstimate M F.poset X (fun p ↦ F.Stem p s) := by
  intro m hm c hw Y H ha E he
  have hl : CaptureRank.Limits F X m :=
    CaptureRank.limits hb hs hm fun _ hs ↦ (hn _ hs).limits
  obtain ⟨L, hL, hh⟩ := he.pure hv hb hs hm hc hl (fun _ hs ↦ (hn _ hs).lists) hw ha
  refine ⟨_, hL, fun t ht D hd ↦ ?_⟩
  obtain ⟨p, hp, hst', hh'⟩ := hh _ hst _ ht
  obtain ⟨q, hq, hqs, h⟩ := replace_list (fun _ h ↦ (he.borel _ h).toCode)
    (trans (tuples_mem _ hb.mem_X _ (trans omega_mem hm)) ht) hp hst'
    (fun K hK hk a ha' ↦ by
      obtain ⟨j, hj, y, -, rfl⟩ := ZFSet.mem_prod.mp (ha.sub ha')
      exact hh' _ hK hk _ hj _ ha') hd
  exact ⟨_, hq, hqs, fun _ hk hq _ ha hd he ↦
    CaptureRank.value_iff.mp (h _ hk hq _ ha hd he)⟩

/-- The common-level list estimate for a panel applies at each marked guide. -/
theorem tree (T : CaptureBranch.Tall V.carrier Ω π) (hv : M ⊆ V.carrier)
    (hb : Base V.carrier X S) (hs : Sections V.carrier X)
    (hp : CaptureBranch.Panel V.carrier Ω π S (tests V.carrier X S) U)
    (hl : CaptureBranch.AllLists M V.carrier Ω S (tests V.carrier X S) U)
    (hk : k ∈ Ω) : GuideEstimate M T.poset X
      (CaptureBranch.Marks Ω (CaptureBranch.guideAt Ω U k)) := by
  intro m hm c hw Y H ha E he
  obtain ⟨L, hL, hh⟩ := T.words hp he hv hb hs hm hl hw ha
  exact ⟨_, hL, hh _ hk⟩

end TopologyByExample.Forcing.CaptureStep.GuideEstimate
