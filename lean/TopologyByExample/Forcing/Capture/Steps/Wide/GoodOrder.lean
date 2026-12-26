/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideRows
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideDecisions
public import TopologyByExample.Forcing.Capture.Iteration.Step.GuideEstimate
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Full
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Detection
public import TopologyByExample.Forcing.Capture.Iteration.Locate.GuideProjects

/-!
# A covered forcing preserving the wide iteration hypotheses

All the conditions on an iterand can be stated in the model where
that order is used. Only the list estimates refer to the earlier
ground, which supplies the allowed budgets and alphabets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureIteration CaptureLocate CaptureProjection CaptureStep

/-- The intrinsic hypotheses on one covered forcing. -/
structure CaptureWide.GoodOrder (M : Set ZFSet.{u}) [TransitiveModel M] {V : CTM.{u}}
    (Q : ForcingPoset V.carrier) (X Ω W : ZFSet.{u}) : Prop where
  /-- The order is by inclusion, with a cover closed under finite nonempty meets. -/
  cover : GuideCover Q Ω W
  /-- Ordinary chain condition. -/
  ccc : HasCCC V.carrier Q
  /-- At any guide a condition can decide a given event. -/
  decisions : ∀ k ∈ Ω, GuideDecisions Q fun p ↦ p ∈ apply W k
  /-- The pure test at each guide is Borel. -/
  projects : ∀ m ∈ ZFSet.omega, ∀ k ∈ Ω, GuideProjects Q X m fun p ↦ p ∈ apply W k
  /-- Some guide detects any possibly positive Borel event. -/
  detection : GuideDetection Q X Ω fun k p ↦ p ∈ apply W k
  /-- One list controls the discrepancies at every tuple for a fixed guide. -/
  estimates : ∀ k ∈ Ω, GuideEstimate M Q X fun p ↦ p ∈ apply W k
  /-- All three trace properties persist in every extension. -/
  full : ∀ G, ∀ hg : IsGeneric Q G, Full (V.extend _ hg).carrier X

/-- On conditions, an indexed family built by separation tests just
the predicate used in the separation. -/
theorem CaptureIteration.GuideRows.condition_iff {Ω W P k p : ZFSet.{u}}
    {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : GuideRows Ω W fun i q ↦ q ∈ P ∧ R i q) (hk : k ∈ Ω) (hp : p ∈ P) :
    R k p ↔ p ∈ apply W k :=
  ⟨fun hr ↦ (h hk).mpr ⟨hp, hr⟩, fun hw ↦ ((h hk).mp hw).2⟩

end TopologyByExample.Forcing
