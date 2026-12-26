/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Detection
public import TopologyByExample.Forcing.Capture.Steps.Cone.Projection

/-!
# Detection by a panel of cone filters

The positive projection property of a panel gives exactly detection
at one member of the cover by its filters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone.Panel

open TransitiveModel CaptureTraces CaptureProjection CaptureStart

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : CTM.{u}}
  {X n Ω W : ZFSet.{u}} {C : PositiveCone V.carrier X n}

/-- A panel of cone guides detects possible positive interpretations. -/
theorem detection (h : C.Panel M Ω W) (hr : X ⊆ omegaFunsIn V.carrier)
    (hc : TraceCCC V.carrier X) (hs : Sections V.carrier X) (hf : FreshSections V.carrier X) :
    GuideDetection C.poset X Ω (fun k p ↦ p ∈ apply W k) := by
  intro m hm E he hp
  obtain ⟨k, hk, hh⟩ := h.positive_projection hr hc hs hf hm he hp
  refine ⟨_, hk, positive_mono hh fun t ht ↦ ?_⟩
  obtain ⟨ht, p, hpk, hw⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sep.mpr ⟨ht, _, (h.guide _ hk).filter.subset hpk, hpk, hw⟩

end TopologyByExample.Forcing.PositiveCone.Panel
