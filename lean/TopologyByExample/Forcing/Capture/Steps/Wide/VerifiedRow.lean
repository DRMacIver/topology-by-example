/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideTableLift
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideLink
public import TopologyByExample.Forcing.Capture.Steps.Wide.Localizing

/-!
# Certifying a single row in a restricted preparation

A row is chosen when only the preparation through its index is
available. The comparison law is checked there. The preservation
argument must work in every larger preparation with the same ccc
prefix. For an indexed cover of guides, it suffices to check that
argument after transferring the guide link.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {i f y X A T : ZFSet.{u}}
  {I : C.Iter f i} {W : I.poset.Name}

/-- A legal row whose interpretation at every larger cut preserves the
inductive hypotheses and supplies the new one-step estimate. -/
structure VerifiedRow (I : C.Iter f i) (X y : ZFSet.{u}) : Prop where
  /-- The comparison law in the preparation where the row is chosen. -/
  law : C.Law (CaptureTraces.append i f y) i
  /-- The effect of the row when used over a larger preparation. -/
  step : ∀ {N : CTM.{u}} {B : Plan N.carrier true} {g}, ∀ J : B.Iter g (insert i i),
    Comparison I.poset J.prev.poset → apply g i = y → Presentation J X →
    Localizing J.prev X → Preserved J X ∧ CaptureStep.LocalEstimate J X

/-- A table of names for the members of an indexed cover gives the law.
The same table and row work in the larger model. -/
theorem VerifiedRow.of_guides (hf : ZFSet.IsFunc i T f) (hy : y ∈ M.carrier) (ht : y ∈ T)
    (h : GuideTable I.poset W A true) (hs : W.SmallRows (letters M.carrier true))
    (he : y = row M.carrier I.poset.P I.poset.le A true)
    (step : ∀ {N : CTM.{u}} {B : Plan N.carrier true} {g}, ∀ J : B.Iter g (insert i i),
      ∀ c : Comparison I.poset J.prev.poset, GuideLink J (c.name W) A → Presentation J X →
      Localizing J.prev X → Preserved J X ∧ CaptureStep.LocalEstimate J X) :
    VerifiedRow I X y := by
  refine ⟨I.law_appended_of_guides hf hy ht h he, ?_⟩
  intro N B g J c eq
  obtain ⟨h', he'⟩ := c.guide_row h hs he
  exact step J c ⟨h', eq.trans he'⟩

end TopologyByExample.Forcing.CaptureWide
