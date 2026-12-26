/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Guides.ChainGuide
public import TopologyByExample.Forcing.Capture.Signs.Small.Ranked

/-!
# Agreement at a club of stages of a guide construction

On a club the current state contains only earlier schemes and settles
every earlier test. Thus any two filters realizing the state give
identical answers on those tests at every parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture.Trace.Chain

open TransitiveModel CaptureVertices CaptureSmall Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B Y C e g v f U U' r t : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Act : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- An answer imposed by a large row is the filter's answer. -/
theorem answer_iff (hu : TestFilter B Y U) (hg : g ∈ realized S B U)
    (h : Requires S g (fun z ↦ row e t z ↔ t ∈ v) Y) :
    Large U (row e t) ↔ t ∈ v := by
  obtain ⟨A, ha, he⟩ := h.large hu.sub (ZFSet.mem_sep.mp hg).2
  constructor
  · rintro ⟨D, hd, hr⟩
    obtain ⟨z, hz⟩ := hu.witness _ (hu.inter _ ha _ hd)
    obtain ⟨ha, hd⟩ := ZFSet.mem_inter.mp hz
    exact (he _ ha).mp (hr _ hd)
  exact fun ht ↦ ⟨A, ha, fun _ hz ↦ (he _ hz).mpr ht⟩

/-- Agreement on settled rows, including negative decisions. -/
theorem Settled.agree (h : Settled S B Y C e) (hu : TestFilter B Y U)
    (hu' : TestFilter B Y U') (hc : C ⊆ realized S B U) (hc' : C ⊆ realized S B U')
    (ht : t ∈ S) : Large U (row e t) ↔ Large U' (row e t) := by
  obtain ⟨g, hg, v, _, hh⟩ := h
  exact (answer_iff hu (hc hg) (hh _ ht)).trans (answer_iff hu' (hc' hg) (hh _ ht)).symm

namespace Record

variable (h : Record V S B P Y C Act U f) (hs : Stored V S B)
  (hY : Y ∈ V) (hr : Ranked V B r)
include h hs hr

include hY in
/-- At club many stages all earlier tests are already settled. -/
theorem locked : ∀ᶠ δ in clubs V, ∀ e ∈ early B r δ, Settled S B Y (apply f δ) e := by
  have hS := hs.domain
  have hB := hs.tests
  have hf := h.mem
  have hd : Definable2 V fun e i ↦ Settled S B Y (apply f i) e := by
    unfold Settled Answers Requires row
    zfdef [def_app, app_mem]
  have ht := hr.growth.reflect hd fun _ _ _ he ↦ h.settled _ (early_sub he)
  filter_upwards [club_limit V, ht] with δ hδ hh e he
  obtain ⟨i, hi, g, hg, ha⟩ := hh e he
  exact ⟨g, h.mono δ hδ.1 i hi hg, ha⟩

/-- At club many stages every scheme in the current state is earlier. -/
theorem confined : ∀ᶠ δ in clubs V, apply f δ ⊆ early B r δ := by
  have hf := h.mem
  have hm := hr.graph
  have hd : Definable2 V fun ξ η ↦ ∀ g ∈ apply f ξ, apply r g ∈ η := by
    zfdef [def_app, app_mem]
  have he (ξ) (hξ : ξ ∈ aleph1In V) :
      ∃ η ∈ aleph1In V, ∀ g ∈ apply f ξ, apply r g ∈ η := by
    obtain ⟨ha, hc, hv⟩ := (state_iff hs).mp (h.state hξ)
    have ht : Definable2 V fun g i ↦ apply r g = i := by zfdef [def_app, app_mem]
    obtain ⟨η, hη, hh⟩ := bound_requests ha hc ht fun _ hg ↦ ⟨_, hr.rank (hv.sub hg), rfl⟩
    refine ⟨η, hη, fun g hg ↦ ?_⟩
    obtain ⟨_, hi, rfl⟩ := hh _ hg
    exact hi
  filter_upwards [club_limit V, club_closed hd he] with δ hδ hh g hg
  obtain ⟨ξ, hξ, hg'⟩ := h.low _ hδ.1 hδ.2 _ hg
  obtain ⟨η, hη, hh⟩ := hh _ hξ
  exact mem_early.mpr ⟨((state_iff hs).mp (h.state hδ.1)).2.2.sub hg,
    sub_stage hδ.1 hη (hh _ hg')⟩

end Record

end TopologyByExample.Forcing.Capture.Trace.Chain
