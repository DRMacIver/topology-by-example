/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureCone.GuideValues
public import TopologyByExample.Forcing.Boolean.TruthFilter

/-!
# Guide answers to assertions about generics

An assertion represented by a single Borel test is true below a guide
condition exactly when the guide selects that test. This applies to arbitrary
readings of assertions, including comparisons of element names.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone.Guide

open TransitiveModel CaptureEvents CaptureTraces Capture.Trace Filter

variable {M : CTM.{u}} {X n U T E t : ZFSet.{u}} {C : PositiveCone M.carrier X n}
  {R : ZFSet.{u} → Prop} {P : C.poset.Generics → Prop}

/-- Some condition in the guide ensures the given assertion. -/
def Answers (_g : C.Guide U) (P : C.poset.Generics → Prop) :=
  ∃ p ∈ U, ∀ x : C.poset.Generics, p ∈ x.val → P x

theorem answers_event (g : C.Guide U) (he : Code C.poset T E) (ht : t ∈ M.carrier)
    (h : ∀ x : C.poset.Generics, Happens E x.val t ↔ P x) :
    (∃ p ∈ U, CaptureEvents.Forces C.poset E p t) ↔ g.Answers P := by
  refine exists_congr fun p ↦ and_congr_right fun _ ↦ (CaptureEvents.forces_iff he ht).trans ?_
  exact ⟨fun hh x hp ↦ (h x).mp (hh _ x.property hp),
    fun hh G hg hp ↦ (h ⟨G, hg⟩).mpr (hh _ hp)⟩

theorem answers_test (g : C.Guide U) (hr : Test M.carrier X n R)
    (h : ∀ x : C.poset.Generics, P x ↔ ∀ᶠ z in C.filter x.property, R z) :
    g.Answers P ↔ Large U R := by
  constructor
  · rintro ⟨p, hp, hf⟩
    by_contra hn
    obtain ⟨q, hq, hq'⟩ := (g.large_not hr).mpr hn
    obtain ⟨r, hu, hrp, hrq⟩ := g.filter.directed hp hq
    obtain ⟨G, hg, hrg⟩ := exists_generic M C.poset (g.filter.subset hu)
    have hh := (h ⟨G, hg⟩).mp (hf _ (hg.upward hrg (g.filter.subset hp) hrp))
    obtain ⟨z, hz, hv⟩ := ((C.sets.eventually_mem hg hrg).and hh).exists
    exact hq' _ (C.sets.subset hrq hz) hv
  rintro ⟨p, hp, hh⟩
  exact ⟨_, hp, fun x hpx ↦ (h x).mpr ((C.sets.eventually_mem x.property hpx).mono hh)⟩

end TopologyByExample.Forcing.PositiveCone.Guide
