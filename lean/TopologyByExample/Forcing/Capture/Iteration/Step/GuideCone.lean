/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Step.GuideEstimate
public import TopologyByExample.Forcing.Capture.Steps.Cone.Words

/-!
# Guide estimates for positive cones

Use the intrinsic word estimate of the filter as a one-step guide
estimate with the recognized conditions given by filter membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStep.GuideEstimate

open TransitiveModel CaptureTraces

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}} {X n U : ZFSet.{u}}

/-- A guide capturing all Borel arrays supplies the required list. -/
theorem cone (C : PositiveCone V.carrier X n) (hv : M ⊆ V.carrier)
    (hc : TraceCCC V.carrier X) (hg : C.Guide U) (hl : C.Captures M U) :
    GuideEstimate M C.poset X (fun p ↦ p ∈ U) := by
  intro m hm c hw Y H ha E he
  obtain ⟨L, hL, hh⟩ := C.words hv hc hm hg hl hw ha he
  refine ⟨_, hL, fun t ht D hd ↦ ?_⟩
  obtain ⟨p, hp, hh'⟩ := hh _ ht D hd
  refine ⟨_, hg.filter.subset hp, hp, fun K hk hpk a ha had hat ↦ ?_⟩
  obtain ⟨q, hq, hf⟩ := hh' _ hk hpk _ ha had hat
  exact ⟨_, hg.filter.subset hq, hq, hf⟩

end TopologyByExample.Forcing.CaptureStep.GuideEstimate
