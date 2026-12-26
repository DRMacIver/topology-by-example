/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Detection
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideRows
public import TopologyByExample.Forcing.Capture.Steps.Cone.Projection
public import TopologyByExample.Forcing.Capture.Steps.Fan.Basic
import TopologyByExample.Forcing.Capture.Frame.Start.Positive

/-!
# Detecting positive events with the guides of fans and cones

For a panel of cone filters this is its positive projection property.
For fans, a positive event is recognized on a positive set by one of the
countably many stems. Any condition with this stem identifies a
member of the guide cover. Uniqueness of stems implies that this
guide recognizes all the conditions with that stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureStart CaptureEvents CaptureTraces CaptureProjection CaptureIteration

variable {V : CTM.{u}} {Q : ForcingPoset V.carrier} {X D D' A m : ZFSet.{u}}
  {R S : ZFSet.{u} → ZFSet.{u} → Prop} {F : CaptureFan.System V.carrier}

/-- Detection passes to a new cover whenever each nonempty member of
the old cover is contained in a member of the new one. -/
theorem CaptureProjection.GuideDetection.change_cover (h : GuideDetection Q X D R)
    (hs : ∀ i ∈ D, (∃ p ∈ Q.P, R i p) → ∃ j ∈ D', ∀ p ∈ Q.P, R i p → S j p) :
    GuideDetection Q X D' S := by
  intro m hm E he hp
  obtain ⟨i, hi, hpos⟩ := h m hm E he hp
  obtain ⟨_, -, -, -, ht⟩ := hpos _ (empty_mem V.carrier) (ZFSet.empty_subset _)
    isCountableIn_empty
  obtain ⟨-, p, hp, hr, -⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨j, hj, hh⟩ := hs i hi ⟨_, hp, hr⟩
  refine ⟨_, hj, positive_mono hpos fun t ht ↦ ?_⟩
  obtain ⟨ht, q, hq, hr, hf⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sep.mpr ⟨ht, _, hq, hh _ hq hr, hf⟩

/-- The countable set of stems detects positive events of the fan forcing. -/
theorem CaptureProjection.GuideDetection.fan (F : CaptureFan.System V.carrier)
    (hx : X ∈ V.carrier) :
    GuideDetection F.poset X (finSeqs ZFSet.omega) fun s p ↦ F.Stem p s := by
  refine GuideDetection.of_countable_subcover hx (by zfdef [F.definable_stem])
    (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ h) isCountableIn_finSeqs_omega ?_
  intro p hp
  obtain ⟨ht, s, hs⟩ := F.mem_poset.mp hp
  exact ⟨_, ht.2.1 hs.1, hs⟩

/-- An arbitrary indexing by stems works, provided the guides cover the order. -/
theorem CaptureIteration.GuideRows.fan_detection
    (g : GuideRows D A fun d p ↦ p ∈ F.poset.P ∧ F.Stem p (apply m d))
    (hc : GuideCover F.poset D A) (hx : X ∈ V.carrier) :
    GuideDetection F.poset X D fun d p ↦ p ∈ apply A d := by
  refine (GuideDetection.fan F hx).change_cover ?_
  rintro s _ ⟨p, hp, hs⟩
  obtain ⟨d, hd, h⟩ := hc.cover hp
  have he := hs.unique hp ((g hd).mp h).2
  exact ⟨_, hd, fun q hq hr ↦ (g hd).mpr ⟨hq, he ▸ hr⟩⟩

namespace PositiveCone.Panel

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

end PositiveCone.Panel

end TopologyByExample.Forcing
